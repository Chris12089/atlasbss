const Manager = require("@s/core/manager")
const Items = require("@s/listeners/state").Items
const Heartbeat = require("@s/services").RunService.Heartbeat

const Config = require("@s/core/config")
const StateConfig = Config.State
const Values = Config.Values

const State = require("@s/state")
const Context = State.Context

const Remotes = require("@s/remotes")
const Field = require("@s/movement/field")
const Quests = require("@s/features/quests")

const Farm = require("@s/tasks").Farm
const Loot = require("@s/features/loot")
const AvoidMobs = require("@s/tasks/farm/avoid/avoid_mobs")

const Mobs = require("@s/utils/constants/mobs")
const MobSettings = Mobs.Settings
const MobSpawners = Mobs.Spawners

const flower_zones = workspace.FlowerZones :: any
const skipped_until: { [string]: number? } = {}
local next_check = 0

const function get_enabled(): { [string]: boolean? }
	const enabled = {}
	for _, id in MobSettings do
		enabled[id] = Values[id] == true
	end

	if StateConfig.quest_enabled and StateConfig.quest_mobs then
		Quests.Refresh()

		for _, quest in Quests.State.Priority do
			const id = if quest.MonsterType then MobSettings[quest.MonsterType] else nil

			if id then
				enabled[id] = true
			end
		end
	end

	return enabled
end

const function find_target(): (string?, { [string]: number })
	const now = os.clock()
	const start_pos = State.Root.Position

	const enabled = get_enabled()
	const kill_times = Remotes.Cache().MonsterTimes

	local nearest
	local nearestd = math.huge
	local nearest_spawners = {}

	for field, spawners in MobSpawners do
		if not Field.FieldNames[field] then
			continue
		end

		const ready = {}
		for spawner, id in spawners do
			if enabled[id] and now >= (skipped_until[spawner] or 0) and Remotes.IsMobReady(spawner) then
				ready[spawner] = kill_times[spawner] or 0
			end
		end

		if next(ready) then
			const zone = flower_zones[field]
			const pos = zone.Position

			const dx = pos.X - start_pos.X
			const dz = pos.Z - start_pos.Z
			const distance = dx * dx + dz * dz

			if distance < nearestd then
				nearest = field
				nearestd = distance
				nearest_spawners = ready
			end
		end
	end

	return nearest, nearest_spawners
end

const function skip_for(spawners: { [string]: number }, seconds: number)
	const end_time = os.clock() + seconds
	for spawner in spawners do
		skipped_until[spawner] = end_time
	end
end

Manager.Add("mobs", function()
	-- stylua: ignore
	if os.clock() < next_check then return true end
	next_check = os.clock() + 3

	-- stylua: ignore start
	const field, left = find_target()
	if not field then return true end
	-- stylua: ignore end

	const console = assert(State.Console)
	console.Status(nil, "Killing mobs in", field)
	Field.Set(field)

	const start = os.clock()
	local last_active = start

	const mob_roots: { [BasePart]: boolean? } = {}
	local killed = 0

	while next(left) and os.clock() - start < 90 do
		for mob in Items.Mob do
			const root = if AvoidMobs.IsChasing(mob) then mob:FindFirstChild("HumanoidRootPart") else nil

			if root and root:IsA("BasePart") and (root.Position - State.Root.Position).Magnitude < 90 then
				mob_roots[root] = true
				last_active = os.clock()
			end
		end

		const avoid = AvoidMobs.GetAvoid()

		if Field.Find(State.Root.Position) ~= field then
			last_active = os.clock()
		elseif os.clock() - last_active > 10 then
			break
		end

		Farm({
			SkipConvert = true,
			SkipSprinklers = true,
			SkipMats = true,
			Avoid = avoid,
			AvoidMobs = avoid ~= nil,
		})
		Heartbeat:Wait()

		if State.Humanoid.Health <= 0 then
			--too strong for now
			console.Warn("Died while killing mobs in", field)
			skip_for(left, 900)
			return false
		elseif Context.Cancelled then
			return false
		end

		const kill_times = Remotes.Cache().MonsterTimes
		for spawner, last_kill in left do
			if (kill_times[spawner] or 0) ~= last_kill then
				left[spawner] = nil
				killed += 1
			end
		end
	end

	--when a mob did not die in time or show up
	skip_for(left, 180)

	if killed > 0 then
		console.Log("Killed", killed, "mobs in", field)
		const origins: { Vector3 } = {}

		for root in mob_roots do
			table.insert(origins, root.Position)
		end

		if #origins == 0 then
			table.insert(origins, State.Root.Position)
		end

		Loot(field, 2, 12, origins)
	else
		--farm before trying next mob
		next_check = os.clock() + 60
	end

	return false
end, { "Passive" })

const function refresh()
	table.clear(skipped_until)
	local enabled = StateConfig.quest_enabled and StateConfig.quest_mobs

	for _, id in MobSettings do
		enabled = enabled or Values[id] == true
	end

	next_check = 0
	Manager.Cancel("mobs", enabled, State.Task1, "Cancelled", true)
end

for _, id in MobSettings do
	Config.OnChange(id, refresh)
end
Config.OnChange("quest_mobs", refresh)

refresh()
return refresh
