const Types = require("@s/types")
const Manager = require("@s/core/manager")
const State = require("@s/state")

const Bucket = require("@s/listeners/state").Items.Bubble
const StateConfig = require("@s/core/config").State

const FarmParticle = require("@s/movement").FarmParticle
const GetBuffInfo = require("@s/remotes").GetBuffInfo

const FindNearest = require("@s/tasks/farm/utils/find_nearest")
const RANGE = 8.5

const function get_pos(_: number, data: Types.BubbleData): Vector3
	return data.Position
end

Manager.Add("bubbles", function(context)
	if not next(Bucket) then
		Manager.EnabledTasks.bubbles = nil
		return true
	end

	-- stylua: ignore start
	const field = State.FieldName
	if not field then return false end
	-- stylua: ignore end

	if
		not StateConfig.bubbles
		and not (StateConfig.pop_star and (GetBuffInfo("Pop Star Aura") or GetBuffInfo("Tidal Surge")))
	then
		return true
	end

	const speed = State.Humanoid.WalkSpeed
	const now = os.clock()

	const id, bubble = FindNearest(context, Bucket, field, get_pos, function(data: Types.BubbleData, distance)
		return data.End - now >= (math.sqrt(distance) - RANGE) / speed
	end)

	return if id and bubble then FarmParticle(bubble.Position, RANGE, Bucket, id, true) else true
end, { "NoFarm" })
return nil
