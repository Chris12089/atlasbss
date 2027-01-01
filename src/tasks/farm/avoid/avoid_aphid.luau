const Types = require("@s/types")
const Manager = require("@s/core/manager")
const State = require("@s/state")

const AvoidContext = require("@s/tasks/farm/avoid/context")
const Aphids = require("@s/listeners/state").Items.Aphid

local current_aphid: Instance?
local current_data: Types.AphidData?

Manager.Add("avoid_aphid", function(context)
	if
		current_aphid
		and current_data
		and (not current_aphid.Parent or current_data.Dead or current_data.Field ~= State.FieldName)
	then
		current_aphid = nil
		current_data = nil
	end

	if not current_aphid then
		for aphid, data in Aphids do
			if data.Field == State.FieldName and not data.Dead then
				current_aphid = aphid
				current_data = data
				break
			end
		end
	end

	const aphid = current_aphid
	const data = current_data

	if not aphid or not data then
		return true
	end

	const avoid = AvoidContext(context)
	avoid[data.Root] = 20

	context.Origin = data.Root.Position
	context.Range = 60

	return true
end, { "NoField" })
return nil
