const Types = require("@s/types")
const Field = require("@s/movement/field")

const function clearance(pos: Vector3, avoid: Types.AvoidMap): number
	local minimum = math.huge
	for point, radius in avoid do
		const center = if typeof(point) == "Vector3" then point else point.Position
		const dx, dz = pos.X - center.X, pos.Z - center.Z
		minimum = math.min(minimum, math.sqrt(dx * dx + dz * dz) - radius)
	end
	return minimum
end

-- Use one movement frame at a time, re-evaluating the attack on the next tick.
const function escape(pos: Vector3, field: string, avoid: Types.AvoidMap): Vector3?
	local best = clearance(pos, avoid)
	if best > 0 then return nil end
	local direction: Vector3? = nil
	for index = 0, 15 do
		const angle = index * math.pi / 8
		const step = Vector3.new(math.cos(angle), 0, math.sin(angle))
		const dest = pos + step * 12
		if Field.Find(dest) ~= field then continue end
		const score = math.min(clearance(dest, avoid), clearance(pos + step * 5, avoid) + 3)
		if score > best then
			best, direction = score, step
		end
	end
	return direction
end

return escape
