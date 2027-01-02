const Types = require("@s/types")
const State = require("@s/state")
const StateConfig = require("@s/core/config").State

const Search = require("@s/movement/pathfinding/search")
const Blocked = require("@s/movement/pathfinding/route_rules")
const RedCannon = require("@s/movement/pathfinding/paths/cannon")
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

-- Keep other cannon, portal and slingshot links available during Red Cannon recovery.
const other_links: Connections = {}
for from, edges in CannonLinks do
	for to, label in edges do
		if label and not RedCannon.Times[label] then
			if not other_links[from] then
				other_links[from] = {}
			end
			other_links[from][to] = label
		end
	end
end

const RED_COOLDOWN = 30
local red_disabled_until = 0
local active_links: Connections? = nil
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
	local cannon_links: Connections? = nil
	if not custom_connections then
		if cannon then
			cannon_links = if os.clock() < red_disabled_until then other_links else CannonLinks
		end
		if active_links ~= cannon_links then
			if active_links then
				apply_links(active_links, false)
			end
			if cannon_links then
				apply_links(cannon_links, true)
			end
			active_links = cannon_links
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

	-- A supplied path may have been computed before another trip put the cannon on cooldown.
	if waypoints and os.clock() < red_disabled_until then
		for _, point in waypoints do
			if RedCannon.Times[point.Label] then
				waypoints = nil
				break
			end
		end
	end

	local walking_fallback = false
	for attempt = 0, 2 do
		-- stylua: ignore start
		if not Walk.WaitUntilLanded(character, humanoid) or Stopped(humanoid) then return false end
		-- stylua: ignore end

		const walk_path = if waypoints and attempt == 0
			then waypoints
			else GetPath(root.Position, waypoint, StateConfig.cannon, StateConfig.jump_shortcuts)

		if not walk_path then
			if attempt == 0 and os.clock() >= red_disabled_until then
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

		const path = if StateConfig.glider and not walking_fallback
			then GetGliderRoute(root.Position, walk_path)
			else walk_path
		const overlay = if draw_route then draw_route.Draw(root.Position, path) else nil
		local success = true
		local red_failed = false

		for i, point in path do
			if Stopped(humanoid) then
				success = false
				break
			end

			const label = point.Label
			const should_jump = label == "Jump" or label == "Jump1"

			if label ~= "" and not should_jump then
				if RunCustomPath(label, point.Position) == false then
					red_failed = RedCannon.Times[label] ~= nil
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
				const is_night_edge = next_point ~= nil and next_point.Label == "Night"
				const next_target = if next_point and not is_night_edge then next_point.Position else nil
				const radius = if is_night_edge then 1.2 else nil

				if next_point and RedCannon.Times[next_point.Label] then
					if not RedCannon.Approach(humanoid, root, target) then
						red_failed = true
						success = false
						break
					end
				elseif not WalkRoute(humanoid, root, target, next_target, start_y, radius) then
					success = false
					break
				end
			end
		end

		humanoid:Move(Vector3.zero, false)

		if draw_route then
			draw_route.Clear(overlay)
		end

		if red_failed then
			if Stopped(humanoid) or State.Character ~= character or State.Root ~= root then
				return false
			end
			red_disabled_until = os.clock() + RED_COOLDOWN
			walking_fallback = true
		end
		if success or Stopped(humanoid) then
			return success
		end
	end

	return false
end

return {
	GetPath = GetPath,
	Pathfind = Pathfind,
}
