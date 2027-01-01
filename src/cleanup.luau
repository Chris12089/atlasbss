const State = require("@s/state")
const Hooks = require("@s/listeners/state").List

const Listeners = require("@s/core/listeners")
const Tasks = require("@s/core/tasks")

const Services = require("@s/services")
const WaitWhile = Services.WaitWhile
const CloseWebsocket = require("@s/integrations/websocket").Close

return function(screen: ScreenGui)
	State.Active = false
	State.Context.Cancelled = true
	CloseWebsocket()

	if Listeners.Get("window_unfocused") then
		Services.RunService:Set3dRenderingEnabled(true)
	end

	Listeners.DisconnectAll()
	Tasks.CancelAll()

	if _G.dev then
		require("@s/movement/pathfinding/draw_route").Destroy()
	end

	const gyro = State.Gyro
	const root = State.Root

	if gyro then
		gyro:Destroy()
		State.Gyro = nil
	end

	WaitWhile(function()
		return root.AssemblyLinearVelocity.Magnitude > 0.1
	end, 2)

	for hook in Hooks do
		restorefunction(hook)
	end

	if _G.atlas == screen then
		_G.atlas = nil
	end
end
