const State = require("@s/state")
const StateConfig = require("@s/core/config").State

const FieldNames = require("@s/movement/field").FieldNames
const FieldAvailable = require("@s/features/field_available")
const GetBuffTile = require("@s/remotes").GetBuffTile

--walking to a field for less than this is not worth it
const MIN_TIME_LEFT = 60

const function get_winds(field: string, now: number): (number, number)
	const tile = GetBuffTile(`{field} Winds`)
	if not tile then
		return 0, 0
	end

	const time_left = tile.TimerDur - (now - tile.TimerStart)
	return if time_left > 0 then tile.Combo or 1 else 0, time_left
end

--- Returns the allowed field with the most winds and its stacks. The selected field wins ties
return function(): (string?, number)
	const now = workspace:GetServerTimeNow()
	const blacklist = StateConfig.winds_fields_bl
	const selected = StateConfig.field

	local best_stacks, best_time = get_winds(selected, now), math.huge
	local best = if best_stacks > 0 and not blacklist[selected] then selected else nil

	for field in FieldNames do
		if field == selected or blacklist[field] then
			continue
		end

		const stacks, time_left = get_winds(field, now)

		if
			stacks == 0
			or stacks < best_stacks
			or stacks == best_stacks and time_left <= best_time
			or time_left < MIN_TIME_LEFT and field ~= State.FieldName
			or not FieldAvailable(field)
		then
			continue
		end

		best, best_stacks, best_time = field, stacks, time_left
	end

	return best, best_stacks
end
