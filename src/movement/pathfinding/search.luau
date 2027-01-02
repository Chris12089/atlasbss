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

const function comes_before(a: SearchNode, b: SearchNode): boolean
	return a.Priority < b.Priority or (a.Priority == b.Priority and a.Serial < b.Serial)
end

const function move_up(open_set: { SearchNode }, node: SearchNode)
	local index = node.Index

	while index > 1 do
		const parent_index = index // 2
		const parent = open_set[parent_index]

		if not comes_before(node, parent) then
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
	const last = table.remove(open_set)
	const size = #open_set

	if size > 0 and last then
		local index = 1

		while index * 2 <= size do
			local child = index * 2
			if child < size and comes_before(open_set[child + 1], open_set[child]) then
				child += 1
			end

			-- stylua: ignore start
			const node = open_set[child]
			if not comes_before(node, last) then break end
			-- stylua: ignore end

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

-- Only the static world graph uses shortcuts. Distances to their entrances
-- are independent of speed, enabled links and blocked edges.
local entrance_distance: { [number]: number } = {}

const function last_link_bound(
	waypoints: Types.Waypoints,
	shortcuts: Types.Connections,
	goal: Vector3,
	speed: number
): number
	local best = math.huge
	for from, links in shortcuts do
		for to, label in links do
			if label then
				const cost = ShortcutCost(label, (waypoints[from] - waypoints[to]).Magnitude, speed)
				best = math.min(best, cost + (waypoints[to] - goal).Magnitude)
			end
		end
	end
	return best
end

const function estimate(
	serial: number,
	waypoints: Types.Waypoints,
	goal: Vector3,
	shortcuts: Types.Connections?,
	last_link: number
): number
	const point = waypoints[serial]
	const direct = (point - goal).Magnitude
	if not shortcuts or direct <= last_link then
		return direct
	end
	-- Any shortcut route must reach a first entrance and pay for a last link.
	-- Ignoring everything in between also covers chains of cannons and portals.
	local nearest = entrance_distance[serial]
	if not nearest then
		nearest = math.huge
		for from in shortcuts do
			nearest = math.min(nearest, (point - waypoints[from]).Magnitude)
		end
		entrance_distance[serial] = nearest
	end
	return math.min(direct, nearest + last_link)
end

return function(
	waypoints: Types.Waypoints,
	connections: Types.Connections,
	start_serial: number,
	goals: { [number]: Vector3 },
	start: Vector3,
	shortcuts: Types.Connections?,
	blocked: Types.Blocked?,
	start_blocked: ((Vector3) -> boolean)?
): (Types.Path?, number, number?)
	const blocked_edges = if blocked then blocked.Edges else nil
	const blocked_nodes = if blocked then blocked.Nodes else nil

	const first_goal = next(goals)
	if not first_goal or (blocked_nodes and blocked_nodes[start_serial]) then
		return nil, math.huge, nil
	end
	const goal = if next(goals, first_goal) then nil else waypoints[first_goal]
	local winner: number?
	local best = math.huge
	const walk_speed = if shortcuts and State.Humanoid then math.max(State.Humanoid.WalkSpeed, 16) else 16

	const last_link = if shortcuts and goal then last_link_bound(waypoints, shortcuts, goal, walk_speed) else 0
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

		if current.Priority >= best then
			break
		end
		const destination = goals[serial]
		if destination then
			const total = current.Cost + (waypoints[serial] - destination).Magnitude
			if total < best then
				winner, best = serial, total
			end
			if goal then
				break
			end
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
				const heuristic = if goal then estimate(neighbor, waypoints, goal, shortcuts, last_link) else 0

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

	if not winner then
		return nil, math.huge, nil
	end
	const path = build_path(nodes, waypoints, start_serial, winner, goals[winner], start_blocked)
	return path, best + (start - waypoints[start_serial]).Magnitude, winner
end
