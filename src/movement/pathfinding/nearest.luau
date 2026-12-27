const Types = require("@s/types")

type Entry = { Id: number, Position: Vector3 }
type Axis = "X" | "Y" | "Z"

type Node = {
	Entry: Entry,
	Axis: Axis,
	Left: Node?,
	Right: Node?,
}

const function build(entries: { Entry }): Node?
	-- stylua: ignore start
	const count = #entries
	if count == 0 then return nil end
	-- stylua: ignore end

	if count == 1 then
		return { Entry = entries[1], Axis = "X" }
	end

	const first = entries[1].Position
	local min_x, min_y, min_z = first.X, first.Y, first.Z
	local max_x, max_y, max_z = min_x, min_y, min_z

	for i = 2, count do
		const point = entries[i].Position
		min_x = math.min(min_x, point.X)
		min_y = math.min(min_y, point.Y)
		min_z = math.min(min_z, point.Z)

		max_x = math.max(max_x, point.X)
		max_y = math.max(max_y, point.Y)
		max_z = math.max(max_z, point.Z)
	end

	const x, y, z = max_x - min_x, max_y - min_y, max_z - min_z
	const axis: Axis = if x >= y and x >= z then "X" elseif y >= z then "Y" else "Z"

	table.sort(entries, function(a: Entry, b: Entry)
		const a_position = (a.Position :: any)[axis]
		const b_position = (b.Position :: any)[axis]
		return a_position < b_position or (a_position == b_position and a.Id < b.Id)
	end)

	const middle = (count + 1) // 2
	const left: { Entry } = {}
	const right: { Entry } = {}

	table.move(entries, 1, middle - 1, 1, left)
	table.move(entries, middle + 1, count, 1, right)

	return {
		Entry = entries[middle],
		Axis = axis,
		Left = build(left),
		Right = build(right),
	}
end

const function visit(
	node: Node,
	point: Vector3,
	best: number?,
	best_sq: number,
	params: RaycastParams?,
	blocked_nodes: Types.BlockedNodes?
): (number?, number)
	const entry, axis = node.Entry, node.Axis
	local near, far = node.Left, node.Right

	const offset: number = (point :: any)[axis] - (entry :: any).Position[axis]
	const split_sq = offset * offset

	if offset > 0 then
		near, far = far, near
	end

	if near then
		best, best_sq = visit(near, point, best, best_sq, params, blocked_nodes)
	end

	if not (split_sq <= best_sq) then
		return best, best_sq
	end

	const delta = entry.Position - point
	const distance_sq = delta:Dot(delta)
	const nearer = distance_sq < best_sq or (best ~= nil and distance_sq == best_sq and entry.Id < best)
	if
		nearer
		and not (blocked_nodes and blocked_nodes[entry.Id])
		and not (params and workspace:Raycast(point, delta, params))
	then
		best, best_sq = entry.Id, distance_sq
	end

	if far and split_sq <= best_sq then
		return visit(far, point, best, best_sq, params, blocked_nodes)
	end

	return best, best_sq
end

return function(points: { Vector3 })
	const entries: { Entry } = {}
	for id, position in points do
		entries[#entries + 1] = { Id = id, Position = position }
	end

	const root = build(entries)
	return function(point: Vector3, limit: number?, params: RaycastParams?, blocked: Types.BlockedNodes?): number?
		if not root then
			return nil
		end

		const radius = limit or math.huge
		return (visit(root, point, nil, radius * radius, params, blocked))
	end
end
