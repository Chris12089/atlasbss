const Manager = require("@s/core/manager")
const State = require("@s/state")

const Bucket = require("@s/listeners/state").Items.Field
const FarmParticle = require("@s/movement").FarmParticle

const CheckRange = require("@s/tasks/farm/check_range")
const Hit = require("@s/utils/hit")

Manager.Add("tokenlink", function(context)
	const field_name = State.FieldName
	const field = if field_name then Bucket[field_name] else nil
	const bucket = if field then field.TokenLink else nil

	if not bucket then
		return false
	end

	const root = State.Root
	const start_pos = root.Position

	local id, nearest
	local nearestd

	for i, pos in bucket do
		if not context.IgnoreHeight and math.abs(pos.Y - start_pos.Y) > 6 then
			continue
		end

		const dx = pos.X - start_pos.X
		const dz = pos.Z - start_pos.Z
		const distance = dx * dx + dz * dz

		if
			nearestd and distance >= nearestd
			or context.XFlame and not CheckRange(pos, context.Origin, context.Range)
			or context.Avoid and Hit(context.Avoid, start_pos, pos)
		then
			continue
		end

		id = i
		nearest = pos
		nearestd = distance
	end

	return if nearest and id then FarmParticle(nearest, 4, bucket, id, true) else true
end, true, { "IgnorePrio" })

Manager.EnabledTasks.tokenlink = true
return nil
