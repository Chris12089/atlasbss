const Types = require("@s/types")
const State = require("@s/state")
const StateConfig = require("@s/core/config").State

const SearchModule = require("@s/movement/pathfinding/search")
const Search = SearchModule.Search
const Detours = require("@s/movement/pathfinding/detours")
const Blocked = require("@s/movement/pathfinding/route_rules")
const RunCustomPath = require("@s/movement/pathfinding/paths")
const GetGliderRoute = require("@s/movement/pathfinding/glide").GetRoute

const FindNodesModule = require("@s/movement/pathfinding/find_nodes")
const FindNodes = FindNodesModule.Find
const HasObstacle = FindNodesModule.HasObstacle

const Walk = require("@s/movement/walk")
const DistanceSq = Walk.HorizontalDistanceSquared
const Stopped = Walk.Stopped
const InAir = Walk.InAir
const Jump = Walk.Jump
const MoveTowardFor = Walk.MoveTowardFor
const WalkRoute = Walk.WalkRoute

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

local cannon_enabled = false
local jump_enabled = false

const function apply_links(links: Connections, enabled: boolean)
	for from, edges in links do
		const neighbors = Connections[from]

		for to, label in edges do
			neighbors[to] = if enabled then label else nil
		end
	end
end

const function use_links(use_cannon: boolean, use_jump: boolean)
	if cannon_enabled ~= use_cannon then
		cannon_enabled = use_cannon
		apply_links(CannonLinks, use_cannon)
	end

	if jump_enabled ~= use_jump then
		jump_enabled = use_jump
		apply_links(JumpLinks, use_jump)
	end
end

const function GetPath(
	start: Vector3,
	destination: Vector3,
	cannon: boolean?,
	jump_shortcuts: boolean?,
	custom_waypoints: Waypoints?,
	custom_connections: Connections?
): Path?
	if not custom_connections then
		use_links(cannon == true, jump_shortcuts == true)
	end

	const waypoints = custom_waypoints or Waypoints
	const connections = custom_connections or Connections
	const blocked = if not custom_connections then Blocked(EdgeRules, NodeRules) else nil

	-- stylua: ignore start
	const from, to = FindNodes(start, destination, waypoints, blocked and blocked.Nodes)
	if not from or not to then return nil end
	-- stylua: ignore end

	const cannon_links = if cannon and not custom_connections then CannonLinks else nil
	const start_blocked = if not custom_connections
		then function(first_pos: Vector3): boolean
			return HasObstacle(start, first_pos)
		end
		else nil

	const detours = if not custom_connections then Detours.Get() else nil
	return Search(waypoints, connections, from, to, destination, cannon_links, blocked, start_blocked, detours)
end

--- Length of the route to every destination in studs, `math.huge` if there is none.
--- Cannons and portals count as the distance that could be walked in the same time
const function GetCosts(start: Vector3, destinations: { Vector3 }): { number }
	const cannon = StateConfig.cannon == true
	use_links(cannon, StateConfig.jump_shortcuts == true)

	const blocked = Blocked(EdgeRules, NodeRules)
	const goals: { [number]: boolean? } = {}
	const serials: { number? } = {}
	local from: number?

	for i, destination in destinations do
		const start_serial, serial = FindNodes(start, destination, Waypoints, blocked and blocked.Nodes)
		from = from or start_serial
		serials[i] = serial

		if serial then
			goals[serial] = true
		end
	end

	const found = if from
		then SearchModule.GetCosts(
			Waypoints,
			Connections,
			from,
			goals,
			if cannon then CannonLinks else nil,
			blocked,
			Detours.Get()
		)
		else {}

	const costs = table.create(#destinations, math.huge)
	for i, destination in destinations do
		const serial = serials[i]
		const cost = if serial then found[serial] else nil

		if (destination - start).Magnitude <= 9 then
			costs[i] = 0
		elseif cost and serial then
			costs[i] = cost + (destination - Waypoints[serial]).Magnitude
		end
	end

	return costs
end

const function Pathfind(waypoint: Vector3, name: string?, waypoints: Path?): boolean
	const character = State.Character
	const humanoid = State.Humanoid
	const root = State.Root

	-- stylua: ignore start
	Walk.WaitUntilLanded(character, humanoid)
	if Stopped(humanoid) then return false end
	-- stylua: ignore end

	const walk_path = waypoints or GetPath(root.Position, waypoint, StateConfig.cannon, StateConfig.jump_shortcuts)
	if not walk_path then
		const notify = assert(State.Notify)
		notify("No path found", name or "<no name>", { Type = "error" })

		if DistanceSq(root.Position, Player.SpawnPos.Value.Position) > 81 then
			humanoid.Health = 0
			Player.CharacterAdded:Wait()

			--dying cancels the current task but this task failed and not cancelled
			State.Context.Cancelled = nil
		end

		task.wait(1)
		return false
	end

	const draw_route = if _G.dev and StateConfig.dev_draw_paths
		then require("@s/movement/pathfinding/draw_route")
		else nil

	const path = if StateConfig.glider then GetGliderRoute(root.Position, walk_path) else walk_path
	const overlay = if draw_route then draw_route.Draw(root.Position, path) else nil
	local success = true
	local last_id: number?

	--the next route goes around it
	const function report_stuck(id: number?, label: string)
		if id and id ~= last_id and not Stopped(humanoid) then
			Detours.Report(last_id, id, label)
		end
	end

	for i, point in path do
		if Stopped(humanoid) then
			success = false
			break
		end

		const label = point.Label
		const should_jump = label == "Jump" or label == "Jump1"

		if label ~= "" and not should_jump then
			if RunCustomPath(label, point.Position) == false then
				report_stuck(point.Id, label)
				success = false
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
			const next_pos = next_point and next_point.Position

			if not WalkRoute(humanoid, root, target, next_pos, start_y) then
				--most things in the way are low enough to jump over
				if not Stopped(humanoid) then
					Jump()
					MoveTowardFor(humanoid, root, target, 0.3)
				end

				if Stopped(humanoid) or not WalkRoute(humanoid, root, target, next_pos, start_y) then
					report_stuck(point.Id, "")
					success = false
					break
				end
			end
		end

		last_id = point.Id or last_id
	end

	humanoid:Move(Vector3.zero, false)

	if draw_route then
		draw_route.Clear(overlay)
	end
	return success
end

return {
	GetPath = GetPath,
	GetCosts = GetCosts,
	Pathfind = Pathfind,
}
