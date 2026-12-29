const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const StateConfig = Config.State

const State = require("@s/state")
const Context = State.Context

const Services = require("@s/services")
const RunService = Services.RunService
const Player = Services.LocalPlayer

const Remotes = require("@s/remotes")
const Items = require("@s/listeners/state").Items
const Field = require("@s/movement/field")
const Farm = require("@s/tasks").Farm
const Loot = require("@s/features/loot")
const Core = require("@s/features/mobs_core")
const Quests = require("@s/features/quests")
const WantedMobs = Core.WantedMobs

const CHECK_SECONDS = 3
const FIGHT_MAX_SECONDS = 90
const NO_SHOW_SECONDS = 10
const RETRY_SECONDS = 180
const DIED_SECONDS = 900
const EMPTY_VISIT_SECONDS = 60
const SPAWN_SECONDS = 5
--hits land at 10 to 14 studs
const DODGE_RADIUS = 18
const PASS_RANGE = 15
const MOB_RANGE = 90

const SETTINGS = { "ladybug", "beetle", "spider", "mantis", "scorpion", "werewolf" }

const settled = Core.Settled(SPAWN_SECONDS)
const blocked_until: { [string]: number? } = {}
local next_check = 0

const function get_blocked(): { [string]: boolean? }
	const now = os.clock()
	const blocked = {}
	for spawner, stamp in blocked_until do
		blocked[spawner] = if stamp and stamp > now then true else nil
	end
	return blocked
end

--mobs near the player that are after them, with the distance a walk keeps from them
const function chasing(): { [BasePart]: number }?
	const pos = State.Root.Position
	local avoid
	for mob in Items.Mob do
		const target = mob:FindFirstChild("Target")
		const root = mob:FindFirstChild("HumanoidRootPart")
		const humanoid = mob:FindFirstChildOfClass("Humanoid")
		if
			target
			and target:IsA("ObjectValue")
			and root
			and root:IsA("BasePart")
			and target.Value
			and target.Value.Name == Player.Name
			--a dead mob stays for a moment
			and not (humanoid and humanoid.Health <= 0)
			and (root.Position - pos).Magnitude < MOB_RANGE
		then
			avoid = avoid or {}
			avoid[root] = PASS_RANGE
		end
	end
	return avoid
end

Manager.Add("mobs", function(context)
	if os.clock() < next_check then
		return true
	end
	next_check = os.clock() + CHECK_SECONDS

	local wanted = {}
	if StateConfig.quest_enabled and StateConfig.quest_mobs then
		Quests.Refresh()
		wanted = WantedMobs(Quests.State.Priority :: any)
	end

	const target = Core.Next(
		StateConfig :: any,
		wanted,
		function(spawner: string)
			return settled(spawner, Remotes.IsMobReady(spawner), os.clock())
		end,
		get_blocked(),
		State.Root.Position,
		function(field: string)
			const zone = if Field.FieldNames[field] then workspace.FlowerZones:FindFirstChild(field) else nil
			return if zone and zone:IsA("BasePart") then zone.Position else nil
		end
	)
	if not target then
		return true
	end

	const console = assert(State.Console)
	const field = target.Field
	console.Status(nil, "Killing mobs in", field)
	Field.Set(field)

	const start = os.clock()
	local last_active = start
	local killed = 0
	const left = table.clone(target.Spawners)

	const function died(): boolean
		if State.Humanoid.Health > 0 then
			return false
		end
		--too strong for now, so farm for a while instead of walking straight back
		console.Warn("Died while killing mobs in", field)
		for _, spawner in left do
			blocked_until[spawner] = os.clock() + DIED_SECONDS
		end
		Player.CharacterAdded:Wait()
		task.wait(1)
		return true
	end

	while #left > 0 and os.clock() - start < FIGHT_MAX_SECONDS and RunService.Heartbeat:Wait() do
		--Farm clears the context, so a cancel that came during the wait has to be seen first
		if died() or Context.Cancelled or not State.Active or not StateConfig.autofarm then
			return false
		end

		const avoid = chasing()
		if avoid or Field.Find(State.Root.Position) ~= field then
			last_active = os.clock()
		elseif os.clock() - last_active > NO_SHOW_SECONDS then
			break
		end

		local circles
		if avoid then
			circles = {}
			for root in avoid do
				circles[root] = DODGE_RADIUS
			end
		end
		--no backing off: the bees kill a mob faster when we stay around
		Farm({ IgnoreConvert = true, IgnoreSprinklers = true, IgnoreMats = true, Avoid = circles, AvoidMobs = avoid })
		--dying cancels too, so look at that first
		if died() or Context.Cancelled then
			return false
		end

		for i = #left, 1, -1 do
			if not Remotes.IsMobReady(left[i]) then
				table.remove(left, i)
				killed += 1
			end
		end
	end

	for _, spawner in left do
		blocked_until[spawner] = os.clock() + RETRY_SECONDS
	end

	if killed > 0 then
		console.Log("Killed", killed, "mobs in", field)
		Loot(field, 12, 2)
		next_check = 0
	else
		--nothing came: farm before trying the next field
		next_check = os.clock() + EMPTY_VISIT_SECONDS
	end

	return false
end, nil, { "Passive" })

const function refresh()
	next_check = 0

	local enabled = StateConfig.quest_enabled and StateConfig.quest_mobs
	for _, id in SETTINGS do
		enabled = enabled or (StateConfig :: any)[id] == true
	end
	Manager.Cancel("mobs", enabled, State.Task1, "Cancelled", true)
end

refresh()
for _, id in SETTINGS do
	Config.OnChange(id, refresh)
end
--a setting has one OnChange callback, and other quest tasks need this one too
Config.Subscribe("quest_enabled", refresh)
Config.OnChange("quest_mobs", refresh)

return nil
