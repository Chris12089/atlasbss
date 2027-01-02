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
const Session = require("@s/features/session").State
const Tasks = require("@s/core/tasks")

const FIELD = "Sunflower Field"
const MY_ID = Services.LocalPlayer.UserId
local next_check = 0
local next_use = 0
local retry_delay = 90
local next_request = 0
local retried = false
local waiting_for_exit = false
type Attempt = {
	session: number,
	count: number,
	last: number,
	shared: number,
	used: boolean,
	checked: boolean,
	reads: number,
	read_after: number,
}
local pending: Attempt? = nil
local retry_snapshot: Attempt? = nil
local partner_missing = false
local resuming = false
local uses = 0
local generation = 0
local seen_since: number? = nil
local yield_turn = false
local credited = false
local last_status = ""
local displayed: { [string]: string } = {}

const function label(id: string, text: string)
	if displayed[id] == text or not Config.Values.bean_sync then
		return
	end
	const update = Config.GetUpdateEvent(id)
	if update then
		update(text)
		displayed[id] = text
	end
end

const function remaining(data: Types.ClientStatCache): number
	const last = data.PlayerActiveTimes["Jelly Beans"]
	const server = if last then 31 - (workspace:GetServerTimeNow() - last) else 0
	return math.ceil(math.max(0, next_use - os.clock(), server))
end

const function status(message: string)
	last_status = message
	if message == "Cooldown" then
		const seconds = remaining(Remotes.Cache())
		if seconds > 0 then
			label("bean_sync_status", string.format("Sync: Cooldown (%ds)", seconds))
			return
		end
		message = "Waiting to share"
	end
	label("bean_sync_status", "Sync: " .. message)
end

const function progress(shared: number): string
	if not Config.State.quest_enabled then
		return "Shared: Auto quests off"
	end
	local first = ""
	local count = 0
	for _, quest in Quests.State.Priority do
		const values = quest.Progress
		if quest.Type == "Share" and values and values[2] and values[3] and values[3] > 0 then
			const start = quest.ShareStart
			const amount = if start then math.max(values[2], shared - start) else values[2]
			if amount < values[3] then
				count += 1
				if count == 1 then
					first = string.format("Shared: %d/%d", amount, values[3])
				end
			end
		end
	end
	if count > 1 then
		return string.format("%s (+%d more)", first, count - 1)
	elseif count == 1 then
		return first
	end
	return if credited then "Shared: Complete" else "Shared: No active quest"
end

const function render_stats()
	while Config.Values.bean_sync do
		const shared = Remotes.Cache().Totals.SharedJellyBeans or 0
		const credits = math.max(0, shared - Session.BeanCreditsAtStart)
		const unit = if credits == 1 then "credit" else "credits"
		label("bean_sync_session", string.format("Session: %d used • %d %s", Session.BeanUses, credits, unit))
		label("bean_sync_progress", progress(shared))
		if last_status == "Cooldown" then
			status(last_status)
		end
		task.wait(1)
	end
end

const function partner_id(): number?
	const raw = Config.Values.bean_partner
	const id = if type(raw) == "string" and string.match(raw, "^%d+$") then tonumber(raw) else nil
	if not id or id <= 0 or id > 9007199254740991 then
		status("Enter a valid partner User ID")
		return nil
	end
	if id == MY_ID then
		status("Enter your alt's User ID")
		return nil
	end
	return id
end

-- Consent is local, bound to the actual Player instance, and never persisted.
local approved: Player? = nil
local prompted: Player? = nil
local prompt: ScreenGui? = nil
local consent_epoch = 0

const function revoke_consent()
	consent_epoch += 1
	approved = nil
	prompted = nil
	if prompt then
		prompt:Destroy()
		prompt = nil
	end
end

Services.Players.PlayerRemoving:Connect(function(player)
	if player == approved or player == prompted then
		revoke_consent()
	end
end)

const function has_consent(player: Player): boolean
	return approved == player
		and player.Parent == Services.Players
		and Config.Values.bean_sync == true
		and Config.State.quest_share_beans
		and partner_id() == player.UserId
end

const function request_consent(player: Player)
	if prompted == player then
		return
	end
	const player_gui = Services.LocalPlayer:FindFirstChildOfClass("PlayerGui")
	if not player_gui then
		return
	end
	revoke_consent()
	prompted = player
	const epoch = consent_epoch
	const gui = Instance.new("ScreenGui")
	gui.Name = "JellyBeanPairConsent"
	gui.ResetOnSpawn = false
	gui.DisplayOrder = 100
	prompt = gui
	const panel = Instance.new("Frame")
	panel.Size = UDim2.fromOffset(320, 180)
	panel.Position = UDim2.fromScale(0.5, 0.5)
	panel.AnchorPoint = Vector2.new(0.5, 0.5)
	panel.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
	panel.Parent = gui
	const message = Instance.new("TextLabel")
	message.Size = UDim2.new(1, -20, 0, 110)
	message.Position = UDim2.fromOffset(10, 5)
	message.BackgroundTransparency = 1
	message.TextColor3 = Color3.new(1, 1, 1)
	message.TextWrapped = true
	message.TextSize = 17
	message.Text = "Allow Jelly Bean Sync with @"
		.. player.Name
		.. " ("
		.. tostring(player.UserId)
		.. ") for this session?"
	message.Parent = panel
	const expires = os.clock() + 30
	for i, choice in { "Decline", "Accept" } do
		const button = Instance.new("TextButton")
		button.Text = choice
		button.Size = UDim2.fromOffset(140, 40)
		button.Position = UDim2.fromOffset(10 + (i - 1) * 160, 125)
		button.Parent = panel
		button.Activated:Connect(function()
			if epoch ~= consent_epoch or prompt ~= gui then
				return
			end
			if
				choice == "Accept"
				and os.clock() < expires
				and player.Parent == Services.Players
				and Config.Values.bean_sync == true
				and Config.State.quest_share_beans
				and partner_id() == player.UserId
			then
				approved = player
			end
			prompt = nil
			gui:Destroy()
		end)
	end
	gui.Parent = player_gui
	task.delay(30, function()
		if epoch == consent_epoch and prompt == gui then
			prompt = nil
			gui:Destroy()
		end
	end)
end

const function needs_beans(force: boolean?): boolean
	if not Config.State.quest_enabled or not Config.State.quest_share_beans then
		return false
	end
	Quests.Refresh(force)
	for _, quest in Quests.State.Priority do
		if quest.Type == "Share" then
			credited = false
			return true
		end
	end
	return false
end

const function idle_status()
	if credited and Config.State.quest_enabled then
		status("Sharing complete")
	else
		status("Waiting to help")
	end
end

const function changed(data: Types.ClientStatCache, attempt: Attempt): boolean
	return (data.Eggs.JellyBeans or 0) < attempt.count
		or (data.PlayerActiveTimes["Jelly Beans"] or 0) > attempt.last
		or (data.Totals.SharedJellyBeans or 0) > attempt.shared
end

const function unchanged(data: Types.ClientStatCache, attempt: Attempt): boolean
	return data.Eggs.JellyBeans == attempt.count
		and (data.PlayerActiveTimes["Jelly Beans"] or 0) == attempt.last
		and (data.Totals.SharedJellyBeans or 0) == attempt.shared
end

const function record_use(attempt: Attempt)
	attempt.used = true
	uses += 1
	if attempt.session == Session.Start then
		Session.BeanUses += 1
	end
end

const function reconcile()
	-- Late replication can revoke an already approved retry, even during a meeting.
	const snapshot = retry_snapshot
	if snapshot and not unchanged(Remotes.Cache(), snapshot) then
		retry_snapshot = nil
		pending = snapshot
	end
	const attempt = pending
	if not attempt then
		return
	end

	const data = Remotes.Cache()
	if not attempt.used and changed(data, attempt) then
		record_use(attempt)
	end
	if (data.Totals.SharedJellyBeans or 0) > attempt.shared then
		pending = nil
		yield_turn = true
		credited = true
		retried = false
		return
	end

	-- Never retry a spent bean. Only retry the read if the stats request failed.
	if attempt.used or attempt.checked or retried or os.clock() < math.max(next_use, attempt.read_after) then
		return
	end
	attempt.checked = true
	attempt.reads += 1
	task.spawn(function()
		const ok, fresh = pcall(Remotes.Event.RetrievePlayerStats)
		if pending ~= attempt or attempt.used then
			return
		end
		if not ok or not fresh then
			attempt.read_after = os.clock() + 3 * attempt.reads
			attempt.checked = attempt.reads >= 3
			return
		end
		if changed(fresh, attempt) or changed(Remotes.Cache(), attempt) then
			record_use(attempt)
		elseif unchanged(fresh, attempt) and unchanged(Remotes.Cache(), attempt) then
			retry_snapshot = attempt
			retried = true
			pending = nil
		end
	end)
end

const function can_share(force: boolean?): boolean
	if pending then
		if pending.used then
			status("Waiting for pickup credit")
		elseif pending.checked or retried then
			status("Use unconfirmed")
		else
			status("Checking use")
		end
		return false
	end
	if not Config.State.quest_enabled or not Config.State.quest_share_beans then
		status("Waiting to help")
		return false
	end
	if uses >= 3 then
		status("Three-use limit reached")
		return false
	end
	if os.clock() < next_request then
		status("Waiting to retry")
		return false
	end

	const data = Remotes.Cache()
	if (data.Eggs.JellyBeans or 0) <= 0 then
		status("Out of Jelly Beans")
		return false
	end
	if remaining(data) > 0 then
		if credited then
			idle_status()
		else
			status("Cooldown")
		end
		return false
	end
	if not needs_beans(force) then
		idle_status()
		return false
	end
	return true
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

	const id = partner_id()
	if not id then
		return true
	end

	const partner = Services.Players:GetPlayerByUserId(id)
	const character = if partner then partner.Character else nil
	const root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	const health = if character then character:FindFirstChildOfClass("Humanoid") else nil
	const zone = workspace.FlowerZones:FindFirstChild(FIELD)
	if
		not partner
		or not partner.Parent
		or not root
		or not root:IsA("BasePart")
		or not health
		or health.Health <= 0
		or not zone
		or not zone:IsA("BasePart")
	then
		seen_since = nil
		partner_missing = true
		status("Waiting for alt")
		return true
	end

	if not has_consent(partner) then
		request_consent(partner)
		status("Partner approval required (toggle Sync to retry)")
		return true
	end

	if partner_missing then
		partner_missing = false
		resuming = true
		waiting_for_exit = false
		next_request = 0
		retry_delay = 90
	end

	-- A second request spot lets the last sender yield without delaying a solo quest.
	const center = zone.Position
	const offset = Vector3.new(if MY_ID < id then 15 else -15, 0, 0)
	const shift = Vector3.new(0, 0, 10)
	const request = center + offset + (if yield_turn then shift else Vector3.zero)
	const normal = center - offset
	const deferred = normal + shift
	local other = normal
	if near(root.Position, deferred) then
		other = deferred
	end
	const ready = center + Vector3.new(0, 0, 15)
	const pickup = center + Vector3.new(0, 0, 5)
	const challenge = center - Vector3.new(0, 0, 10)
	const confirm = pickup + Vector3.new(9, 0, 0)
	const crossing = pickup - Vector3.new(8, 0, 0)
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
	local finished = false
	local check_at = os.clock() + 0.5
	const function still_needed(): boolean
		if not helping and os.clock() >= check_at then
			check_at = os.clock() + 0.5
			if not needs_beans() then
				finished = true
				idle_status()
				return false
			end
		end
		return true
	end
	const version = generation
	const humanoid = State.Humanoid
	local deadline = os.clock() + 60
	const function connected(): boolean
		return generation == version
			and has_consent(partner)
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
	end

	const function active(): boolean
		return connected() and os.clock() < deadline
	end

	local last_step = os.clock()
	const function steer(point: Vector3)
		const delta = point - State.Root.Position
		const flat = Vector3.new(delta.X, 0, delta.Z)
		const now = os.clock()
		const dt = math.clamp(now - last_step, 1 / 120, 0.15)
		last_step = now
		if flat.Magnitude <= 1.8 then
			humanoid:Move(Vector3.zero, false)
		else
			-- Limit the step near a marker without changing WalkSpeed.
			const step = math.max(1, humanoid.WalkSpeed * dt)
			humanoid:Move(flat.Unit * math.min(1, flat.Magnitude / step), false)
		end
	end

	const function hold(point: Vector3, target: Vector3, seconds: number): boolean
		local since = os.clock()
		local armed = point ~= request or resuming or not near(root.Position, ready)
		const timeout = if point == request then 30 else 10
		local end_time = since + timeout
		local recovered = false
		while active() and still_needed() do
			if os.clock() >= end_time then
				if recovered or point == request or Field.Find(root.Position) ~= FIELD then
					return false
				end
				-- Retry this stage once, requiring a fresh uninterrupted hold.
				recovered = true
				humanoid:Move(Vector3.zero, false)
				Services.RunService.Heartbeat:Wait()
				if not active() then
					return false
				end
				since = os.clock()
				end_time = since + 4
			end
			steer(point)
			if not armed and not near(root.Position, ready) then
				armed = true
			end
			if not armed or not near(State.Root.Position, point) or not near(root.Position, target) then
				since = os.clock()
			elseif os.clock() - since >= seconds then
				return true
			end
			if not helping and point == request then
				const partner_first = MY_ID > partner.UserId
				const normal_wins = (yield_turn or partner_first) and near(root.Position, normal)
				const deferred_wins = yield_turn and partner_first and near(root.Position, deferred)
				if normal_wins or deferred_wins then
					other = if normal_wins then normal else deferred
					helping = true
					status("Helping alt")
					return false
				end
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

		if not hold(confirm, challenge, 0.1) or not hold(confirm, center, 0.45) then
			return
		end
		paired = true
		status("Ready")
		deadline = os.clock() + 30
		-- Arm before moving so a fast crossing cannot outrun the listener.
		-- Spawn events expose no owner. Only accept the first batch at the crossing.
		const beans: { [number]: Bean } = {}
		local last_event = 0
		const tick_value = workspace:FindFirstChild("ServerTick")
		const function server_tick(): number
			if tick_value and tick_value:IsA("NumberValue") then
				return tick_value.Value
			end
			return 0
		end
		const earliest = server_tick()
		local accept_until = os.clock() + 4
		const function on_token(name: string, value: unknown)
			if name == "Spawn" then
				const data = value :: Types.TokenSpawnData
				const now = os.clock()
				if last_event == 0 and (not near(State.Root.Position, crossing) or not near(root.Position, center)) then
					return
				end
				if now > accept_until or not data.Icon or not data.Pos or not data.ID then
					return
				end
				if string.match(data.Icon, "%d+$") ~= "3080529618" or beans[data.ID] then
					return
				end
				const spawned = (value :: { SpawnTime: number? }).SpawnTime
				if spawned and spawned < earliest then
					return
				end
				const age = if spawned then math.max(0, server_tick() - spawned) else 0
				const life = (data.Dur or 20) - age
				if life <= 0 or distance(data.Pos, center) > 32 or Field.Find(data.Pos) ~= FIELD then
					return
				end
				if last_event == 0 then
					accept_until = now + 4
				end
				last_event = now
				beans[data.ID] = {
					pos = data.Pos,
					expires = now + life,
					retry = 0,
					visits = 0,
				}
			elseif name == "Collect" or name == "Destroy" then
				const id = if type(value) == "number" then value else (value :: Types.TokenCollectData).ID
				if beans[id] then
					beans[id] = nil
					last_event = os.clock()
				end
			end
		end

		Listeners.Add("bean_sync", Remotes.Events.CollectibleEvent.OnClientEvent:Connect(on_token))
		while active() and last_event == 0 and os.clock() < accept_until do
			steer(crossing)
			Services.RunService.Heartbeat:Wait()
		end
		if last_event == 0 then
			return
		end

		yield_turn = false
		status("Collecting")
		const finish = os.clock() + 20
		local tracked: Bean? = nil
		local closest = math.huge
		local progress_at = os.clock()
		while active() and os.clock() < finish do
			const now = os.clock()
			local target = pickup
			local best = math.huge
			local selected: Bean? = nil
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
						target, best, selected = bean.pos, d, bean
					end
				end
			end
			if selected ~= tracked or best < closest - 0.5 then
				tracked, closest, progress_at = selected, best, now
			elseif selected and now - progress_at >= 1 then
				selected.visits += 1
				selected.retry = now + 2
				tracked = nil
				target = pickup
			end
			if not next(beans) and now - last_event >= 2 then
				if now - last_event >= 4 and now >= accept_until then
					break
				end
				-- Keep processing late spawns while signalling completion.
				target = ready
			end
			steer(target)
			Services.RunService.Heartbeat:Wait()
		end
	end

	const function share()
		status("Confirming alt")
		if not hold(center, pickup, 0.3) or not hold(challenge, confirm, 0.35) then
			return
		end
		if not hold(center, confirm, 0.15) then
			return
		end
		-- Require fresh motion through pickup before sending.
		const expires = os.clock() + 4
		local previous = root.Position.X
		local crossed = false
		while active() and os.clock() < expires do
			const pos = root.Position
			if pos.X < previous and near(pos, crossing) then
				crossed = true
				break
			end
			previous = pos.X
			steer(center)
			Services.RunService.Heartbeat:Wait()
		end
		if not crossed then
			return
		end
		const observed = os.clock()
		if not can_share(true) then
			finished = true
			return
		end
		const data = Remotes.Cache()
		if
			not active()
			or os.clock() - observed > 0.3
			or not near(root.Position, crossing)
			or not near(State.Root.Position, center)
		then
			return
		end
		if not has_consent(partner) then
			return
		end
		const snapshot = retry_snapshot
		if snapshot and not unchanged(data, snapshot) then
			finished = true
			reconcile()
			return
		end
		retry_snapshot = nil
		paired = true
		pending = {
			session = Session.Start,
			count = data.Eggs.JellyBeans or 0,
			last = data.PlayerActiveTimes["Jelly Beans"] or 0,
			shared = data.Totals.SharedJellyBeans or 0,
			used = false,
			checked = false,
			reads = 0,
			read_after = 0,
		}
		status("Sharing")
		next_use = os.clock() + 31
		Remotes.Event.PlayerActivesCommand({ Name = "Jelly Beans" })
		deadline = os.clock() + 24
		local since = os.clock()
		local checked_credit = false
		while active() do
			reconcile()
			if not pending and not checked_credit then
				checked_credit = true
				if not needs_beans(true) then
					idle_status()
					break
				end
				status("Waiting for alt")
			end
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
		status("Travelling to Sunflower")
		if not active() or not Movement.Move(center, FIELD) or not active() then
			return
		end

		status(if helping then "Helping alt" else "Waiting for alt")
		if not helping and hold(request, ready, 0.7) then
			share()
		elseif helping and hold(ready, other, 0.15) and hold(ready, center, 0.4) then
			collect()
		end
	end

	seen_since = nil
	const ok, reason = pcall(meet)
	waiting_for_exit = helping and near(root.Position, other)
	const interrupted = not connected()
	resuming = interrupted
	if interrupted then
		waiting_for_exit = false
		next_request = os.clock() + 2
		retry_delay = 90
		partner_missing = partner.Parent == nil or partner.Character ~= character
	elseif paired and not helping then
		retry_delay = 90
		next_request = os.clock() + 2
	elseif generation == version and not helping and not finished then
		next_request = os.clock() + retry_delay
		retry_delay = math.min(600, retry_delay * 2)
	end
	Listeners.Disconnect("bean_sync")
	humanoid:Move(Vector3.zero, false)
	if generation == version and Config.State.autofarm and not finished then
		if interrupted then
			status("Waiting for alt")
		elseif helping then
			status("Waiting to help")
		elseif not paired then
			status("Waiting to retry")
		end
	end
	if not ok then
		error(reason)
	end
	return false
end)

const function refresh()
	revoke_consent()
	-- Keep the partner ID, but never leave a hidden sync switch enabled.
	if not Config.State.quest_share_beans and Config.Values.bean_sync then
		Config.Set("bean_sync", false, true)
	end

	generation += 1
	resuming = false
	partner_missing = false
	yield_turn = false
	credited = false
	last_status = ""
	table.clear(displayed)
	if Config.Values.bean_sync then
		Tasks.Add("bean_sync_stats", render_stats)
	else
		Tasks.Cancel("bean_sync_stats")
	end
	retry_delay = 90
	next_check = 0
	next_request = 0
	waiting_for_exit = false
	seen_since = nil
	Manager.EnabledTasks.quests_priority = Config.Values.bean_sync == true
	if Config.Values.bean_sync and partner_id() then
		status(if Config.State.autofarm then "Waiting for alt" else "Autofarm paused")
	end
end

Config.Subscribe("autofarm", function()
	if Config.Values.bean_sync and partner_id() then
		status(if Config.State.autofarm then "Waiting for alt" else "Autofarm paused")
	end
end)

Config.OnChange("quest_share_beans", refresh)
Config.OnChange("bean_partner", refresh)
Config.OnChange("bean_sync", function()
	uses = 0
	retry_snapshot = nil
	retried = false
	pending = nil
	refresh()
end)
refresh()
return nil
