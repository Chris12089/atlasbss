const State = require("@s/state")
const WaitWhile = require("@s/services").WaitWhile
const UseToy = require("@s/movement/pathfinding/paths/toys")

const Walk = require("@s/movement/walk")
const DistanceSq = Walk.HorizontalDistanceSquared
const Stopped = Walk.Stopped
const MoveTowardFor = Walk.MoveTowardFor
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

-- Try a short step around the obstruction, but never deliberately step off a ledge.
const function reposition(humanoid: Humanoid, root: BasePart, target: Vector3)
	const start = root.Position
	const offset = target - start
	local side = Vector3.new(-offset.Z, 0, offset.X)
	if side.Magnitude < 0.1 then
		side = Vector3.xAxis
	end

	const params = RaycastParams.new()
	params.ExcludeInstances = { State.Character }
	params.RespectCanCollide = true
	params.CollisionGroup = root.CollisionGroup
	const down = Vector3.new(0, -humanoid.HipHeight - root.Size.Y / 2 - 3, 0)
	for sign = 1, -1, -2 do
		const step = side.Unit * (5 * sign)
		if not workspace:Raycast(start, step, params) and workspace:Raycast(start + step, down, params) then
			MoveTowardFor(humanoid, root, start + step, math.min(0.2, 5 / math.max(humanoid.WalkSpeed, 1)))
			break
		end
	end
end

-- Called only for a waypoint immediately before a Red Cannon edge.
const function Approach(humanoid: Humanoid, root: BasePart, target: Vector3): boolean
	if stopped(humanoid, root) then
		return false
	end
	if Walk.WalkTo(humanoid, root, target, 4, false) then
		return not stopped(humanoid, root)
	end
	if not grounded(humanoid, root) then
		return false
	end
	reposition(humanoid, root, target)
	if not grounded(humanoid, root) then
		return false
	end
	Walk.Jump()
	return Walk.WalkTo(humanoid, root, target, 4, false) and not stopped(humanoid, root)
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
			reposition(humanoid, root, target)
			if not grounded(humanoid, root) then
				return nil
			end
			if DistanceSq(root.Position, target) > 25 then
				Walk.Jump()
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
		if stopped(humanoid, root) then
			return false
		end

		humanoid.Jump = true
		humanoid.Jump = false
		humanoid.Jump = true
		humanoid.Jump = false

		if not MoveTowardFor(humanoid, root, target, duration) or stopped(humanoid, root) then
			return false
		end
		humanoid.Jump = true
	end

	return not stopped(humanoid, root)
		and WaitUntilLanded(character, humanoid)
		and not stopped(humanoid, root)
		and root.Position.Y >= target.Y - 6
end

return {
	Times = cannon_times,
	Approach = Approach,
	Run = Run,
}
