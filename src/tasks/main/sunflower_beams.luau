const Play = require("@s/features/anomalies/play")
const GetTarget = require("@s/features/anomalies/beams").GetTarget

--avoid_anomaly dodges the red lights
Play.Add("SunflowerBeamsAnomaly", function(context)
	return Play.Farm(context, "SunflowerBeamsAnomaly", "Playing Sunflower Beams", GetTarget())
end)
return nil
