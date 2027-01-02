const Types = require("@s/types")
const BuildNearestIndex = require("@s/movement/pathfinding/nearest")

const Waypoints: Types.Waypoints = require("@s/movement/pathfinding/mesh_data/waypoints")
local nearest_index: typeof(BuildNearestIndex(Waypoints))?

const filter: { Instance } = {
	workspace.Map,
	workspace.Gates,
	workspace:FindFirstChild("Leaderboards"),
}

for _, decoration in workspace.Decorations:QueryDescendants("Model") do
	table.insert(filter, decoration)
end

const params = RaycastParams.new()
params.IncludeInstances = filter
params.RespectCanCollide = true

const START_LIMIT = 100
const START_LIMIT_SQ = START_LIMIT * START_LIMIT

const function FindGoal(destination: Vector3, blocked_nodes: Types.BlockedNodes?): number?
	const nearest = nearest_index or BuildNearestIndex(Waypoints)
	nearest_index = nearest
	const id = nearest(destination, nil, nil, blocked_nodes)
	if not id then
		return nil
	end
	-- Platforms may contain the destination itself. Check at walking height.
	const point = Waypoints[id]
	const probe = Vector3.new(destination.X, math.clamp(point.Y, destination.Y, destination.Y + 3), destination.Z)
	if not workspace:Raycast(probe, point - probe, params) then
		return id
	end
	return nearest(probe, START_LIMIT, params, blocked_nodes)
end

const function FindNodes(
	start: Vector3,
	destination: Vector3?,
	points: Types.Waypoints,
	blocked_nodes: Types.BlockedNodes?
): (number?, number?)
	if points == Waypoints then
		const nearest = nearest_index or BuildNearestIndex(Waypoints)
		nearest_index = nearest

		const from = nearest(start, START_LIMIT, params, blocked_nodes)
		return from, if from and destination then FindGoal(destination, blocked_nodes) else nil
	end

	local start_serial: number?
	local start_best = START_LIMIT_SQ

	local goal_serial: number?
	local goal_best = math.huge

	for serial, position in points do
		if blocked_nodes and blocked_nodes[serial] then
			continue
		end

		const diff = position - start
		const start_dist = diff:Dot(diff)

		if start_dist < start_best and not workspace:Raycast(start, diff, params) then
			start_serial = serial
			start_best = start_dist
		end

		if destination then
			const goal_diff = destination - position
			const goal_dist = goal_diff:Dot(goal_diff)

			if goal_dist < goal_best then
				goal_serial = serial
				goal_best = goal_dist
			end
		end
	end

	return start_serial, goal_serial
end

const function HasObstacle(from: Vector3, to: Vector3): boolean
	return workspace:Raycast(from, to - from, params) ~= nil
end

return {
	Find = FindNodes,
	FindGoal = FindGoal,
	HasObstacle = HasObstacle,
}
