const Manager = require("@s/core/manager")
const State = require("@s/state")

const Bucket = require("@s/listeners/state").Items.Shower
const Route = require("@s/tasks/farm/falling/route")

Manager.Add("showers", function(context, background: boolean?)
	if not next(Bucket) then
		Manager.EnabledTasks.showers = nil
		return true
	end

	-- stylua: ignore start
	const field = State.FieldName
	if not field then return false end
	-- stylua: ignore end

	return Route(context, Bucket, field, 1.75, 25, true, background)
end, true, { "NoFarm", "NoWait" })
return nil
