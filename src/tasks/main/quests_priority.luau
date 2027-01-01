const Types = require("@s/types")
const Config = require("@s/core/config")
const Listeners = require("@s/core/listeners")
const Manager = require("@s/core/manager")
const Quests = require("@s/features/quests")
const Movement = require("@s/movement")
const Field = require("@s/movement/field")
const Remotes = require("@s/remotes")
const Services = require("@s/services")
const State = require("@s/state")

const FIELD = "Sunflower Field"
const MY_ID = Services.LocalPlayer.UserId
local next_check = 0
local next_use = 0
local retry_delay = 90
local next_request = 0
local retried = false
local waiting_for_exit = false
type Attempt = {
	count: number,
	last: number,
	shared: number,
	used: boolean,
	checked: boolean,
}
local pending: Attempt? = nil
local uses = 0
local generation = 0
local seen_since: number? = nil

const function changed(data: Types.ClientStatCache, attempt: Attempt): boolean
	return (data.Eggs.JellyBeans or 0) < attempt.count
		or (data.PlayerActiveTimes["Jelly Beans"] or 0) > attempt.last
		or (data.Totals.SharedJellyBeans or 0) > attempt.shared
end

const function reconcile()
	const attempt = pending
	if not attempt then
		return
	end

	const data = Remotes.Cache()
	if not attempt.used and changed(data, attempt) then
		attempt.used = true
		uses += 1
	end
	if (data.Totals.SharedJellyBeans or 0) > attempt.shared then
		pending = nil
		retried = false
		return
	end

	-- Never retry a spent bean. Check an unconfirmed command once, after the cooldown.
	if attempt.used or attempt.checked or retried or os.clock() < next_use then
		return
	end
	attempt.checked = true
	task.spawn(function()
		const ok, fresh = pcall(Remotes.Event.RetrievePlayerStats)
		if not ok or not fresh or pending ~= attempt or attempt.used then
			return
		end
		if changed(fresh, attempt) or changed(Remotes.Cache(), attempt) then
			attempt.used = true
			uses += 1
		elseif
			fresh.Eggs.JellyBeans == attempt.count
			and (fresh.PlayerActiveTimes["Jelly Beans"] or 0) == attempt.last
			and (fresh.Totals.SharedJellyBeans or 0) == attempt.shared
		then
			retried = true
			pending = nil
		end
	end)
end

const function can_share(): boolean
	if pending or os.clock() < next_request then
		return false
	end
	if not Config.State.quest_enabled or not Config.State.quest_share_beans or uses >= 3 or os.clock() < next_use then
		return false
	end

	const data = Remotes.Cache()
	const last = data.PlayerActiveTimes["Jelly Beans"]
	if (data.Eggs.JellyBeans or 0) <= 0 or (last and workspace:GetServerTimeNow() - last < 31) then
		return false
	end

	Quests.Refresh()
	for _, quest in Quests.State.Priority do
		if quest.Type == "Share" then
			return true
		end
	end
	return false
end

const function distance(a: Vector3, b: Vector3): number
	return Vector3.new(a.X - b.X, 0, a.Z - b.Z).Magnitude
end

const function near(pos: Vector3, point: Vector3): boolean
	return distance(pos, point) <= 3 and Field.Find(pos) == FIELD
end

Manager.Add("quests_priority", function(context)
	if os.clock() < next_check or not Config.Values.bean_sync then
		return true
	end
	next_check = os.clock() + 0.3
	reconcile()

	const raw = Config.Values.bean_partner
	const id = if type(raw) == "string" and string.match(raw, "^%d+$") then tonumber(raw) else nil
	if not id or id <= 0 or id == MY_ID or id > 9007199254740991 then
		return true
	end

	const partner = Services.Players:GetPlayerByUserId(id)
	const character = if partner then partner.Character else nil
	const root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	const health = if character then character:FindFirstChildOfClass("Humanoid") else nil
	const zone = workspace.FlowerZones:FindFirstChild(FIELD)
	if
		not partner
		or not root
		or not root:IsA("BasePart")
		or not health
		or health.Health <= 0
		or not zone
		or not zone:IsA("BasePart")
	then
		seen_since = nil
		return true
	end

	-- Opposite request spots distinguish simultaneous requests. The lower ID shares first.
	const center = zone.Position
	const offset = Vector3.new(if MY_ID < id then 15 else -15, 0, 0)
	const request = center + offset
	const other = center - offset
	const ready = center + Vector3.new(0, 0, 15)
	const pickup = center + Vector3.new(0, 0, 5)
	const challenge = center - Vector3.new(0, 0, 10)
	const confirm = pickup + Vector3.new(9, 0, 0)
	const asking = near(root.Position, other)
	if not asking then
		waiting_for_exit = false
	end
	seen_since = if asking and not waiting_for_exit then seen_since or os.clock() else nil
	local helping = seen_since ~= nil and os.clock() - seen_since >= 1
	if not helping and not can_share() then
		return true
	end

	local paired = false
	const version = generation
	const humanoid = State.Humanoid
	local deadline = os.clock() + 60
	const function active(): boolean
		return generation == version
			and State.Active
			and Config.State.autofarm
			and not context.Cancelled
			and not context.Cancelled2
			and State.Humanoid == humanoid
			and humanoid.Health > 0
			and partner.Parent ~= nil
			and partner.Character == character
			and root.Parent == character
			and health.Parent == character
			and health.Health > 0
			and os.clock() < deadline
	end

	const function steer(point: Vector3)
		const delta = point - State.Root.Position
		const flat = Vector3.new(delta.X, 0, delta.Z)
		humanoid:Move(if flat.Magnitude > 1.8 then flat.Unit else Vector3.zero, false)
	end

	const function hold(point: Vector3, target: Vector3, seconds: number): boolean
		local since = os.clock()
		local armed = point ~= request or not near(root.Position, ready)
		const timeout = if point == request then 30 else 10
		const end_time = since + timeout
		while active() and os.clock() < end_time do
			steer(point)
			if not armed and not near(root.Position, ready) then
				armed = true
			end
			if not armed or not near(State.Root.Position, point) or not near(root.Position, target) then
				since = os.clock()
			elseif os.clock() - since >= seconds then
				return true
			end
			if not helping and point == request and MY_ID > partner.UserId and near(root.Position, other) then
				helping = true
				return false
			end
			Services.RunService.Heartbeat:Wait()
		end
		return false
	end

	type Bean = {
		pos: Vector3,
		expires: number,
		retry: number,
		visits: number,
	}
	const function collect()
		-- Respond only after the sender has seen us at pickup and moved to challenge.
		if not hold(pickup, challenge, 0.2) then
			return
		end

		const beans: { [number]: Bean } = {}
		local last_event = 0
		const function on_token(name: string, value: unknown)
			if name == "Spawn" then
				const data = value :: Types.TokenSpawnData
				if data.Icon and data.Pos and data.ID and string.match(data.Icon, "%d+$") == "3080529618" then
					if distance(data.Pos, center) <= 32 and Field.Find(data.Pos) == FIELD then
						last_event = os.clock()
						beans[data.ID] = {
							pos = data.Pos,
							expires = last_event + (data.Dur or 20),
							retry = 0,
							visits = 0,
						}
					end
				end
			elseif name == "Collect" then
				const data = value :: Types.TokenCollectData
				if beans[data.ID] then
					beans[data.ID] = nil
					last_event = os.clock()
				end
			end
		end

		Listeners.Add("bean_sync", Remotes.Events.CollectibleEvent.OnClientEvent:Connect(on_token))
		if not hold(confirm, challenge, 0.1) or not hold(confirm, center, 0.45) then
			return
		end
		paired = true
		deadline = os.clock() + 30
		const wait_until = os.clock() + 9
		while active() and last_event == 0 and os.clock() < wait_until do
			steer(pickup)
			Services.RunService.Heartbeat:Wait()
		end
		if last_event == 0 then
			return
		end

		-- After spawn, keep collecting even if the sender is bumped away from center.
		const finish = os.clock() + 20
		while active() and os.clock() < finish do
			const now = os.clock()
			local target = pickup
			local best = math.huge
			for key, bean in beans do
				if now >= bean.expires then
					beans[key] = nil
				elseif now < bean.retry and distance(bean.pos, pickup) < 4 and best == math.huge then
					target = confirm
				elseif now >= bean.retry and bean.visits < 3 then
					const d = distance(State.Root.Position, bean.pos)
					if d <= 1.8 then
						bean.visits += 1
						bean.retry = now + 0.65
					elseif d < best then
						target, best = bean.pos, d
					end
				end
			end
			if not next(beans) and now - last_event >= 2 then
				break
			end
			steer(target)
			Services.RunService.Heartbeat:Wait()
		end

		-- Signal completion so the sender can resume early after credit arrives.
		const done = os.clock() + 2
		while active() and os.clock() < done do
			steer(ready)
			Services.RunService.Heartbeat:Wait()
		end
	end

	const function share()
		if not hold(center, pickup, 0.3) or not hold(challenge, confirm, 0.35) then
			return
		end
		if not hold(center, confirm, 0.15) then
			return
		end
		-- A helper that stopped at either marker cannot complete this return trip.
		const expires = os.clock() + 4
		if not hold(center, pickup, 0.05) or os.clock() >= expires or not can_share() or not active() then
			return
		end
		const data = Remotes.Cache()
		if not near(root.Position, pickup) or not near(State.Root.Position, center) then
			return
		end
		paired = true
		pending = {
			count = data.Eggs.JellyBeans or 0,
			last = data.PlayerActiveTimes["Jelly Beans"] or 0,
			shared = data.Totals.SharedJellyBeans or 0,
			used = false,
			checked = false,
		}
		next_use = os.clock() + 31
		Remotes.Event.PlayerActivesCommand({ Name = "Jelly Beans" })
		deadline = os.clock() + 24
		local since = os.clock()
		while active() do
			reconcile()
			if pending or not near(root.Position, ready) then
				since = os.clock()
			elseif os.clock() - since >= 0.5 then
				break
			end
			steer(center)
			task.wait(0.1)
		end
	end

	const function meet()
		if not active() or not Movement.Move(center, FIELD) or not active() then
			return
		end

		if not helping and hold(request, ready, 0.7) then
			share()
		elseif helping and hold(ready, other, 0.15) and hold(ready, center, 0.4) then
			collect()
		end
	end

	seen_since = nil
	const ok, reason = pcall(meet)
	waiting_for_exit = helping and near(root.Position, other)
	if paired and not helping then
		retry_delay = 90
		next_request = os.clock() + 2
	elseif generation == version and not helping then
		next_request = os.clock() + retry_delay
		retry_delay = math.min(600, retry_delay * 2)
	end
	Listeners.Disconnect("bean_sync")
	humanoid:Move(Vector3.zero, false)
	if not ok then
		error(reason)
	end
	return false
end)

const function refresh()
	-- Keep the partner ID, but never leave a hidden sync switch enabled.
	if not Config.State.quest_share_beans and Config.Values.bean_sync then
		Config.Set("bean_sync", false, true)
	end

	generation += 1
	retry_delay = 90
	next_check = 0
	next_request = 0
	waiting_for_exit = false
	seen_since = nil
	Manager.EnabledTasks.quests_priority = Config.Values.bean_sync == true
end

Config.OnChange("quest_share_beans", refresh)
Config.OnChange("bean_partner", refresh)
Config.OnChange("bean_sync", function()
	uses = 0
	retried = false
	pending = nil
	refresh()
end)
refresh()
return nil
