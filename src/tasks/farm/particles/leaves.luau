const Manager = require("@s/core/manager")
const Items = require("@s/listeners/state").Items
const FarmEffect = require("@s/tasks/farm/utils/farm_effect")

Manager.Add("leaves", function(context)
	return FarmEffect(context, "leaves", Items.Leaves, math.huge)
end, { "NoFarm" })

return nil
