const Core = require("@s/core/stall_core")
const State = require("@s/state")
const Context = State.Context
const StateConfig = require("@s/core/config").State
const Tasks = require("@s/core/tasks")
const Player = require("@s/services").LocalPlayer

const CHECK_SECONDS = 2

const tracker = Core.New()

const function cancel(name: string)
	const current = State.Task1
	if current and current.Name == name then
		Context.Cancelled = true
	end
end

const function Blocked(name: string): boolean
	return tracker.Blocked(name, os.clock())
end

const function check(restart: () -> ())
	if not StateConfig.autofarm or not StateConfig.stuck_recovery then
		tracker.Clear()
		return
	end

	const stats = Player:FindFirstChild("CoreStats")
	if not stats then
		return
	end

	const current = State.Task1
	const action = tracker.Update(os.clock(), {
		Task = if current then current.Name else nil,
		Pollen = stats.Pollen.Value,
		Honey = stats.Honey.Value,
	})
	if not action then
		return
	end

	const console = assert(State.Console)

	if action.Kind == "skip" and action.Task then
		console.Warn(`Nothing earned during "{action.Task}", skipping it for {action.Seconds // 60} minutes`)
		cancel(action.Task)
		return
	end

	console.Warn(`Nothing earned lately, {if action.Kind == "reset" then "resetting" else "restarting the farm loop"}`)
	Context.Cancelled = true
	State.Humanoid.Health = 0
	if action.Kind == "restart" then
		State.Task1, State.Task2 = nil, nil
		restart()
	end
end

const function Start(restart: () -> ())
	Tasks.Add("stall", function()
		while State.Active do
			check(restart)
			task.wait(CHECK_SECONDS)
		end
	end)
end

return { Start = Start, Blocked = Blocked }
