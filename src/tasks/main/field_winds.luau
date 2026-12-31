const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const State = require("@s/state")

const Field = require("@s/movement/field")
const FieldNames = Field.FieldNames

const FieldAvailable = require("@s/features/field_available")
const GetBuffTile = require("@s/remotes").GetBuffTile

const StateConfig = Config.State

const MIN_TIME_LEFT = 60

Manager.Add("field_winds", function(context)
	const now = workspace:GetServerTimeNow()
	const blacklist = StateConfig.winds_fields_bl
	const selected = StateConfig.field

	local best_stacks, best_time = 0, 0
	local best_field

	for field in FieldNames do
		if blacklist[field] then
			continue
		end

		const tile = GetBuffTile(`{field} Winds`)
		if not tile then
			continue
		end

		const stacks = tile.Combo
		const time_left = tile.TimerDur - (now - tile.TimerStart)

		if time_left <= 0 then
			continue
		end

		const rank = if field == selected then math.huge else time_left

		if
			stacks < best_stacks
			or stacks == best_stacks and rank <= best_time
			or time_left < MIN_TIME_LEFT and field ~= State.FieldName
			or not FieldAvailable(field)
		then
			continue
		end

		best_field = field
		best_stacks = stacks
		best_time = rank
	end

	if not best_field then
		return true
	end

	if best_field ~= State.FieldName then
		Field.Set(best_field, true, true)
	end

	const console = assert(State.Console)
	console.Status(true, `Farming {best_field} (winds x{best_stacks})`)
	return "farm"
end)

const function refresh()
	Manager.Cancel("field_winds", StateConfig.winds_farm, State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("winds_farm", refresh)
return nil
