const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const StateConfig = Config.State
const Field = require("@s/movement/field")
const Rotation = require("@s/features/field_rotation").New()
const Planters = require("@s/features/planters")
const Quests = require("@s/features/quests")
const Badges = require("@s/features/badges")
const Boosters = require("@s/features/boosters")
const Guiding = require("@s/features/guiding")
const Items = require("@s/listeners/state").Items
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
	const badge_field = if StateConfig.badges and not RBC.Running(challenge)
		then Badges.Field(StateConfig, Remotes.Badges.GetOrderedSets(), function(name)
			return Remotes.Badges.GetSetData(name, Remotes.Cache())
		end, Field.FieldNames)
		else nil
	const boost_field = if StateConfig.boosters_enabled and not RBC.Running(challenge)
		then Boosters.Field(
			StateConfig,
			Field.FieldNames,
			Remotes.GetBuffTile,
			workspace:GetServerTimeNow(),
			State.FieldName
		)
		else nil
	const guiding_field = if StateConfig.guiding and not RBC.Running(challenge)
		then Guiding.Field(StateConfig, Items.Guiding, Field.FieldNames, State.FieldName, State.Root.Position)
		else nil
	const field = rbc_field
		or planter_field
		or quest_field
		or guiding_field
		or boost_field
		or badge_field
		or Rotation.Get(StateConfig, Field.FieldNames, os.clock())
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
