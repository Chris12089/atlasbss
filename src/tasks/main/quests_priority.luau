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
local pending: number? = nil
local uses = 0
local generation = 0
local seen_since: number? = nil

const function can_share(): boolean
	if not Config.State.quest_enabled or not Config.State.quest_share_beans or uses >= 3 or os.clock() < next_use then
		return false
	end

	const data = Remotes.Cache()
	const last = data.PlayerActiveTimes["Jelly Beans"]
	if (data.Eggs.JellyBeans or 0) <= 0 or (last and workspace:GetServerTimeNow() - last < 31) then
		return false
	end

	-- A rejected command or a missed pickup must not cause repeated spending.
	if pending and (data.Totals.SharedJellyBeans or 0) <= pending then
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
	const asking = near(root.Position, other)
	seen_since = if asking then seen_since or os.clock() else nil
	local helping = seen_since ~= nil and os.clock() - seen_since >= 1
	if not helping and not can_share() then
		return true
	end

	local paired = false
	const version = generation
	const humanoid = State.Humanoid
	const deadline = os.clock() + 60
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
		const timeout = if point == request then 30 else 10
		const end_time = since + timeout
		while active() and os.clock() < end_time do
			steer(point)
			if not near(State.Root.Position, point) or not near(root.Position, target) then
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

	const function collect()
		const beans: { [number]: Vector3 } = {}
		const function on_token(name: string, value: unknown)
			if name == "Spawn" then
				const data = value :: Types.TokenSpawnData
				if data.Icon and data.Pos and data.ID and string.match(data.Icon, "%d+$") == "3080529618" then
					if distance(data.Pos, center) <= 32 and Field.Find(data.Pos) == FIELD then
						beans[data.ID] = data.Pos
					end
				end
			elseif name == "Collect" then
				const data = value :: Types.TokenCollectData
				beans[data.ID] = nil
			end
		end

		Listeners.Add("bean_sync", Remotes.Events.CollectibleEvent.OnClientEvent:Connect(on_token))
		if not hold(pickup, center, 0.2) then
			return
		end

		const finish = os.clock() + 14
		while active() and os.clock() < finish and near(root.Position, center) do
			local target = pickup
			local best = math.huge
			for key, pos in beans do
				const d = distance(State.Root.Position, pos)
				if d <= 1.8 then
					beans[key] = nil
				elseif d < best then
					target, best = pos, d
				end
			end
			steer(target)
			Services.RunService.Heartbeat:Wait()
		end
	end

	const function meet()
		if not active() or not Movement.Move(center, FIELD) or not active() then
			return
		end

		if not helping and hold(request, ready, 0.7) then
			if hold(center, pickup, 0.6) and can_share() and active() and deadline - os.clock() > 5 then
				paired = true
				pending = Remotes.Cache().Totals.SharedJellyBeans or 0
				uses += 1
				next_use = os.clock() + 31
				Remotes.Event.PlayerActivesCommand({ Name = "Jelly Beans" })
				const finish = os.clock() + 15
				while active() and os.clock() < finish and Field.Find(root.Position) == FIELD do
					steer(center)
					task.wait(0.1)
				end
			end
		elseif helping and hold(ready, other, 0.15) and hold(ready, center, 0.4) then
			paired = true
			collect()
		end
	end

	seen_since = nil
	next_check = os.clock() + retry_delay
	const ok, reason = pcall(meet)
	if paired then
		retry_delay = 90
		next_check = os.clock() + 2
	elseif generation == version then
		next_check = os.clock() + retry_delay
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
	seen_since = nil
	Manager.EnabledTasks.quests_priority = Config.Values.bean_sync == true
end

Config.OnChange("quest_share_beans", refresh)
Config.OnChange("bean_partner", refresh)
Config.OnChange("bean_sync", function()
	uses = 0
	pending = nil
	refresh()
end)
refresh()
return nil
