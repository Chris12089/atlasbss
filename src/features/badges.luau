const Types = require("@s/types")
const Remotes = require("@s/remotes")
const StateConfig = require("@s/core/config").State
const FieldAvailable = require("@s/features/field_available")

const REFRESH_INTERVAL = 1
local last_refresh = 0
local best_field: string?

const function get_remaining(data: Types.BadgeData): number
	return (data.GoalAmount or math.huge) - data.CurrentAmount
end

const function is_better(a: Types.BadgeData, b: Types.BadgeData): boolean
	const priority = StateConfig.badges_prio
	const tier_a, tier_b = a.LastTier or 0, b.LastTier or 0

	if priority == "Highest Level" and tier_a ~= tier_b then
		return tier_a > tier_b
	elseif priority == "Lowest Level" and tier_a ~= tier_b then
		return tier_a < tier_b
	end

	return get_remaining(a) < get_remaining(b)
end

const function GetField(): string?
	if os.clock() - last_refresh < REFRESH_INTERVAL then
		return best_field
	end

	const cache = Remotes.Cache()
	local best: Types.BadgeData?
	best_field = nil

	for name, set in Remotes.BadgeSets do
		const field = set.Task.Zone
		if
			set.Task.Type ~= "Collect Pollen"
			or not field
			or StateConfig.badges_bl[field]
			or not FieldAvailable(field)
		then
			continue
		end

		const data = Remotes.GetBadgeData(name, cache)
		if data and data.NextTier and not data.Collectible and (not best or is_better(data, best)) then
			best, best_field = data, field
		end
	end

	last_refresh = os.clock()
	return best_field
end

const function Reset()
	last_refresh = 0
end

return {
	GetField = GetField,
	Reset = Reset,
}
