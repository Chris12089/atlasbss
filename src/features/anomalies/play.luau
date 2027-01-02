const Types = require("@s/types")
const Manager = require("@s/core/manager")
const Config = require("@s/core/config")

const State = require("@s/state")
const Anomaly = require("@s/listeners/state").Items.Anomaly

const ANOMALIES = require("@s/features/anomalies/list")
const CanPlay = require("@s/features/anomalies/can_play")
const CollectLoot = require("@s/features/loot")
const SetField = require("@s/movement/field").Set

--- How long to wait for tokens to appear, and the most time spent on collecting them
const LOOT_WAIT = 5
const LOOT_TIME = 30
--- The loot is skipped if the anomaly wasn't played for this long
const LOOT_EXPIRE = 60

const played_at: { [Types.AnomalyName]: number? } = {}

--- Farms the field of the anomaly, only around the target if there is one
const function Farm(
	context: Types.Context,
	name: Types.AnomalyName,
	status: string,
	target: Vector3?,
	range: number?
): string
	const console = assert(State.Console)
	console.Status(nil, status)

	played_at[name] = os.clock()
	SetField(ANOMALIES[name].Field, true)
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
const function finish(name: Types.AnomalyName): boolean
	const info = ANOMALIES[name]
	const last = played_at[name]
	played_at[name] = nil
	Manager.EnabledTasks[info.Task] = nil

	if not last or os.clock() - last > LOOT_EXPIRE then
		return true
	end

	const console = assert(State.Console)
	console.Status(nil, `Collecting loot in {info.Field}`)
	CollectLoot(info.Field, LOOT_WAIT, LOOT_TIME)
	return false
end

--- Adds the task of an anomaly, it's only enabled while the anomaly is active.
--- `play` returns what the task should return, or nil when there is nothing left to do
const function Add(name: Types.AnomalyName, play: (Types.Context, Instance) -> (boolean | string)?)
	const info = ANOMALIES[name]
	const task_name = info.Task

	Manager.Add(task_name, function(context)
		const folder = Anomaly[name]
		if not folder then
			return finish(name)
		elseif not CanPlay(info.Field) then
			return true
		end

		const result = play(context, folder)
		return if result == nil then finish(name) else result
	end)

	const function refresh()
		const enabled = Config.Values[task_name] == true and Anomaly[name] ~= nil
		Manager.Cancel(task_name, enabled, State.Task1, "Cancelled", true)
	end

	refresh()
	Config.OnChange(task_name, refresh)
end

return {
	Add = Add,
	Farm = Farm,
}
