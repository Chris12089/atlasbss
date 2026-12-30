const Types = require("@s/types")
const StateConfig = require("@s/core/config").State
const StateQuests = require("@s/features/quests").State
const Items = require("@s/listeners/state").Items

const Remotes = require("@s/remotes")
const IsMobReady = Remotes.IsMobReady
const GetBuffInfo = Remotes.GetBuffInfo

const RARITIES: { [string]: number? } = {
	Common = 1,
	Rare = 2,
	Epic = 3,
	Legendary = 4,
	Mythic = 5,
}

--2 hours + 5 minutes
const BLESSING_REFRESH = 2 * 3600 + 5 * 60

const function is_quest_field(field: string): boolean
	if not (StateConfig.quest_enabled and StateConfig.quest_puffs) then
		return false
	end

	for _, quest in StateQuests.Puffshrooms do
		if not quest.Field or quest.Field == field then
			return true
		end
	end

	return false
end

const function already_maintained(): boolean
	if not StateConfig.puffs_maintain then
		return false
	end

	const start, combo = GetBuffInfo("Puffshroom Blessing")
	return start ~= nil and combo == 100 and workspace:GetServerTimeNow() - start < BLESSING_REFRESH
end

--- "4:32" or "32s"
const function get_time_left(text: string): number
	const mins, secs = string.match(text, "(%d+):(%d+)")
	if mins and secs then
		return (tonumber(mins) or 0) * 60 + (tonumber(secs) or 0)
	end

	return tonumber(string.match(text, "(%d+)s")) or 0
end

const function IsPriorityField(field: string): boolean
	if StateConfig.puffs_priority_fields[field] then
		return true
	end

	if StateConfig.quest_enabled and StateConfig.quest_puffs then
		for _, quest in StateQuests.Puffshrooms do
			if quest.Field == field then
				return true
			end
		end
	end

	return false
end

const function IsFieldAllowed(field: string): boolean
	if
		StateConfig.puffs_fields_bl[field]
		or field == "Stump Field" and IsMobReady("StumpSnail")
		or field == "Coconut Field" and IsMobReady("CoconutCrab")
		or field == "Mountain Top Field" and Items.Mondo
	then
		return false
	end

	return StateConfig.puffs_enabled and not already_maintained() or is_quest_field(field)
end

const function IsAllowed(data: Types.Puffshroom): boolean
	return data.Level >= StateConfig.puffs_min_lvl
		and data.Level <= StateConfig.puffs_max_lvl
		and data.Rarity >= (RARITIES[StateConfig.puffs_min_rarity] or 1)
		and get_time_left(data.TimeLabel.Text) >= StateConfig.puffs_min_time
		and IsFieldAllowed(data.Field)
end

return {
	Rarities = RARITIES,
	IsPriorityField = IsPriorityField,
	IsFieldAllowed = IsFieldAllowed,
	IsAllowed = IsAllowed,
}
