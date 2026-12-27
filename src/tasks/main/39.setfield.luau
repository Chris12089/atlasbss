const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const StateConfig = Config.State
const Field = require("@s/movement/field")
const Rotation = require("@s/features/field_rotation").New()
const Planters = require("@s/features/planters")
const Quests = require("@s/features/quests")
const RBC = require("@s/features/rbc")
const Remotes = require("@s/remotes")
const State = require("@s/state")

Manager.Add("setfield", function()
	const challenge = if StateConfig.rbc_enabled then RBC.Active(Remotes.Cache()) else nil
	const rbc_field = if challenge
			and RBC.Running(challenge)
			and challenge.ActiveQuest
		then RBC.Field(challenge.ActiveQuest, StateConfig, Field.FieldNames)
		else nil
	const planter_field = if StateConfig.planters_enabled and not RBC.Running(challenge)
		then Planters.FarmField(Config.Values, Remotes.GetPlanters(), Field.Find, Field.FieldNames)
		else nil
	const quest_field = if StateConfig.quest_enabled and not RBC.Running(challenge) then Quests.Field() else nil
	const field = rbc_field or planter_field or quest_field or Rotation.Get(StateConfig, Field.FieldNames, os.clock())
	if not field then
		return false
	end

	if field ~= State.FieldName then
		Field.Set(field, true, true)
	end

	const console = State.Console
	if console then
		console.Status(true, `Farming {field}`)
	end
	return "farm"
end)

Config.OnChange("autofarm", function(value)
	if not value then
		Rotation.Reset()
	end
end)

Manager.EnabledTasks.setfield = true
return true
