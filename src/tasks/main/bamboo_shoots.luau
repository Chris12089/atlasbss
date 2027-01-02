const State = require("@s/state")
const Items = require("@s/listeners/state").Items

const Field = require("@s/movement/field")
const FIELD = require("@s/features/anomalies/list").Anomalies.BambooMinigame.Field

const Play = require("@s/features/anomalies/play")
const Shoots = require("@s/features/anomalies/shoots")

Play.Add("BambooMinigame", function(context, folder)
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
		return nil
	end

	const result = Play.Farm(context, "BambooMinigame", "Growing Bamboo Shoots", target, range)
	context.Avoid = Shoots.GetObstacles(shoots, assert(State.FieldPosition).Y + 1)
	return result
end)
return nil
