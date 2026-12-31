const Manager = require("@s/core/manager")
const StateConfig = require("@s/core/config").State
const IsMobReady = require("@s/remotes").IsMobReady
const Field = require("@s/movement/field")
const State = require("@s/state")

Manager.Add("set_field", function()
	const field = StateConfig.field
	const console = assert(State.Console)

	if field == "Coconut Field" and IsMobReady("CoconutCrab") then
		console.Status(true, "Skipping Coconut Field (Coconut Crab is ready)")
		task.wait(1)
		return false
	end

	if field == "Stump Field" and not StateConfig.snail and IsMobReady("StumpSnail") then
		console.Status(true, "Skipping Stump Field (Stump Snail is ready)")
		task.wait(1)
		return false
	end

	if field ~= State.FieldName then
		Field.Set(field, true, true)
	end

	console.Status(true, `Farming {field}`)
	return "farm"
end)

Manager.EnabledTasks.set_field = true
return nil
