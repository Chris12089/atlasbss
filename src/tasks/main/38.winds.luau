const Manager = require("@s/core/manager")
const Config = require("@s/core/config")

const State = require("@s/state")
const Field = require("@s/movement/field")
const FindWinds = require("@s/features/winds")

Manager.Add("winds", function()
	const field, stacks = FindWinds()
	if not field then
		return true
	end

	if field ~= State.FieldName then
		Field.Set(field, true, true)
	end

	const console = assert(State.Console)
	console.Status(true, `Farming {field} (winds x{stacks})`)
	return "farm"
end)

const function refresh()
	Manager.Cancel("winds", Config.State.winds_farm, State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("winds_farm", refresh)
return nil
