const Manager = require("@s/core/manager")
const State = require("@s/state")

const Config = require("@s/core/config")
const StateConfig = Config.State

const Field = require("@s/movement/field")
const FieldNames = Field.FieldNames

const FieldAvailable = require("@s/features/field_available")
const Remotes = require("@s/remotes")

-- Walking to another field for the last seconds of a 15 minute boost is not worth it.
const MIN_TIME_LEFT = 60

const function get_boost(field: string, now: number): (number, number)
	const tile = Remotes.GetBuffTile(`{field} Boost`)
	if not tile or type(tile.TimerStart) ~= "number" or type(tile.TimerDur) ~= "number" then
		return 0, 0
	end

	const left = tile.TimerStart + tile.TimerDur - now
	if left <= 0 then
		return 0, 0
	end

	const stacks = if type(tile.Combo) == "number" and tile.Combo > 0 then tile.Combo else 1
	return stacks, left
end

Manager.Add("field_boost", function()
	if StateConfig.boosters_enabled ~= true then
		return true
	end

	const now = workspace:GetServerTimeNow()
	const blacklist = StateConfig.boosters_fields_bl
	const min_boost = if type(StateConfig.boosters_min) == "number" then StateConfig.boosters_min else 1
	const home = StateConfig.field
	const current = State.FieldName

	local best_field: string? = nil
	local best_stacks = 0
	local best_left = 0

	for field in FieldNames do
		if (type(blacklist) == "table" and blacklist[field] == true) or not FieldAvailable(field) then
			continue
		end

		const stacks, left = get_boost(field, now)
		if stacks < min_boost or stacks == 0 then
			continue
		end

		const enough_time = left >= MIN_TIME_LEFT or field == current
		local better = stacks > best_stacks or (stacks == best_stacks and left > best_left)
		if stacks == best_stacks and best_field then
			if (field == home) ~= (best_field == home) then
				better = field == home
			elseif (field == current) ~= (best_field == current) then
				better = field == current
			end
		end

		if enough_time and (best_field == nil or better) then
			best_field = field
			best_stacks = stacks
			best_left = left
		end
	end

	if not best_field then
		return true
	end

	if best_field ~= current then
		Field.Set(best_field, true, true)
	end

	const console = assert(State.Console)
	console.Status(true, `Farming {best_field} (field boost x{best_stacks})`)
	return "farm"
end)

const function refresh()
	Manager.Cancel("field_boost", StateConfig.boosters_enabled, State.Task1, "Cancelled", true)
end

refresh()
Config.Subscribe("boosters_enabled", refresh)
Config.Subscribe("boosters_min", refresh)
Config.Subscribe("boosters_fields_bl", refresh)
return nil
