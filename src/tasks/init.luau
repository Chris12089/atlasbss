const Types = require("@s/types")
const Config = require("@s/core/config")
const StateConfig = Config.State
const SetActivity = require("@s/features/activity_clock").Set

const State = require("@s/state")
const Context = State.Context

const Manager = require("@s/core/manager")
const EnabledTasks = Manager.EnabledTasks
const Queue = Manager.Queue
const Fallback = Manager.Fallback

const Tasks = require("@s/core/tasks")
const IsPlayerFrozen = require("@s/remotes").IsPlayerFrozen
const RunService = require("@s/services").RunService

const TASK_ERROR_INTERVAL = 1
const last_task_error: { [string]: number? } = {}

const function should_skip(skip_conditions: { Types.TaskSkipCondition? }): boolean
	for _, v in skip_conditions do
		if Context[v] then
			return true
		end
	end

	return false
end

const function running(): boolean
	return State.Active and StateConfig.autofarm and State.Humanoid.Health > 0
end

const function track_activity()
	const farm = State.Task2
	if farm then
		if farm.Name == "convert" then
			SetActivity("converting")
		elseif farm.Name == "move_to_field" then
			SetActivity("traveling")
		else
			SetActivity("farming")
		end
		return
	end

	const main = State.Task1
	if main then
		SetActivity(if main.Name == "set_field" then "farming" else "other")
	else
		SetActivity("idle")
	end
end

-- A task may yield across an autofarm toggle.
Config.Subscribe("autofarm", function()
	if running() then
		track_activity()
	else
		SetActivity("idle")
	end
end)

const function run_task(data: Types.Task, fallback: boolean): (boolean | string)?
	Context.Cancelled = nil
	Context.Cancelled2 = nil

	if fallback then
		State.Task2 = data
		const prio = Manager.Priorities.move_to_field

		if prio and data.Priority > prio then
			State.Status = "farm"
		end
	else
		State.Task1 = data
		State.Task2 = nil
	end

	track_activity()
	const identity = getthreadidentity()

	const ok, result = xpcall(data.FN, function(message)
		return debug.traceback(tostring(message), 2)
	end, Context)

	setthreadidentity(identity)
	State.Status = nil

	if fallback then
		State.Task2 = nil
		Context.Priority = nil
		if running() then
			track_activity()
		else
			SetActivity("idle")
		end
	end

	if ok then
		return result
	end

	const now = os.clock()
	const last = last_task_error[data.Name]

	if not last or now - last >= TASK_ERROR_INTERVAL then
		last_task_error[data.Name] = now

		const shown, reason = pcall(function()
			const notify = assert(State.Notify)
			notify(`Task Error: {data.Name}`, tostring(result), { Type = "error", Persistent = true })
		end)

		if not shown then
			warn("Task Error:", data.Name, result, "(not shown:", reason, ")")
		end
	end

	return nil
end

const function run_fallback(): boolean
	for _, data in Fallback do
		if not running() or Context.Cancelled then
			return false
		end

		if
			EnabledTasks[data.Name]
			and not (data.SkipConditions and should_skip(data.SkipConditions))
			and not run_task(data, true)
		then
			return false
		end
	end
	return true
end

const function Farm(task_context: Types.Context?): boolean
	table.clear(Context)

	if task_context then
		for k, v in task_context do
			Context[k] = v
		end
	end

	return run_fallback()
end

const function Start()
	Tasks.Add("farm", function()
		while RunService.Heartbeat:Wait() do
			if State.Humanoid.Health == 0 then
				task.wait(1)
				continue
			end

			if running() then
				table.clear(Context)

				for _, data in Queue do
					if not running() then
						break
					end

					if
						EnabledTasks[data.Name]
						and (data.Name == "menus" or not IsPlayerFrozen())
						and not (data.SkipConditions and should_skip(data.SkipConditions))
					then
						-- stylua: ignore start
						const result = run_task(data, false)
						if result == "farm" then run_fallback() end
						State.Task1 = nil
						SetActivity("idle")
						-- stylua: ignore end

						if not result or result == "farm" or Context.Cancelled then
							break
						end
					end
				end
			else
				task.wait(0.05)
			end
		end
	end)
end

return {
	Farm = Farm,
	Start = Start,
}
