const State = require("@s/state")
const WaitWhile = require("@s/services").WaitWhile
const UseToy = require("@s/movement/pathfinding/paths/toys")

const Walk = require("@s/movement/walk")
const DistanceSq = Walk.HorizontalDistanceSquared
const Stopped = Walk.Stopped
const WaitUntilLanded = Walk.WaitUntilLanded

const Heartbeat = require("@s/services").RunService.Heartbeat
type CannonTime = { read Delay: number, read Duration: number }

const cannon_times: { [string]: CannonTime? } = {
	["20BeeGate"] = { Delay = 0.6, Duration = 5 },
	["Badge Guild"] = { Delay = 0.95, Duration = 4.7 },
	["Bamboo Field"] = { Delay = 1.25, Duration = 2 },
	["Blue Flower Field"] = { Delay = 0.7, Duration = 3.3 },
	["Blue HQ"] = { Delay = 0.4, Duration = 4.4 },
	["Brown Bear"] = { Delay = 1.4, Duration = 6 },
	["Cactus Field"] = { Delay = 0.95, Duration = 2.7 },
	["Clover Field"] = { Delay = 0.5, Duration = 4 },
	["Honey Bee"] = { Delay = 1.15, Duration = 6 },
	["Mountain Top Field"] = { Delay = 2.25, Duration = 0 },
	["Mythic Meteor Shower"] = { Delay = 0.95, Duration = 6 },
	["Pine Tree Forest"] = { Delay = 0.925, Duration = 5 },
	["Pineapple Patch"] = { Delay = 1.85, Duration = 3 },
	["Polar Bear"] = { Delay = 1.2, Duration = 1.4 },
	["Pumpkin Patch"] = { Delay = 0.95, Duration = 3.5 },
	["Rose Field"] = { Delay = 0.55, Duration = 3 },
	["Spider Field"] = { Delay = 0.9, Duration = 0.3 },
	["Star Hall"] = { Delay = 0.75, Duration = 4.15 },
	["Strawberry Field"] = { Delay = 0.7, Duration = 1.8 },
	["Stump Field"] = { Delay = 1.85, Duration = 5.4 },
	["Treat Dispenser"] = { Delay = 1.6, Duration = 2.3 },
}

const function stopped(humanoid: Humanoid, root: BasePart): boolean
	return Stopped(humanoid) or State.Humanoid ~= humanoid or State.Root ~= root or not root.Parent
end

const function grounded(humanoid: Humanoid, root: BasePart): boolean
	const deadline = os.clock() + 2
	while not stopped(humanoid, root) and os.clock() < deadline do
		if humanoid.FloorMaterial ~= Enum.Material.Air and not humanoid.Jump then
			return true
		end
		Heartbeat:Wait()
	end
	return false
end

const function sideDirection(start: Vector3, target: Vector3): Vector3
	const offset = target - start
	const side = Vector3.new(-offset.Z, 0, offset.X)
	return if side.Magnitude < 0.1 then Vector3.xAxis else side.Unit
end

-- The shared flight helper stops four studs short, too early for a five-stud step.
const function stepAside(humanoid: Humanoid, root: BasePart, side: Vector3): boolean
	humanoid:Move(Vector3.zero, false)
	local dt = Heartbeat:Wait()
	if stopped(humanoid, root) or humanoid.FloorMaterial == Enum.Material.Air then
		return false
	end
	const start = root.Position
	const params = RaycastParams.new()
	params.ExcludeInstances = { State.Character }
	params.RespectCanCollide = true
	params.CollisionGroup = root.CollisionGroup
	const down = Vector3.new(0, -humanoid.HipHeight - root.Size.Y / 2 - 3, 0)
	const step = side * 5
	if workspace:Raycast(start, step, params) or not workspace:Raycast(start + step, down, params) then
		return false
	end

	const deadline = os.clock() + 0.4
	while not stopped(humanoid, root) and os.clock() < deadline do
		const progress = (root.Position - start):Dot(side)
		if humanoid.FloorMaterial == Enum.Material.Air or progress >= 4 then
			break
		end
		const scale = math.min(1, (5 - progress) / math.max(1, humanoid.WalkSpeed * dt))
		humanoid:Move(side * scale, false)
		dt = Heartbeat:Wait()
	end
	humanoid:Move(Vector3.zero, false)
	return (root.Position - start):Dot(side) >= 4
end

const function jumpToward(humanoid: Humanoid, root: BasePart, target: Vector3): boolean
	const start = root.Position
	const direction = Vector3.new(target.X - start.X, 0, target.Z - start.Z)
	const deadline = os.clock() + 0.5
	Walk.Jump()
	while not stopped(humanoid, root) and os.clock() < deadline do
		if root.Position.Y > start.Y + 0.5 or root.AssemblyLinearVelocity.Y > 2 then
			return true
		end
		if direction.Magnitude > 0.1 then
			humanoid:Move(direction.Unit, false)
		end
		Heartbeat:Wait()
	end
	return not stopped(humanoid, root) and root.Position.Y > start.Y + 0.5
end

const function reachWaypoint(humanoid: Humanoid, root: BasePart, target: Vector3): boolean
	if not Walk.WalkTo(humanoid, root, target, 4, false) or stopped(humanoid, root) then
		return false
	end
	humanoid:Move(Vector3.zero, false)
	return grounded(humanoid, root)
		and DistanceSq(root.Position, target) < 16
		and math.abs(root.Position.Y - target.Y) <= 6
end

-- Called only for a waypoint immediately before a Red Cannon edge.
const function Approach(humanoid: Humanoid, root: BasePart, target: Vector3): boolean
	if stopped(humanoid, root) then
		return false
	end
	if reachWaypoint(humanoid, root, target) then
		return true
	end

	const side = sideDirection(root.Position, target)
	for sign = 1, -1, -2 do
		if not grounded(humanoid, root) then
			return false
		end
		const moved = stepAside(humanoid, root, side * sign)
		if moved or sign == -1 then
			if not grounded(humanoid, root) then
				return false
			end
			if jumpToward(humanoid, root, target) and reachWaypoint(humanoid, root, target) then
				return true
			end
		end
	end
	return false
end

-- Only start the timed flight inputs after observing departure from the pad.
-- Return the time UseToy completed so verification does not add to the route delay.
const function launch(humanoid: Humanoid, root: BasePart): number?
	const toy = workspace.Toys:FindFirstChild("Red Cannon")
	const platform = toy and toy:FindFirstChild("Platform")
	if not platform or not platform:IsA("BasePart") then
		return nil
	end

	const target = platform.Position
	for attempt = 1, 2 do
		if not grounded(humanoid, root) then
			return nil
		end
		if attempt == 2 then
			const side = sideDirection(root.Position, target)
			if not stepAside(humanoid, root, side) and grounded(humanoid, root) then
				stepAside(humanoid, root, side * -1)
			end
			if not grounded(humanoid, root) then
				return nil
			end
			if DistanceSq(root.Position, target) > 25 and not jumpToward(humanoid, root, target) then
				return nil
			end
		end

		const radius = if attempt == 1 then 8 else 5
		if Walk.WalkTo(humanoid, root, target, radius, true) and not stopped(humanoid, root) then
			humanoid:Move(Vector3.zero, false)
			if not grounded(humanoid, root) then
				return nil
			end
			const origin = root.Position
			if (origin - target).Magnitude <= 12 and UseToy("Red Cannon") then
				const started = os.clock()
				while true do
					if stopped(humanoid, root) then
						return nil
					end
					const rise = root.Position.Y - origin.Y
					const airborne = humanoid.FloorMaterial == Enum.Material.Air
					if rise > 8 or (airborne and root.AssemblyLinearVelocity.Y > 60) then
						return started
					end
					if os.clock() - started >= 1 then
						break
					end
					Heartbeat:Wait()
				end
			end
		end
	end
	return nil
end

-- Keep steering while checking deployment so a retry never extends the flight.
const function steer(humanoid: Humanoid, root: BasePart, target: Vector3, duration: number): boolean
	const deadline = os.clock() + duration
	local retryAt = 0
	local presses = 0
	local opened = false
	while not stopped(humanoid, root) and os.clock() < deadline do
		const pos = root.Position
		if humanoid.FloorMaterial ~= Enum.Material.Air or DistanceSq(pos, target) < 16 then
			break
		end
		if not opened then
			opened = root:FindFirstChild("SteeringVelocity") ~= nil
			if not opened and presses < 2 and os.clock() >= retryAt then
				humanoid.Jump = false
				humanoid.Jump = true
				presses += 1
				retryAt = os.clock() + 0.15
			end
		end
		humanoid:Move(Vector3.new(target.X - pos.X, 0, target.Z - pos.Z).Unit, false)
		Heartbeat:Wait()
		humanoid.Jump = false
	end
	if stopped(humanoid, root) then
		return false
	end
	if humanoid.FloorMaterial == Enum.Material.Air and root:FindFirstChild("SteeringVelocity") then
		humanoid.Jump = true
	end
	return true
end

const function Run(target: Vector3, delay: number, duration: number): boolean
	const character = State.Character
	const humanoid = State.Humanoid
	const root = State.Root
	const started = launch(humanoid, root)
	if not started or stopped(humanoid, root) then
		return false
	end

	const remaining = math.max(0, delay - (os.clock() - started))
	if duration == 0 then
		WaitWhile(function()
			return DistanceSq(root.Position, target) > 16 and not stopped(humanoid, root)
		end, remaining)
	else
		if remaining > 0 then
			task.wait(remaining)
		end
		if not steer(humanoid, root, target, duration) then
			return false
		end
	end

	return not stopped(humanoid, root)
		and WaitUntilLanded(character, humanoid)
		and not stopped(humanoid, root)
		and root.Position.Y >= target.Y - 6
		and DistanceSq(root.Position, target) <= 20 * 20
end

return {
	Times = cannon_times,
	Approach = Approach,
	Run = Run,
}
