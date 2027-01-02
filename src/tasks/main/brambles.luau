const Play = require("@s/features/anomalies/play")
const Brambles = require("@s/features/anomalies/brambles")

--avoid_anomaly dodges the brambles, their thorns and waves
Play.Add("BrambleAnomaly", function(context)
	--don't miss the rosebud's tokens
	context.SkipConvert = Brambles.IsEnding()
	return Play.Farm(context, "BrambleAnomaly", "Playing Brambles", Brambles.Hazards.GetTarget())
end)
return nil
