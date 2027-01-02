const Manager = require("@s/core/manager")
const Items = require("@s/listeners/state").Items

const Play = require("@s/features/anomalies/play")
const CanPlay = require("@s/features/anomalies/can_play")
const GetTarget = require("@s/features/anomalies/beams").GetTarget

const FIELD = "Sunflower Field"

--avoid_anomaly dodges the red lights
Manager.Add("sunflower_beams", function(context)
	if not Items.Anomaly.SunflowerBeamsAnomaly then
		return Play.Finish("sunflower_beams", FIELD)
	elseif not CanPlay(FIELD) then
		return true
	end

	return Play.Farm(context, "sunflower_beams", FIELD, "Playing Sunflower Beams", GetTarget())
end)

Play.BindSwitch("sunflower_beams", "SunflowerBeamsAnomaly")
return nil
