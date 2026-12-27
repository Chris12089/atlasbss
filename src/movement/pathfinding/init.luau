const Types = require("@s/types")
const State = require("@s/state")
const StateConfig = require("@s/core/config").State

const Search = require("@s/movement/pathfinding/search")
const Blocked = require("@s/movement/pathfinding/route_rules")
const RunCustomPath = require("@s/movement/pathfinding/paths")
const Glider = require("@s/movement/pathfinding/glider")

const FindNodesModule = require("@s/movement/pathfinding/find_nodes")
const FindNodes = FindNodesModule.Find
const HasObstacle = FindNodesModule.HasObstacle

const Walk = require("@s/movement/walk")
const DistanceSq = Walk.HorizontalDistanceSquared
const Stopped = Walk.Stopped
const InAir = Walk.InAir
const Jump = Walk.Jump
const WalkTo = Walk.WalkTo

const Services = require("@s/services")
const WaitWhile = Services.WaitWhile
const Player = Services.LocalPlayer

export type Waypoint = {
	read Position: Vector3,
	read Label: string,
	read Id: number?,
}

export type Path = { Waypoint }
export type Connections = { [number]: { [number]: string? } }
export type Waypoints = { Vector3 }

const Waypoints: Waypoints = require("@s/movement/pathfinding/mesh_data/waypoints")
const Connections = require("@s/movement/pathfinding/mesh_data/connections") :: Connections
const EdgeRules = require("@s/movement/pathfinding/mesh_data/edge_rules") :: Types.EdgeRules
const NodeRules = require("@s/movement/pathfinding/mesh_data/node_rules") :: Types.NodeRules
const CannonLinks = require("@s/movement/pathfinding/mesh_data/cannonlinks") :: Connections
const JumpLinks = require("@s/movement/pathfinding/mesh_data/jumplinks") :: Connections

const link_cache: { [number]: Connections? } = { [0] = Connections }

const function apply_links(connections: Connections, links: Connections)
	for from, edges in links do
		const base = Connections[from]
		local neighbors = connections[from]
		if neighbors == base then
			neighbors = if base then table.clone(base) else {}
			connections[from] = neighbors
		end

		for to, label in edges do
			neighbors[to] = label
		end
	end
end

const function get_connections(cannon: boolean, jump: boolean): Connections
	const key = (if cannon then 1 else 0) + (if jump then 2 else 0)
	const cached = link_cache[key]
	if cached then
		return cached
	end

	const connections = table.clone(Connections)
	if jump then
		apply_links(connections, JumpLinks)
	end
	if cannon then
		apply_links(connections, CannonLinks)
	end

	link_cache[key] = connections
	return connections
end

const function glider_available(): boolean
	if Glider.IsActive(State.Character) then
		return true
	end

	const ok, remotes = pcall(require, "@s/remotes")
	if not ok or type(remotes) ~= "table" or type(remotes.Cache) ~= "function" then
		return false
	end

	const cached, data = pcall(remotes.Cache)
	return cached and Glider.Available(State.Character, data)
end

const function add_glider_links(
	connections: Connections,
	waypoints: Waypoints,
	from: number,
	to: number,
	blocked: Types.Blocked?
): Connections
	const target = waypoints[to]
	local result = connections
	const seen: { [number]: boolean? } = {}

	const function add(source: number)
		if seen[source] or source == to then
			return
		end
		seen[source] = true

		const neighbors = connections[source]
		const position = waypoints[source]
		if not neighbors or not position or neighbors[to] ~= nil then
			return
		end
		const blocked_edges = if blocked then blocked.Edges else nil
		const blocked_row = if blocked_edges then blocked_edges[source] else nil
		if (blocked and blocked.Nodes and blocked.Nodes[source]) or (blocked_row and blocked_row[to]) then
			return
		end
		if not Glider.CanGlide(position, target) or not Glider.Clear(position, target, HasObstacle) then
			return
		end

		if result == connections then
			result = table.clone(connections)
		end
		const row = table.clone(neighbors)
		row[to] = "Glider"
		result[source] = row
	end

	add(from)
	for _, source in Glider.LaunchNodes do
		add(source)
	end

	return result
end

const function GetPath(
	start: Vector3,
	destination: Vector3,
	cannon: boolean?,
	jump_shortcuts: boolean?,
	custom_waypoints: Waypoints?,
	custom_connections: Connections?,
	glider: boolean?
): Path?
	const waypoints = custom_waypoints or Waypoints
	local connections = custom_connections or get_connections(cannon == true, jump_shortcuts == true)
	const blocked = if not custom_connections then Blocked(EdgeRules, NodeRules) else nil

	-- stylua: ignore start
	const from, to = FindNodes(start, destination, waypoints, blocked and blocked.Nodes)
	if not from or not to then return nil end
	-- stylua: ignore end

	if glider == true and not custom_connections and from ~= to and glider_available() then
		connections = add_glider_links(connections, waypoints, from, to, blocked)
	end

	const cannon_links = if cannon and not custom_connections then CannonLinks else nil
	const start_blocked = if not custom_connections
		then function(first_pos: Vector3): boolean
			return HasObstacle(start, first_pos)
		end
		else nil

	return Search(waypoints, connections, from, to, start, destination, cannon_links, blocked, start_blocked)
end

const function stop_glider(): boolean
	if not Glider.IsActive(State.Character) then
		return true
	end
	return require("@s/movement/pathfinding/paths/glider").Stop()
end

const function has_glider(path: Path, limit: number?): boolean
	for i = 1, math.min(limit or #path, #path) do
		const label = path[i].Label
		if label == "Glider" or label == "Glide" then
			return true
		end
	end
	return false
end

const function Pathfind(waypoint: Vector3, name: string?, waypoints: Path?, allow_glider: boolean?): boolean
	const character = State.Character
	const humanoid = State.Humanoid
	const root = State.Root

	const glider = allow_glider ~= false and StateConfig.glider == true
	const active = Glider.IsActive(character)
	if not active or not glider then
		if active and not stop_glider() then
			return false
		end
		Walk.WaitUntilLanded(character, humanoid)
	end
	if Stopped(humanoid) then
		return false
	end

	local path = waypoints or GetPath(root.Position, waypoint, StateConfig.cannon, StateConfig.jump_shortcuts)
	if not path then
		const notify = State.Notify
		if notify then
			notify("No path found", name or "<no name>", { Type = "error" })
		else
			warn(`No path found: {name or "<no name>"}`)
		end

		const spawn = Player.SpawnPos
		if spawn and DistanceSq(root.Position, spawn.Value.Position) > 81 then
			humanoid.Health = 0
			Player.CharacterAdded:Wait()
		end

		task.wait(1)
		return false
	end

	if glider and not has_glider(path) and glider_available() then
		const route = require("@s/movement/pathfinding/glide").GetRoute(root.Position, path)
		if has_glider(route) then
			path = route
		elseif not waypoints then
			const fallback =
				GetPath(root.Position, waypoint, StateConfig.cannon, StateConfig.jump_shortcuts, nil, nil, true)
			if fallback and has_glider(fallback) then
				path = fallback
			end
		end
	end

	if active and glider and not has_glider(path, 2) then
		if not stop_glider() then
			return false
		end
		Walk.WaitUntilLanded(character, humanoid)
	end

	const draw_route = if _G.dev and StateConfig.dev_draw_paths
		then require("@s/movement/pathfinding/draw_route")
		else nil

	const overlay = if draw_route then draw_route.Draw(root.Position, path) else nil
	local success = true
	local failed_glider = false

	for i, point in path do
		if Stopped(humanoid) then
			success = false
			break
		end

		const label = point.Label
		const should_jump = label == "Jump" or label == "Jump1"

		if label ~= "" and not should_jump then
			if RunCustomPath(label, point.Position) == false then
				success = false
				failed_glider = label == "Glider" or label == "Glide"
				break
			end
		else
			const target = point.Position
			const start_y = root.Position.Y

			if should_jump then
				if label == "Jump1" and humanoid.WalkSpeed > 55 then
					task.wait(0.1)
				end

				local distance: number

				WaitWhile(function()
					distance = DistanceSq(root.Position, target)
					return distance > 16 and not Stopped(humanoid) and InAir(character, humanoid)
				end, 4)

				if Stopped(humanoid) then
					success = false
					break
				end

				if distance > 16 or math.abs(start_y - target.Y) > 2 then
					Jump()
				end
			end

			const next_point = path[i + 1]
			if not WalkTo(humanoid, root, target, 4, false, next_point and next_point.Position, start_y) then
				success = false
				break
			end
		end
	end

	humanoid:Move(Vector3.zero, false)

	if draw_route then
		draw_route.Clear(overlay)
	end
	if failed_glider and glider and not Stopped(humanoid) then
		return Pathfind(waypoint, name, nil, false)
	end
	return success
end

return {
	GetPath = GetPath,
	Pathfind = Pathfind,
}
