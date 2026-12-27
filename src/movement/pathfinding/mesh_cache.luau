const Types = require("@s/types")
const GenerateMesh = require("@s/movement/pathfinding/mesh")

type CachedMesh = {
	FieldPosition: Vector3,
	FieldSize: Vector3,
	Avoid: Types.AvoidMap,
	Positions: { [BasePart]: Vector3? },
	AvoidCount: number,
	Waypoints: Types.Waypoints,
	Connections: Types.Connections,
	PointIds: { number },
}

local cached: CachedMesh?

const function matches(mesh: CachedMesh, field_pos: Vector3, field_size: Vector3, avoid: Types.AvoidMap?): boolean
	if mesh.FieldPosition ~= field_pos or mesh.FieldSize ~= field_size then
		return false
	end

	local count = 0

	if avoid then
		for target, radius in avoid do
			count += 1

			if
				mesh.Avoid[target] ~= radius
				or typeof(target) ~= "Vector3" and mesh.Positions[target] ~= target.Position
			then
				return false
			end
		end
	end

	return count == mesh.AvoidCount
end

return function(field_pos: Vector3, field_size: Vector3, avoid: Types.AvoidMap?): CachedMesh
	const old = cached
	if old and matches(old, field_pos, field_size, avoid) then
		return old
	end

	const positions: { [BasePart]: Vector3? } = {}
	local count = 0

	if avoid then
		for target in avoid do
			count += 1
			if typeof(target) ~= "Vector3" then
				positions[target] = target.Position
			end
		end
	end

	const waypoints, connections = GenerateMesh(field_pos, field_size, avoid)
	const point_ids = {}

	for id in waypoints do
		table.insert(point_ids, id)
	end
	table.sort(point_ids)

	const mesh: CachedMesh = {
		FieldPosition = field_pos,
		FieldSize = field_size,
		Avoid = if avoid then table.clone(avoid) else {},
		Positions = positions,
		AvoidCount = count,
		Waypoints = waypoints,
		Connections = connections,
		PointIds = point_ids,
	}

	cached = mesh
	return mesh
end
