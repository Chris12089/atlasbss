const Manager = require("@s/core/manager")
const Materials = require("@s/features/materials").Run

const State = require("@s/state")
const Config = require("@s/core/config")
const StateConfig = Config.State

Manager.Add("materials", function(context)
	if not StateConfig.materials and not context.Gumdrops and not context.QuestItems then
		Manager.EnabledTasks.materials = nil
		return true
	end

	return Materials(context, {
		Gumdrops = context.Gumdrops,
		QuestItems = context.QuestItems,
	})
end, true, { "IgnoreMats" })

const function refresh()
	Manager.Cancel("materials", StateConfig.materials, State.Task2, "Cancelled2", true)
end

refresh()
Config.OnChange("materials", refresh)
return nil
