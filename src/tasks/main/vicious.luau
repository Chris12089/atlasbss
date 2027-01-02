const Types = require("@s/types")
const Manager = require("@s/core/manager")

const Config = require("@s/core/config")
const StateConfig = Config.State

const State = require("@s/state")
const Context = State.Context

const Items = require("@s/listeners/state").Items
const RunService = require("@s/services").RunService

const SetField = require("@s/movement/field").Set
const Farm = require("@s/tasks").Farm
const IsViciousAllowed = require("@s/features/vicious").IsAllowed

const function kill_vicious(data: Types.ViciousData): boolean
	const console = assert(State.Console)
	console.Status(nil, `Killing Lvl {data.Lvl}{if data.Gifted then " Gifted" else ""} Vicious Bee in {data.Field}`)
	SetField(data.Field, true)

	const instance = data.Instance
	const field_y = assert(State.FieldPosition).Y

	--convert and mask run before avoid_vicious so they have to be skipped
	const options: Types.Context = {
		Range = 30,
		SkipMask = true,
		SkipMats = true,
		SkipConvert = true,
		SkipSprinklers = true,
		SkipAvoidMobs = true,
		SkipStatus = true,
	}

	while instance.Parent and RunService.Heartbeat:Wait() and not Context.Cancelled do
		const pos = data.Root.Position
		options.Origin = Vector3.new(pos.X, field_y, pos.Z)

		--avoid_vicious dodges the spikes
		Farm(options)
	end

	return false --the next tasks would still have the options
end

Manager.Add("vicious", function()
	const vicious = Items.Vicious

	if not vicious then
		Manager.EnabledTasks.vicious = nil
		return true
	end

	return if IsViciousAllowed(vicious) then kill_vicious(vicious) else true
end)

const function refresh()
	const enabled = StateConfig.vicious and Items.Vicious ~= nil
	Manager.Cancel("vicious", enabled, State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("vicious", refresh)
Config.OnChange("vicious_daily", refresh)
Config.OnChange("vicious_gifted", refresh)
Config.OnChange("vicious_ignore", refresh)
Config.OnChange("vicious_min", refresh)
Config.OnChange("vicious_max", refresh)
return nil
