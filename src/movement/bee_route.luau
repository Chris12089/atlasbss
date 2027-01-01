const State = require("@s/state")
const Walk = require("@s/movement/walk")
const Nav = game:GetService("PathfindingService")
const distance = Walk.HorizontalDistanceSquared

-- Short-range navigation only. Atlas's world graph still handles gates and field travel.
const params = RaycastParams.new()
params.RespectCanCollide = true
params.IncludeInstances = { workspace.Map, workspace.Gates, workspace.Decorations }
const function clear(a: Vector3, b: Vector3): boolean
	const delta = Vector3.new(b.X - a.X, 0, b.Z - a.Z)
	if delta.Magnitude < 0.1 then
		return true
	end
	return workspace:Blockcast(CFrame.new(a), Vector3.new(2.6, 3.8, 2.6), delta, params) == nil
end

local cached: { root: BasePart, goal: Vector3, points: { PathWaypoint }, index: number, expires: number }? = nil
local retry = 0
const function approach(goal: Vector3, duration: number, safe: ((Vector3) -> boolean)?)
	const root = State.Root
	const h = State.Humanoid
	const p = root.Position
	local nextPoint = goal
	local jump = false
	local radius = 3
	if not clear(p, goal) then
		local route = cached
		if not route or route.root ~= root or distance(route.goal, goal) > 25 or os.clock() > route.expires then
			if os.clock() < retry then
				return
			end
			retry = os.clock() + 0.35
			cached = nil
			const dest = Vector3.new(goal.X, (if State.FieldPosition then State.FieldPosition.Y else p.Y) + 2, goal.Z)
			const path = Nav:CreatePath({ AgentRadius = 2, AgentHeight = 5, AgentCanJump = true, WaypointSpacing = 5 })
			const ok = pcall(function()
				path:ComputeAsync(p, dest)
			end)
			const points = if ok and path.Status == Enum.PathStatus.Success then path:GetWaypoints() else {}
			path:Destroy()
			if State.Root ~= root or Walk.Stopped(h) then
				return
			end
			if #points < 2 then
				Walk.Recover(h, root, goal)
				return
			end
			route = { root = root, goal = goal, points = points, index = 2, expires = os.clock() + 2 }
			cached = route
		end
		radius = 1.6
		local point = route.points[route.index]
		while point and distance(root.Position, point.Position) <= radius * radius do
			if point.Action == Enum.PathWaypointAction.Jump then
				jump = true
			end
			route.index += 1
			point = route.points[route.index]
		end
		if not point then
			cached = nil
			Walk.Recover(h, root, goal)
			return
		end
		nextPoint = point.Position
		jump = jump or point.Action == Enum.PathWaypointAction.Jump
		if not jump and not clear(root.Position, nextPoint) then
			cached = nil
			Walk.Recover(h, root, goal)
			return
		end
	else
		cached = nil
	end
	if safe and not safe(nextPoint) then
		cached = nil
		return
	end
	if jump then
		Walk.Jump()
	end
	if not Walk.MoveTowardFor(h, root, nextPoint, duration, radius) then
		cached = nil
	end
	h:Move(Vector3.zero, false)
end
return { Approach = approach, Clear = clear }
