const Play = require("@s/features/anomalies/play")
const Brambles = require("@s/features/anomalies/brambles")

Play.Add("BrambleAnomaly", function(context)
	context.SkipConvert = Brambles.IsEnding()
	return Play.Farm(context, "BrambleAnomaly", "Playing Brambles", Brambles.Hazards.GetTarget())
end)
return nil
