const Types = require("@s/types")
const Manager = require("@s/core/manager")
const Config = require("@s/core/config")

const State = require("@s/state")
const Items = require("@s/listeners/state").Items

const CollectLoot = require("@s/features/loot")
const SetField = require("@s/movement/field").Set

--- How long to wait for tokens to appear, and the most time spent on collecting them
const LOOT_WAIT = 5
const LOOT_TIME = 30
--- The loot is skipped if the anomaly wasn't played for this long
const LOOT_EXPIRE = 60

const played_at: { [Types.TaskName]: number? } = {}

--- Farms the anomaly, only around the target if there is one
const function Farm(
	context: Types.Context,
	task_name: Types.TaskName,
	field: string,
	status: string,
	target: Vector3?,
	range: number?
): string
	const console = assert(State.Console)
	console.Status(nil, status)

	played_at[task_name] = os.clock()
	SetField(field, true)
	context.SkipAvoidMobs = true

	if target then
		context.Origin = Vector3.new(target.X, assert(State.FieldPosition).Y + 1, target.Z)
		context.Range = range

		context.IgnorePrio = true
		context.IgnoreTokenLink = true
	end

	return "farm"
end

--- Collects what the anomaly dropped and disables its task until the next one
const function Finish(task_name: Types.TaskName, field: string): boolean
	const last = played_at[task_name]
	played_at[task_name] = nil
	Manager.EnabledTasks[task_name] = nil

	if not last or os.clock() - last > LOOT_EXPIRE then
		return true
	end

	const console = assert(State.Console)
	console.Status(nil, `Collecting loot in {field}`)
	CollectLoot(field, LOOT_WAIT, LOOT_TIME)
	return false
end

const function BindSwitch(task_name: Types.TaskName, anomaly: Types.AnomalyName)
	const function refresh()
		const enabled = Config.Values[task_name] == true and Items.Anomaly[anomaly] ~= nil
		Manager.Cancel(task_name, enabled, State.Task1, "Cancelled", true)
	end

	refresh()
	Config.OnChange(task_name, refresh)
end

return {
	Farm = Farm,
	Finish = Finish,
	BindSwitch = BindSwitch,
}
