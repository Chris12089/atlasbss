const Manager = require("@s/core/manager")
const Items = require("@s/listeners/state").Items

const Play = require("@s/features/anomalies/play")
const CanPlay = require("@s/features/anomalies/can_play")
const Brambles = require("@s/features/anomalies/brambles")

const FIELD = "Rose Field"

--avoid_anomaly dodges the brambles, their thorns and waves
Manager.Add("brambles", function(context)
	if not Items.Anomaly.BrambleAnomaly then
		return Play.Finish("brambles", FIELD)
	elseif not CanPlay(FIELD) then
		return true
	end

	--don't miss the rosebud's tokens
	context.SkipConvert = Brambles.IsEnding()
	return Play.Farm(context, "brambles", FIELD, "Playing Brambles", Brambles.Hazards.GetTarget())
end)

Play.BindSwitch("brambles", "BrambleAnomaly")
return nil
