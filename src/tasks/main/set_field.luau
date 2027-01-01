const Manager = require("@s/core/manager")
const State = require("@s/state")

const Field = require("@s/movement/field")
const IsMobReady = require("@s/remotes").IsMobReady

const Config = require("@s/core/config")
const StateConfig = Config.State

Manager.Add("set_field", function()
	local field = StateConfig.field
	const console = assert(State.Console)

	local reason: string?
	if field == "Coconut Field" and IsMobReady("CoconutCrab") then
		field = "Spider Field"
		reason = "Coconut Crab is alive"
	elseif field == "Stump Field" and not StateConfig.snail and IsMobReady("StumpSnail") then
		field = "Pine Tree Forest"
		reason = "Stump Snail is alive"
	end

	if reason then
		const previous = StateConfig.field
		Config.Set("field", field, true)

		const notify = assert(State.Notify)
		notify("Field switched", `Switched from {previous} to {field} because {reason}.`, { Persistent = true })
		console.Log(`Switched from {previous} to {field} ({reason})`)
	end

	if field ~= State.FieldName then
		Field.Set(field, true, true)
	end

	console.Status(true, `Farming {field}`)
	return "farm"
end)

Manager.EnabledTasks.set_field = true
return nil
