const Manager = require("@s/core/manager")
const StateConfig = require("@s/core/config").State
const Field = require("@s/movement/field")
const State = require("@s/state")
const Boosts = require("@s/features/boosts")

Manager.Add("setfield", function()
	const field = Boosts.FarmField() or StateConfig.field

	if field ~= State.FieldName then
		Field.Set(field, true, true)
	end

	const console = assert(State.Console)
	console.Status(true, `Farming {field}`)
	return "farm"
end)

Manager.EnabledTasks.setfield = true
return true
