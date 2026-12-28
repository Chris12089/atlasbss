const Manager = require("@s/core/manager")

const State = require("@s/state")
const Field = require("@s/movement/field")
const Boosts = require("@s/features/boosts")

--a strong field boost ends after 15 minutes, while mobs, planters and quests can wait
Manager.Add("boostfirst", function()
	const field = Boosts.HoldField()
	if not field then
		return true
	end

	if field ~= State.FieldName then
		Field.Set(field, true, true)
	end

	const console = assert(State.Console)
	console.Status(true, `Farming boosted {field}`)
	return "farm"
end)

--HoldField looks at the settings itself: a setting has one OnChange callback, and 23.toys uses the one of "boosters_enabled"
Manager.EnabledTasks.boostfirst = true

return nil
