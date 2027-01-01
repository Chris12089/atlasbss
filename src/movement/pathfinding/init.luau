const Types = require("@s/types")
const State = require("@s/state")
const StateConfig = require("@s/core/config").State

const Search = require("@s/movement/pathfinding/search")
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

const function GetPath(
	start: Vector3,
	destination: Vector3,
	cannon: boolean?,
	jump_shortcuts: boolean?,
	custom_waypoints: Waypoints?,
	custom_connections: Connections?
): Path?
	if not custom_connections then
		const use_cannon = cannon == true
		if cannon_enabled ~= use_cannon then
			cannon_enabled = use_cannon
			apply_links(CannonLinks, use_cannon)
		end

		const use_jump = jump_shortcuts == true
		if jump_enabled ~= use_jump then
			jump_enabled = use_jump
			apply_links(JumpLinks, use_jump)
		end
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

	return Search(waypoints, connections, from, to, start, destination, cannon_links, blocked, start_blocked)
end

const function Pathfind(waypoint: Vector3, name: string?, waypoints: Path?): boolean
	const character = State.Character
	const humanoid = State.Humanoid
	const root = State.Root

	const draw_route = if _G.dev and StateConfig.dev_draw_paths
		then require("@s/movement/pathfinding/draw_route")
		else nil

	const function invalid(): boolean
		return Stopped(humanoid) or State.Character ~= character or State.Humanoid ~= humanoid or State.Root ~= root
	end

	-- Retry from the actual landing position without reusing a failed optional shortcut.
	local skip_glides = false
	for attempt = 0, 2 do
		if invalid() or not Walk.WaitUntilLanded(character, humanoid) or invalid() then
			return false
		end

		const walk_path = if waypoints and attempt == 0
			then waypoints
			else GetPath(root.Position, waypoint, StateConfig.cannon, StateConfig.jump_shortcuts)

		if not walk_path then
			if attempt == 0 then
				const notify = assert(State.Notify)
				notify("No path found", name or "<no name>", { Type = "error" })

				if DistanceSq(root.Position, Player.SpawnPos.Value.Position) > 81 then
					humanoid.Health = 0
					Player.CharacterAdded:Wait()

					--dying cancels the current task but this task failed and shouldn't be cancelled
					State.Context.Cancelled = nil
				end

				task.wait(1)
			end

			return false
		end

		const path = if StateConfig.glider and not skip_glides
			then GetGliderRoute(root.Position, walk_path)
			else walk_path
		const overlay = if draw_route then draw_route.Draw(root.Position, path) else nil
		local success = true

		for i, point in path do
			if invalid() then
				success = false
				break
			end

			const label = point.Label
			const should_jump = label == "Jump" or label == "Jump1"

			if label ~= "" and not should_jump then
				if RunCustomPath(label, point.Position) == false then
					if label == "Glide" then
						skip_glides = true
					end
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
						return distance > 16 and not invalid() and InAir(character, humanoid)
					end, 4)

					if invalid() then
						success = false
						break
					end

					if distance > 16 or math.abs(start_y - target.Y) > 2 then
						Jump()
					end
				end

				const next_point = path[i + 1]
				const is_night_edge = next_point ~= nil and next_point.Label == "Night"
				const next_target = if next_point and not is_night_edge then next_point.Position else nil
				const radius = if is_night_edge then 1.2 else nil

				const can_cross = label == "" and next_point ~= nil and next_point.Label == ""
				const check = if can_cross then HasObstacle else nil

				if not WalkRoute(humanoid, root, target, next_target, start_y, radius, check) then
					success = false
					break
				end
			end
		end

		humanoid:Move(Vector3.zero, false)

		if draw_route then
			draw_route.Clear(overlay)
		end

		if invalid() then
			return false
		end
		if success then
			return true
		end
	end

	return false
end

return {
	GetPath = GetPath,
	Pathfind = Pathfind,
}
