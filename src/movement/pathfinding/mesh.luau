const Types = require("@s/types")

const SPACING = 3
const BOUNDARY_DIST_SQUARED = (SPACING * 2) ^ 2
const FLOOR_OFFSET = 1

export type AvoidZone = {
	X: number,
	Y: number,
	Z: number,
	RadiusSquared: number,
}

const function get_axis_bounds(center: number, size: number): (number, number)
	const span = if size > SPACING then size - SPACING else size
	const steps = math.floor(span / SPACING)
	const start = center - (steps * SPACING) * 0.5
	return start, steps + 1
end

const function hit(zones: { AvoidZone }, point: Vector3): boolean
	const px, py, pz = point.X, point.Y, point.Z

	for _, zone in zones do
		const dx = zone.X - px
		const dy = zone.Y - py
		const dz = zone.Z - pz

		if dx * dx + dy * dy + dz * dz < zone.RadiusSquared then
			return true
		end
	end

	return false
end

const function segment_hit(zones: { AvoidZone }, from: Vector3, to: Vector3): boolean
	const dx, dy, dz = to.X - from.X, to.Y - from.Y, to.Z - from.Z
	const length_squared = dx * dx + dy * dy + dz * dz
	if length_squared == 0 then
		return hit(zones, from)
	end

	for _, zone in zones do
		const ox, oy, oz = zone.X - from.X, zone.Y - from.Y, zone.Z - from.Z
		const projection = ox * dx + oy * dy + oz * dz
		const scale = math.clamp(projection / length_squared, 0, 1)
		const rx, ry, rz = ox - dx * scale, oy - dy * scale, oz - dz * scale
		if rx * rx + ry * ry + rz * rz < zone.RadiusSquared then
			return true
		end
	end

	return false
end

const function connect_waypoints(
	waypoints: Types.Waypoints,
	connections: Types.Connections,
	zones: { AvoidZone },
	serial1: number,
	serial2: number
)
	if #zones > 0 and segment_hit(zones, waypoints[serial1], waypoints[serial2]) then
		return
	end

	connections[serial1][serial2] = ""
	connections[serial2][serial1] = ""
end

return function(field_pos: Vector3, field_size: Vector3, avoid: Types.AvoidMap?)
	const start_x, cols = get_axis_bounds(field_pos.X, field_size.X)
	const start_z, rows = get_axis_bounds(field_pos.Z, field_size.Z)
	const floor_y = math.floor(field_pos.Y - field_size.Y * 0.5 + FLOOR_OFFSET)

	const waypoints: Types.Waypoints = {}
	const connections: Types.Connections = {}

	const grid: { { number? } } = {}
	const avoid_zones: { AvoidZone } = {}

	if avoid then
		for target, radius in avoid do
			const pos = if typeof(target) == "Vector3" then target else target.Position

			table.insert(avoid_zones, {
				X = pos.X,
				Y = pos.Y,
				Z = pos.Z,
				RadiusSquared = radius * radius,
			})
		end
	end

	const has_avoid_zones = #avoid_zones > 0
	local next_serial = 1

	for x = 1, cols do
		const pos_x = math.floor(start_x + SPACING * (x - 1))
		const col: { number? } = {}

		for z = 1, rows do
			const pos_z = math.floor(start_z + SPACING * (z - 1))
			const pos = Vector3.new(pos_x, floor_y, pos_z)

			if not has_avoid_zones or not hit(avoid_zones, pos) then
				const serial = next_serial
				next_serial += 1

				waypoints[serial] = pos
				connections[serial] = {}
				col[z] = serial
			end
		end

		grid[x] = col
	end

	for x = 1, cols do
		const prev_col = grid[x - 1]
		const col = grid[x]
		const next_col = grid[x + 1]

		for z = 1, rows do
			-- stylua: ignore start
			const serial = col[z]
			if not serial then continue end
			-- stylua: ignore end

			const bottom = col[z + 1]
			if bottom then
				connect_waypoints(waypoints, connections, avoid_zones, serial, bottom)
			end

			if next_col then
				const right = next_col[z]
				if right then
					connect_waypoints(waypoints, connections, avoid_zones, serial, right)
				end

				const right_bottom = next_col[z + 1]
				if right_bottom then
					connect_waypoints(waypoints, connections, avoid_zones, serial, right_bottom)
				end
			end

			if prev_col then
				const left_bottom = prev_col[z + 1]
				if left_bottom then
					connect_waypoints(waypoints, connections, avoid_zones, serial, left_bottom)
				end
			end
		end
	end

	const boundary_nodes: { number } = {}
	local boundary_count = 0

	for x = 1, cols do
		const col = grid[x]
		const is_x_edge = x == 1 or x == cols

		for z = 1, rows do
			-- stylua: ignore start
			const serial = col[z]
			if not serial then continue end
			-- stylua: ignore end

			if not next(connections[serial]) then
				waypoints[serial] = nil
				connections[serial] = nil
			elseif is_x_edge or z == 1 or z == rows then
				boundary_count += 1
				boundary_nodes[boundary_count] = serial
			end
		end
	end

	for i = 1, boundary_count - 1 do
		const serial_a = boundary_nodes[i]
		const adj_a = connections[serial_a]
		const pos_a = waypoints[serial_a]
		const ax, ay, az = pos_a.X, pos_a.Y, pos_a.Z

		for j = i + 1, boundary_count do
			const serial_b = boundary_nodes[j]

			if not adj_a[serial_b] then
				const pos_b = waypoints[serial_b]
				const dx = pos_b.X - ax
				const dy = pos_b.Y - ay
				const dz = pos_b.Z - az

				if dx * dx + dy * dy + dz * dz < BOUNDARY_DIST_SQUARED then
					connect_waypoints(waypoints, connections, avoid_zones, serial_a, serial_b)
				end
			end
		end
	end

	return waypoints, connections
end
