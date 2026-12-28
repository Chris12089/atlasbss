const Types = require("@s/types")
const Manager = require("@s/core/manager")

const Config = require("@s/core/config")
const StateConfig = Config.State

const State = require("@s/state")
const Context = State.Context

const Items = require("@s/listeners/state").Items
const Puffshrooms = Items.Puffshroom

const PuffsToggle = require("@s/listeners/events/puffshrooms")
const StateQuests = require("@s/features/quests").State

const RunService = require("@s/services").RunService
const Remotes = require("@s/remotes")
const GetBuffTile = Remotes.GetBuffTile
const IsMobReady = Remotes.IsMobReady

const Field = require("@s/movement/field")
const FindField = Field.Find
const SetField = Field.Set

const Farm = require("@s/tasks").Farm

const RARITY_MIN: { read [string]: number? } = {
	Common = 1,
	Rare = 2,
	Epic = 3,
}

const HUNT_RARITIES: { read [string]: number? } = {
	Rare = 2,
	Epic = 3,
	Legendary = 4,
	Mythic = 5,
}

const BLESSING_REFRESH_AT = 300
const RUN_RESET_GAP = 120
const LOOT_MAX_TIME = 5
const PUFF_RANGE = 24

const field_counts: { [string]: number } = {}
const prio_fields: { [string]: boolean? } = {}
const quest_fields: { [string]: boolean? } = {}

local breaks = 0
local last_break = 0

const function rebuild_prio_fields()
	table.clear(prio_fields)

	const mode = StateConfig.puffs_field_prio
	local list: { string }?

	if mode == "Blue" then
		list = Field.ListBlue()
	elseif mode == "Red" then
		list = Field.ListRed()
	elseif mode == "White" then
		list = Field.ListWhite()
	elseif mode == "Custom" then
		for field in StateConfig.puffs_priority_fields do
			prio_fields[field] = true
		end
		return
	end

	if list then
		for _, field in list do
			prio_fields[field] = true
		end
	end
end

const function refresh_quest_fields()
	table.clear(quest_fields)

	if not StateConfig.quest_enabled or not StateConfig.quest_puffs then
		return
	end

	for _, quest in StateQuests.Puffshrooms do
		if quest.Field then
			quest_fields[quest.Field] = true
		end
	end
end

const function parse_time_left(label: TextLabel?): number?
	if not label or not label.Parent then
		return nil
	end

	const text = label.Text

	const mins, secs = string.match(text, "(%d+):(%d+)")
	if mins and secs then
		return (tonumber(mins) or 0) * 60 + (tonumber(secs) or 0)
	end

	const only_secs = string.match(text, "(%d+)s")
	if only_secs then
		return tonumber(only_secs)
	end

	return nil
end

const function is_field_blocked(field: string): boolean
	return field == "Stump Field" and IsMobReady("StumpSnail")
		or field == "Coconut Field" and IsMobReady("CoconutCrab")
		or field == "Mountain Top Field" and Items.Mondo ~= nil
end

const function needs_blessing(): boolean
	if not StateConfig.puffs_maintain then
		return false
	end

	const tile = GetBuffTile("Puffshroom Blessing")
	if not tile then
		return true
	end

	const elapsed = workspace:GetServerTimeNow() - tile.TimerStart
	return tile.TimerDur - elapsed < BLESSING_REFRESH_AT
end

const function is_eligible(data: Types.Puffshroom, min_rarity: number, quest_only: boolean): boolean
	const field = data.Field
	const is_quest = quest_fields[field] == true

	if is_field_blocked(field) then
		return false
	end

	if quest_only then
		if not is_quest then
			return false
		end
	elseif not is_quest and StateConfig.puffs_fields_bl[field] then
		return false
	end

	if data.Level < StateConfig.puffs_min_lvl or data.Level > StateConfig.puffs_max_lvl then
		return false
	end

	if not is_quest and data.Rarity < min_rarity then
		return false
	end

	const time_left = parse_time_left(data.TimeLabel)
	if time_left and time_left < StateConfig.puffs_min_time then
		return false
	end

	return true
end

const function is_better(
	prio: number,
	count: number,
	rarity: number,
	level: number,
	distance: number,
	best_prio: number,
	best_count: number,
	best_rarity: number,
	best_level: number,
	best_dist: number
): boolean
	if prio ~= best_prio then
		return prio > best_prio
	end

	if count ~= best_count then
		return count > best_count
	end

	if rarity ~= best_rarity then
		return rarity > best_rarity
	end

	if StateConfig.puffs_high_lvl_priority and level ~= best_level then
		return level > best_level
	end

	return distance < best_dist
end

const function pick_puffshroom(): (Instance?, Types.Puffshroom?, number?)
	if breaks > 0 and os.clock() - last_break > RUN_RESET_GAP then
		breaks = 0
	end

	refresh_quest_fields()
	table.clear(field_counts)

	const min_rarity = RARITY_MIN[StateConfig.puffs_min_rarity] or 1
	const quest_only = not StateConfig.puffs_enabled

	for _, data in Puffshrooms do
		if is_eligible(data, min_rarity, quest_only) then
			const field = data.Field
			field_counts[field] = (field_counts[field] or 0) + 1
		end
	end

	const start_pos = State.Root.Position
	const current_field = FindField(start_pos)
	const maintain = needs_blessing()

	const hunt_rarity = HUNT_RARITIES[StateConfig.puffs_hunt_rarity] or 3
	const hunt_after = StateConfig.puffs_hunt_after

	local id
	local nearest

	local best_prio = -1
	local best_count = 0
	local best_rarity = 0
	local best_level = 0
	local best_dist = 0

	for i, data in Puffshrooms do
		if not is_eligible(data, min_rarity, quest_only) then
			continue
		end

		const field = data.Field
		const rarity = data.Rarity
		const level = data.Level

		const pos = data.Pos
		const dx = pos.X - start_pos.X
		const dz = pos.Z - start_pos.Z
		const distance = dx * dx + dz * dz

		if maintain then
			const prio = if field == current_field then 1 else 0
			const better = not nearest
				or prio > best_prio
				or prio == best_prio and (level < best_level or level == best_level and distance < best_dist)

			if better then
				id = i
				nearest = data
				best_prio = prio
				best_level = level
				best_dist = distance
			end

			continue
		end

		const is_hunt = rarity >= hunt_rarity or hunt_after > 0 and breaks >= hunt_after and rarity >= 2
		const is_prio = prio_fields[field] == true or quest_fields[field] == true

		const prio = if is_hunt
			then 4 + rarity
			elseif is_prio and field == current_field then 3
			elseif is_prio then 2
			elseif field == current_field then 1
			else 0

		const count = field_counts[field] or 1

		if
			not nearest
			or is_better(
				prio,
				count,
				rarity,
				level,
				distance,
				best_prio,
				best_count,
				best_rarity,
				best_level,
				best_dist
			)
		then
			id = i
			nearest = data

			best_prio = prio
			best_count = count
			best_rarity = rarity
			best_level = level
			best_dist = distance
		end
	end

	return id, nearest, best_prio
end

const function farm_puffshroom(instance: Instance, data: Types.Puffshroom): boolean
	SetField(data.Field, true)

	const console = assert(State.Console)
	console.Status(true, `Farming Lvl {data.Level} {data.RarityName} Puffshroom in {data.Field}`)

	const options: Types.Context = {
		Origin = data.Pos,
		Range = PUFF_RANGE,
	}

	while instance.Parent and RunService.Heartbeat:Wait() and not Context.Cancelled do
		Farm(options)
	end

	if Context.Cancelled then
		return false
	end

	breaks += 1
	last_break = os.clock()

	const loot_options: Types.Context = {
		Loot = true,
		Origin = data.Pos,
		Range = PUFF_RANGE,
	}

	const start = os.clock()
	local last_farmed

	while not Context.Cancelled and os.clock() - start < LOOT_MAX_TIME and RunService.Heartbeat:Wait() do
		if Farm(loot_options) then
			last_farmed = os.clock()
		end

		if last_farmed and os.clock() - last_farmed > 1.5 then
			break
		end
	end

	return not Context.Cancelled
end

Manager.Add("puffshrooms", function()
	if not next(Puffshrooms) then
		Manager.EnabledTasks.puffshrooms = nil
		Items.PuffshroomCurrentPrio = nil
		return true
	end

	const instance, data, prio = pick_puffshroom()
	if not instance or not data then
		Items.PuffshroomCurrentPrio = nil
		return true
	end

	Items.PuffshroomCurrentPrio = prio
	const ok = farm_puffshroom(instance, data)
	Items.PuffshroomCurrentPrio = nil

	return ok
end)

Config.OnChange("puffs_enabled", PuffsToggle)
Config.OnChange("quest_puffs", PuffsToggle)
Config.Subscribe("quest_enabled", PuffsToggle)

Config.OnChange("puffs_field_prio", rebuild_prio_fields)
Config.OnChange("puffs_priority_fields", rebuild_prio_fields)

rebuild_prio_fields()
PuffsToggle()
return nil
