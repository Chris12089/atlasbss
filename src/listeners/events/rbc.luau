const Context = require("@s/state").Context
const EnabledTasks = require("@s/core/manager").EnabledTasks
const Listeners = require("@s/core/listeners")

const Events = require("@s/remotes").Events
const event_start = Events.RoboBearRoundStart.OnClientEvent
const event_end = Events.RoboBearRoundEnd.OnClientEvent

const function on_start()
	EnabledTasks.rbc = true
	Context.Cancelled = true
end

const function on_end()
	EnabledTasks.rbc = nil
	Context.Cancelled = true
end

return function(enabled: boolean)
	if enabled and not Listeners.Get("rbc1") then
		Listeners.Add("rbc1", event_start:Connect(on_start))
		Listeners.Add("rbc2", event_end:Connect(on_end))
	else
		Listeners.Disconnect("rbc1")
		Listeners.Disconnect("rbc2")
	end
end
