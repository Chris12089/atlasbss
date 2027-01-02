const Manager = require("@s/core/manager")
const State = require("@s/state")
const Items = require("@s/listeners/state").Items

const Field = require("@s/movement/field")
const Play = require("@s/features/anomalies/play")
const CanPlay = require("@s/features/anomalies/can_play")
const Shoots = require("@s/features/anomalies/shoots")

const FIELD = "Bamboo Field"

Manager.Add("bamboo_shoots", function(context)
	const folder = Items.Anomaly.BambooMinigame
	if not folder then
		return Play.Finish("bamboo_shoots", FIELD)
	elseif not CanPlay(FIELD) then
		return true
	end

	const shoots = Shoots.Read(folder)

	if Field.Find(State.Root.Position) == FIELD and Shoots.CanClimb(folder, shoots) then
		const console = assert(State.Console)
		console.Status(nil, "Climbing Bamboo Shoots")
		Field.Set(FIELD, true)

		if Shoots.Climb(folder) then
			console.Log("Claimed the bamboo shoot token")
		end
		return false
	end

	const target, range = Shoots.GetTarget(shoots)
	if not target and Items.Bamboo.Status == "Claimed" then
		return Play.Finish("bamboo_shoots", FIELD)
	end

	const result = Play.Farm(context, "bamboo_shoots", FIELD, "Growing Bamboo Shoots", target, range)
	context.Avoid = Shoots.GetObstacles(shoots, assert(State.FieldPosition).Y + 1)
	return result
end)

Play.BindSwitch("bamboo_shoots", "BambooMinigame")
return nil
