const Types = require("@s/types")
const Manager = require("@s/core/manager")
const State = require("@s/state")

const StateConfig = require("@s/core/config").State
const Bucket = require("@s/listeners/state").Items.Coconut

const Route = require("@s/tasks/farm/falling/route")
const GetBagPercentage = require("@s/features/instant_convert").GetBagPercentage

const function get_target(pos: Vector3, data: Types.CoconutData): (Vector3?, number, number)
	return pos, math.min(data.Start + 2.5, data.End), 1
end

Manager.Add("coconuts", function(context)
	if not next(Bucket) then
		Manager.EnabledTasks.coconuts = nil
		return true
	end

	-- stylua: ignore start
	const field = State.FieldName
	if not field then return false end
	-- stylua: ignore end

	const convert = StateConfig.convert_coconut_stand and GetBagPercentage() >= StateConfig.convert_coconut_stand_at

	if not convert and not StateConfig.coconuts then
		return true
	end

	return Route(
		context,
		Bucket,
		field,
		get_target,
		64,
		context.XFlame == true,
		nil,
		if convert then Manager.Priorities.precise_avoid else nil
	)
end, { "NoFarm", "NoWait" })
return nil
