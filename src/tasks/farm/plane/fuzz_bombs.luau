const Manager = require("@s/core/manager")
const StateConfig = require("@s/core/config").State
const State = require("@s/state")

const GetField = require("@s/listeners/get_item_field")
const CheckRange = require("@s/tasks/farm/utils/check_range")
const Hit = require("@s/tasks/farm/utils/hit")

const Bucket = require("@s/listeners/state").Items.Fuzzbomb
const FarmParticle = require("@s/movement").FarmParticle

Manager.Add("fuzz_bombs", function(context)
	if not StateConfig.fuzz_bombs or not next(Bucket) then
		Manager.EnabledTasks.fuzz_bombs = nil
		return true
	end

	const root = State.Root
	const start_pos = root.Position

	-- stylua: ignore start
	const field = State.FieldName
	if not field then return false end
	-- stylua: ignore end

	local id
	local nearest, nearestd

	for i, data in Bucket do
		const pos = data.Plane.Position

		if GetField(pos, data, Bucket, i) ~= field then
			continue
		end

		const dx = pos.X - start_pos.X
		const dz = pos.Z - start_pos.Z
		const distance = dx * dx + dz * dz

		if
			nearestd and distance >= nearestd
			or not CheckRange(pos, context.Origin, context.Range)
			or context.Avoid and Hit(context.Avoid, start_pos, pos)
		then
			continue
		end

		id = i
		nearest = data.Plane
		nearestd = distance
	end

	return if nearest and id then FarmParticle(nearest, 2, Bucket, id, true, nil, true) else true
end, { "NoFarm" })
return nil
