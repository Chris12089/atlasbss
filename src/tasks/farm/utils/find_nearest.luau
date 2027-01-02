const Types = require("@s/types")
const State = require("@s/state")

const GetField = require("@s/listeners/get_item_field")
const CheckRange = require("@s/tasks/farm/utils/check_range")
const Hit = require("@s/tasks/farm/utils/hit")

--- The nearest item of the field that is in range and can be reached without hitting something to avoid
return function<K, V>(
	context: Types.Context,
	bucket: { [K]: V? },
	field: string,
	get_pos: (id: K, data: V) -> Vector3,
	is_allowed: ((data: V, distance: number) -> boolean)?
): (K?, V?)
	const start_pos = State.Root.Position

	local id, nearest
	local nearestd

	for i, data in bucket do
		const pos = get_pos(i, data)

		if GetField(pos, data, bucket, i) ~= field then
			continue
		end

		const dx = pos.X - start_pos.X
		const dz = pos.Z - start_pos.Z
		const distance = dx * dx + dz * dz

		if
			nearestd and distance >= nearestd
			or is_allowed and not is_allowed(data, distance)
			or not CheckRange(pos, context.Origin, context.Range)
			or context.Avoid and Hit(context.Avoid, start_pos, pos)
		then
			continue
		end

		id = i
		nearest = data
		nearestd = distance
	end

	return id, nearest
end
