const Tasks = require("@s/core/tasks")
const GetUpdateEvent = require("@s/core/config").GetUpdateEvent

const GetPlanters = require("@s/remotes").GetPlanters
const GetPlanterText = require("@s/features/planters/timer").GetText

const updates = {
	GetUpdateEvent("planter_timer1"),
	GetUpdateEvent("planter_timer2"),
	GetUpdateEvent("planter_timer3"),
}

Tasks.Add("planter_timers", function()
	while true do
		const planters = GetPlanters()

		for index, update in updates do
			const planter = planters[index]
			update(if planter then GetPlanterText(planter) else `Planter {index}: 0?`)
		end

		task.wait(1)
	end
end)
return nil
