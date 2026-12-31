const Manager = require("@s/core/manager")
const Items = require("@s/listeners/state").Items
const FarmEffect = require("@s/tasks/farm/utils/farm_effect")

const FLOWER_TIMEOUT = 3

Manager.Add("sparkles", function(context)
	return context.NoFarm and not context.LootSparkles
		or FarmEffect(context, "sparkles", Items.Sparkles, FLOWER_TIMEOUT)
end)

return nil
