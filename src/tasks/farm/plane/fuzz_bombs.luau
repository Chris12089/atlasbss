const Types = require("@s/types")
const Manager = require("@s/core/manager")
const State = require("@s/state")

const Bucket = require("@s/listeners/state").Items.Fuzzbomb
const FindNearest = require("@s/tasks/farm/utils/find_nearest")
const FarmParticle = require("@s/movement").FarmParticle

const function get_pos(_: Instance, data: Types.FuzzbombData): Vector3
	return data.Plane.Position
end

Manager.Add("fuzz_bombs", function(context)
	if not next(Bucket) then
		Manager.EnabledTasks.fuzz_bombs = nil
		return true
	end

	-- stylua: ignore start
	const field = State.FieldName
	if not field then return false end
	-- stylua: ignore end

	const id, bomb = FindNearest(context, Bucket, field, get_pos)
	return if id and bomb then FarmParticle(bomb.Plane, 2, Bucket, id, true, nil, true) else true
end, { "NoFarm" })
return nil
