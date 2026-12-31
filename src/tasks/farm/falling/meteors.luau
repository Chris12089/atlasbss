const Manager = require("@s/core/manager")
const State = require("@s/state")

const Bucket = require("@s/listeners/state").Items.Meteor
const Route = require("@s/tasks/farm/falling/route")

Manager.Add("meteors", function(context, background: boolean?)
	if not next(Bucket) then
		Manager.EnabledTasks.meteors = nil
		return true
	end

	-- stylua: ignore start
	const field = State.FieldName
	if not field then return false end
	-- stylua: ignore end

	return Route(context, Bucket, field, 3, 64, true, background)
end, true, { "NoFarm", "NoWait" })

return nil
