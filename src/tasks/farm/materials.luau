const Manager = require("@s/core/manager")
const Tasks = require("@s/core/tasks")
const Materials = require("@s/features/materials").Run

const State = require("@s/state")
const Config = require("@s/core/config")
const StateConfig = Config.State

Manager.Add("materials", function(context)
	if not StateConfig.materials and not context.Gumdrops then
		Manager.EnabledTasks.materials = nil
		return true
	end

	return Materials(context, {
		Gumdrops = context.Gumdrops,
	})
end, { "SkipMats" })

const function refresh()
	Manager.Cancel("materials", StateConfig.materials, State.Task2, "Cancelled2", true)
end

refresh()
Config.OnChange("materials", refresh)

--Run interval timers on a background loop as well, since long main tasks (movement, planters, toys)
--can prevent the farm fallback queue from reaching the materials task on time. Materials updates
--PlayerActiveTimes synchronously when firing, so overlapping calls cannot double-use an item.
Tasks.Add("materials_timer", function()
	while task.wait(1) do
		if StateConfig.materials and State.Active and State.Humanoid and State.Humanoid.Health > 0 then
			pcall(Materials, nil, nil, nil, nil)
		end
	end
end)
return nil
