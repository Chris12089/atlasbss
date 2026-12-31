const Types = require("@s/types")
const Manager = require("@s/core/manager")
const State = require("@s/state")

const Bucket = require("@s/listeners/state").Items.Shower
const Route = require("@s/tasks/farm/falling/route")

const function get_target(pos: Vector3, data: Types.ShowerData): (Vector3?, number, number)
	return pos, math.min(data.Start + 1.75, data.End), 1
end

Manager.Add("showers", function(context, background: boolean?)
	if not next(Bucket) then
		Manager.EnabledTasks.showers = nil
		return true
	end

	-- stylua: ignore start
	const field = State.FieldName
	if not field then return false end
	-- stylua: ignore end

	return Route(context, Bucket, field, get_target, 25, true, background)
end, { "NoFarm", "NoWait" })
return nil
