const Manager = require("@s/core/manager")
const State = require("@s/state")
const Badges = require("@s/features/badges")

const Field = require("@s/movement/field")
const IsMobReady = require("@s/remotes").IsMobReady

const Config = require("@s/core/config")
const StateConfig = Config.State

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
	const badge_field = if StateConfig.badges then Badges.GetField() else nil
	const wanted = badge_field or StateConfig.field
	local field: string, reason: string? = wanted, nil
	if not badge_field then
		field, reason = avoid_boss(wanted)
	end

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

	console.Status(true, if badge_field then `Farming {field} for its badge` else `Farming {field}`)
	return "farm"
end)

Manager.EnabledTasks.set_field = true

const function refresh()
	Badges.Reset()
	Manager.Cancel("set_field", true, State.Task1, "Cancelled")
end

for _, name in { "badges", "badges_bl", "badges_prio" } do
	Config.OnChange(name, refresh)
end
return nil
