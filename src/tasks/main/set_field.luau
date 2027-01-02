const Manager = require("@s/core/manager")
const State = require("@s/state")
const StateConfig = require("@s/core/config").State

const Field = require("@s/movement/field")
const IsMobReady = require("@s/remotes").IsMobReady

local last_reason: string?
local dismiss: (() -> ())?

const function avoid_boss(field: string): (string, string?)
	if field == "Coconut Field" and IsMobReady("CoconutCrab") then
		return "Spider Field", "Coconut Crab is alive"
	elseif field == "Stump Field" and not StateConfig.snail and IsMobReady("StumpSnail") then
		return "Pine Tree Forest", "Stump Snail is alive"
	end

	return field, nil
end

Manager.Add("set_field", function()
	const wanted = StateConfig.field
	const field, reason = avoid_boss(wanted)
	const console = assert(State.Console)

	if reason ~= last_reason then
		last_reason = reason

		if dismiss then
			dismiss()
			dismiss = nil
		end

		if reason then
			const message = `Farming {field} instead of {wanted}: {reason}`
			const notify = assert(State.Notify)

			dismiss = notify("Field switched", message, { Persistent = true })
			console.Log(message)
		end
	end

	if field ~= State.FieldName then
		Field.Set(field, true, true)
	end

	console.Status(true, `Farming {field}`)
	return "farm"
end)

Manager.EnabledTasks.set_field = true
return nil
