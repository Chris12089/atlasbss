const Types = require("@s/types")
const State = require("@s/state")
const ShortcutCost = require("@s/movement/pathfinding/shortcut_cost")

type SearchNode = {
	Serial: number,
	Cost: number,
	Heuristic: number,
	Priority: number,
	Index: number,
	Parent: number?,
	Label: string,
}

type SearchNodes = { [number]: SearchNode? }

-- Inlined heap comparisons: avoids tens of thousands of comes_before function
-- calls per search while keeping the exact same Priority then Serial ordering.
const function move_up(open_set: { SearchNode }, node: SearchNode)
	local index = node.Index
	const priority = node.Priority
	const serial = node.Serial

	while index > 1 do
		const parent_index = index // 2
		const parent = open_set[parent_index]

		if not (priority < parent.Priority or (priority == parent.Priority and serial < parent.Serial)) then
			break
		end

		open_set[index] = parent
		parent.Index = index
		index = parent_index
	end

	open_set[index] = node
	node.Index = index
end

const function take_next(open_set: { SearchNode }): SearchNode
	const first = open_set[1]
	const size = #open_set - 1
	const last = open_set[size + 1]
	open_set[size + 1] = nil

	if size > 0 and last then
		local index = 1
		const priority = last.Priority
		const serial = last.Serial

		while index * 2 <= size do
			local child = index * 2
			if child < size then
				const left = open_set[child]
				const right = open_set[child + 1]
				if
					right.Priority < left.Priority or (right.Priority == left.Priority and right.Serial < left.Serial)
				then
					child += 1
				end
			end

			const node = open_set[child]
			if not (node.Priority < priority or (node.Priority == priority and node.Serial < serial)) then
				break
			end

			open_set[index] = node
			node.Index = index
			index = child
		end

		open_set[index] = last
		last.Index = index
	end

	return first
end

const function build_path(
	nodes: SearchNodes,
	waypoints: Types.Waypoints,
	start_serial: number,
	goal: number,
	destination: Vector3,
	start_blocked: ((Vector3) -> boolean)?
): Types.Path
	const path: Types.Path = {}
	local serial = goal
	local node = nodes[serial]

	while node do
		-- stylua: ignore start
		const parent = node.Parent
		if not parent then break end
		-- stylua: ignore end

		const point = {
			Position = waypoints[serial],
			Label = node.Label,
		}
		if _G.dev then
			point.Id = serial
		end

		serial = parent
		node = nodes[serial]
		path[#path + 1] = point
	end

	const count = #path
	for i = 1, count // 2 do
		const j = count - i + 1
		path[i], path[j] = path[j], path[i]
	end

	const point = {
		Position = destination,
		Label = "",
	}

	if _G.dev then
		point.Id = goal
	end

	path[count + 1] = point

	const first = path[1]
	if first and (first.Label ~= "" or (start_blocked and start_blocked(first.Position))) then
		const start_point = {
			Position = waypoints[start_serial],
			Label = "",
		}

		if _G.dev then
			start_point.Id = start_serial
		end

		table.insert(path, 1, start_point)
	end

	return path
end

return function(
	waypoints: Types.Waypoints,
	connections: Types.Connections,
	start_serial: number,
	goal_serial: number,
	start: Vector3,
	destination: Vector3,
	shortcuts: Types.Connections?,
	blocked: Types.Blocked?,
	start_blocked: ((Vector3) -> boolean)?
): Types.Path?
	const blocked_edges = if blocked then blocked.Edges else nil
	const blocked_nodes = if blocked then blocked.Nodes else nil

	if blocked_nodes and (blocked_nodes[start_serial] or blocked_nodes[goal_serial]) then
		return nil
	end

	const goal = waypoints[goal_serial]
	const walk_speed = if shortcuts and State.Humanoid then math.max(State.Humanoid.WalkSpeed, 16) else 16

	const first: SearchNode = {
		Serial = start_serial,
		Cost = 0,
		Heuristic = 0,
		Priority = 0,
		Index = 1,
		Label = "",
	}

	const open_set = { first }
	const nodes: SearchNodes = { [start_serial] = first }

	while #open_set > 0 do
		const current = take_next(open_set)
		const serial = current.Serial

		if serial == goal_serial then
			return build_path(nodes, waypoints, start_serial, serial, destination, start_blocked)
		end

		current.Index = 0
		const neighbors = connections[serial]
		const blocked_neighbors = if blocked_edges then blocked_edges[serial] else nil

		if not neighbors then
			continue
		end

		const position = waypoints[serial]
		const shortcuts_links = if shortcuts then shortcuts[serial] else nil

		for neighbor, label in neighbors do
			if (blocked_neighbors and blocked_neighbors[neighbor]) or (blocked_nodes and blocked_nodes[neighbor]) then
				continue
			end

			const known = nodes[neighbor]
			const target = waypoints[neighbor]

			if (known and known.Index == 0) or not target then
				continue
			end

			local edge_cost = (target - position).Magnitude
			if shortcuts_links and shortcuts_links[neighbor] == label then
				edge_cost = ShortcutCost(label, edge_cost, walk_speed)
			end

			const cost = current.Cost + edge_cost

			if known then
				if cost >= known.Cost then
					continue
				end

				known.Cost = cost
				known.Priority = cost + known.Heuristic
				known.Parent = serial
				known.Label = label
				move_up(open_set, known)
			else
				const heuristic = if shortcuts then 0 else (target - goal).Magnitude

				const node: SearchNode = {
					Serial = neighbor,
					Cost = cost,
					Heuristic = heuristic,
					Priority = cost + heuristic,
					Index = #open_set + 1,
					Parent = serial,
					Label = label,
				}

				nodes[neighbor] = node
				move_up(open_set, node)
			end
		end
	end

	return nil
end
