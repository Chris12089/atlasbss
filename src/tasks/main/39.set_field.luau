const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const StateConfig = Config.State
const Field = require("@s/movement/field")
const State = require("@s/state")
const Badges = require("@s/features/badges")

Manager.Add("set_field", function()
	const badge_field = if StateConfig.badges then Badges.GetField() else nil
	const field = badge_field or StateConfig.field

	if field ~= State.FieldName then
		Field.Set(field, true, true)
	end

	const console = assert(State.Console)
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

return true
