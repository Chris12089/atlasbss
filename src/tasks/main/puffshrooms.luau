const Types = require("@s/types")
const Manager = require("@s/core/manager")

const State = require("@s/state")
const Context = State.Context

const StateConfig = require("@s/core/config").State
const RunService = require("@s/services").RunService

const Quests = require("@s/features/quests")
const Puffshrooms = require("@s/features/puffshrooms")

const SetField = require("@s/movement/field").Set
const Farm = require("@s/tasks").Farm

const Items = require("@s/listeners/state").Items
const Bucket = Items.Puffshroom
const Spores = Items.PuffshroomSpore

const function get_distance(pos: Vector3): number
	const start_pos = State.Root.Position
	const dx = pos.X - start_pos.X
	const dz = pos.Z - start_pos.Z
	return dx * dx + dz * dz
end

const function is_better(a: Types.Puffshroom, b: Types.Puffshroom): boolean
	if a.Rarity ~= b.Rarity then
		return a.Rarity > b.Rarity
	end

	const prio_a = Puffshrooms.IsPriorityField(a.Field)
	const prio_b = Puffshrooms.IsPriorityField(b.Field)

	if prio_a ~= prio_b then
		return prio_a
	end

	if StateConfig.puffs_high_lvl_priority and a.Level ~= b.Level then
		return a.Level > b.Level
	end

	return get_distance(a.Pos) < get_distance(b.Pos)
end

const function get_best_puff(): (Instance?, Types.Puffshroom?)
	local id
	local best

	for instance, data in Bucket do
		if Puffshrooms.IsAllowed(data) and (not best or is_better(data, best)) then
			id = instance
			best = data
		end
	end

	return id, best
end

const function get_spore_field(): string?
	local field: string?
	local nearestd: number?

	for pos, data in Spores do
		const distance = get_distance(pos)

		if (not nearestd or distance < nearestd) and Puffshrooms.IsFieldAllowed(data.Field) then
			field = data.Field
			nearestd = distance
		end
	end

	return field
end

const LOOT_RANGE = 25
const MAX_LOOT_TIME = 30

const function has_loot(tokens: { [number]: Vector3? }, origin: Vector3?, now: number): boolean
	if not next(tokens) then
		return false
	end

	const root = State.Root.Position
	const speed = State.Humanoid.WalkSpeed
	for id, pos in tokens do
		if math.abs(pos.Y - root.Y) > 6 then
			continue
		end

		if origin then
			const dx, dz = pos.X - origin.X, pos.Z - origin.Z
			if dx * dx + dz * dz > LOOT_RANGE * LOOT_RANGE then
				continue
			end
		end

		const token = Items.TokensIdMap[id]
		if not token then
			return true
		end

		const reach = (token.End - now - 0.5) * speed
		const dx, dz = pos.X - root.X, pos.Z - root.Z
		if reach >= 0 and dx * dx + dz * dz <= reach * reach then
			return true
		end
	end

	return false
end

const function collect_loot(data: Types.Puffshroom)
	const options: Types.Context = {
		Origin = data.Pos,
		SkipFlower = true,

		NoFarm = true,
		LootOnly = true,
		IgnorePrioBuff = true,
		IgnoreTokenLink = true,
	}

	const bucket = assert(Items.Field[data.Field])
	const start = os.clock()
	const deadline = start + MAX_LOOT_TIME
	local end_time = start + 4

	while not Context.Cancelled and os.clock() < end_time do
		RunService.Heartbeat:Wait()
		const now = os.clock()
		if Context.Cancelled or now >= end_time then
			break
		end

		const sticker_loot = has_loot(bucket.Sticker, nil, now)
		options.Range = if sticker_loot then nil else LOOT_RANGE

		-- Only scan item tokens when a drop could extend the current window.
		if now + 2 > end_time and (sticker_loot or has_loot(bucket.ItemToken, data.Pos, now)) then
			end_time = math.min(deadline, now + 2)
		end

		Farm(options)
	end
end

const function farm_puff(instance: Instance, data: Types.Puffshroom)
	const console = assert(State.Console)
	console.Status(nil, `Farming lvl {data.Level} {string.lower(data.RarityName)} puffshroom in {data.Field}`)
	SetField(data.Field, true)

	const options: Types.Context = {
		OneSprinkler = data.Pos,
		Origin = data.Pos,
		Range = LOOT_RANGE,
	}

	while instance.Parent and RunService.Heartbeat:Wait() and not Context.Cancelled do
		Farm(options)
	end

	if Context.Cancelled then
		return
	end

	Items.PuffshroomLooting = true
	collect_loot(data)
	Items.PuffshroomLooting = nil
end

Manager.Add("puffshrooms", function()
	if not next(Bucket) and not next(Spores) then
		Manager.EnabledTasks.puffshrooms = nil
		return true
	end

	if StateConfig.quest_enabled and StateConfig.quest_puffs then
		Quests.Refresh()
	end

	local current = Items.PuffshroomCurrent
	local data = if current then Bucket[current] else nil

	if not data then
		current, data = get_best_puff()
		Items.PuffshroomCurrent = current
	end

	if current and data then
		farm_puff(current, data)
		return false
	end

	--wait for the puff to spawn
	const field = get_spore_field()

	if field then
		SetField(field, true)
		return "farm"
	end

	return true
end)
return nil
