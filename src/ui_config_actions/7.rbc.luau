const Config = require("@s/core/config")
const RBCMobsToggle = require("@s/listeners/hooks/rbc_mobs")

--the avoid task reads the cogs this hook tracks, hide bees turns it on as well
Config.OnChange("rbc_avoid_mobs", function(value)
	RBCMobsToggle(value or Config.State.hide_bees)
end)

return nil
