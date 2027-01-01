const State = require("@s/state")
const Context = State.Context

const Services = require("@s/services")
const UserInputService = Services.UserInputService
const Heartbeat = Services.RunService.Heartbeat
const PreRender = Services.RunService.PreRender

const function InAir(character: Model, humanoid: Humanoid): boolean
	if humanoid.Jump then
		return true
	end

	const state = humanoid:GetState()
	return state == Enum.HumanoidStateType.Freefall
		or state == Enum.HumanoidStateType.Landed
		or character:FindFirstChild("Glider") ~= nil
end

const function HorizontalDistanceSquared(from: Vector3, to: Vector3): number
	const dx, dz = to.X - from.X, to.Z - from.Z
	return dx * dx + dz * dz
end

const function Stopped(humanoid: Humanoid): boolean
	return humanoid.Health == 0 or Context.Cancelled == true
end

const function Jump()
	const disabled: { ConnectionGarbage? } = {}
	for _, v in getconnections(UserInputService.JumpRequest) do
		table.insert(disabled, v)
		v:Disable()
	end

	-- stylua: ignore start
	State.Humanoid.Jump = true
	for _, v in disabled do v:Enable() end
end

const function WaitUntilLanded(character: Model, humanoid: Humanoid): boolean
	const end_time = os.clock() + 4

	while not Stopped(humanoid) and os.clock() < end_time do
		if not InAir(character, humanoid) then
			return true
		end

		Heartbeat:Wait()
	end

	return false
end

const function MoveTowardFor(humanoid: Humanoid, root: BasePart, target: Vector3, duration: number): boolean
	const x, z = target.X, target.Z

	while not Stopped(humanoid) do
		const pos = root.Position
		const dx, dz = x - pos.X, z - pos.Z

		if dx * dx + dz * dz < 16 or duration <= 0 then
			return true
		end

		humanoid:Move(Vector3.new(dx, 0, dz).Unit, false)
		duration -= PreRender:Wait()
	end

	return false
end

-- At a low frame rate 0.1 seconds is one or two frames, too few to call the character stuck.
const STUCK_FRAMES = 6

type ObstacleCheck = (Vector3, Vector3) -> boolean

-- Only advance past ordinary intermediate points on a clear, level segment.
const function crossed(
	from: Vector3,
	pos: Vector3,
	target: Vector3,
	next_target: Vector3,
	limit: number,
	blocked: ObstacleCheck
): boolean
	if math.abs(pos.Y - target.Y) >= 3 or math.abs(from.Y - target.Y) >= 3 then
		return false
	end
	const step = pos - from
	const length_sq = step:Dot(step)
	const projection = (target - from):Dot(step)
	if projection <= 0 or projection >= length_sq then
		return false
	end
	const nearest = from + step * (projection / length_sq)
	return HorizontalDistanceSquared(nearest, target) < limit
		and HorizontalDistanceSquared(pos, next_target) < HorizontalDistanceSquared(target, next_target)
		and not blocked(from, pos)
		and not blocked(pos, next_target)
end

const function WalkTo(
	humanoid: Humanoid,
	root: BasePart,
	target: Vector3,
	radius: number,
	spatial: boolean?,
	next_target: Vector3?,
	route_start_y: number?,
	farm_path: boolean?,
	blocked: ObstacleCheck?
): boolean
	const limit = radius * radius
	const bounded = not route_start_y and not farm_path
	const x, y, z = target.X, target.Y, target.Z
	local elapsed, stuck, stuck_frames = 0, 0, 0
	local last = root.Position
	local pos = last
	local previous = pos
	local best, progress_at, frames = math.huge, 0, 0

	while not Stopped(humanoid) and not (farm_path and Context.Cancelled2) do
		const dx, dz = x - pos.X, z - pos.Z
		const dy = if spatial then y - pos.Y else 0
		const horizontal = dx * dx + dz * dz

		if horizontal + dy * dy < limit then
			return true
		end

		if route_start_y then
			if State.Root ~= root or State.Humanoid ~= humanoid then
				return false
			end
			if
				blocked
				and next_target
				and horizontal <= limit * 4
				and crossed(previous, pos, target, next_target, limit, blocked)
			then
				return true
			end

			-- A moving character can oscillate without getting closer. Count vertical progress on climbs.
			const remaining = (target - pos).Magnitude
			if remaining < best - 0.1 then
				best, progress_at, frames = remaining, elapsed, 0
			else
				frames += 1
				if frames >= 10 and elapsed - progress_at >= 2 then
					break
				end
			end
		end

		if next_target and route_start_y and route_start_y > pos.Y + 2 then
			if horizontal > HorizontalDistanceSquared(pos, next_target) then
				return true
			end
		end

		if (bounded and elapsed >= 6) or (stuck > 0.1 and stuck_frames >= STUCK_FRAMES) or horizontal == 0 then
			break
		end

		local direction = Vector3.new(dx, 0, dz).Unit
		if route_start_y then
			-- Slow the return after an overshoot, including final and precision targets.
			const step = pos - previous
			const advance = step:Dot(direction)
			if advance < -math.sqrt(horizontal) then
				direction *= math.sqrt(horizontal) / -advance
			end
			previous = pos
		end
		humanoid:Move(direction, false)
		const dt = PreRender:Wait()
		elapsed += dt

		pos = root.Position
		if elapsed > 0.2 and (pos - last).Magnitude < 0.1 then
			stuck += dt
			stuck_frames += 1

			if not bounded and stuck > 0.1 and stuck_frames >= STUCK_FRAMES then
				break
			end
		else
			last = pos
			stuck, stuck_frames = 0, 0
		end
	end

	return false
end

-- At low fps, walking into a ladder doesn't start a climb unless the character is in the air,
-- so a blocked step that goes up is retried with a jump.
const function WalkRoute(
	humanoid: Humanoid,
	root: BasePart,
	target: Vector3,
	next_target: Vector3?,
	route_start_y: number,
	radius: number?,
	blocked: ObstacleCheck?
): boolean
	radius = radius or 4
	local reached = WalkTo(humanoid, root, target, radius, false, next_target, route_start_y, nil, blocked)
	local misses = 0

	for _ = 1, 12 do
		const y = root.Position.Y
		if reached or misses >= 3 or Stopped(humanoid) or target.Y < y + 3 then
			break
		end

		if State.Root ~= root or State.Humanoid ~= humanoid then
			return false
		end
		Jump()
		reached = WalkTo(humanoid, root, target, radius, false, next_target, route_start_y, nil, blocked)
		misses = if root.Position.Y > y + 1 then 0 else misses + 1
	end

	return reached
end

return {
	InAir = InAir,
	HorizontalDistanceSquared = HorizontalDistanceSquared,
	Stopped = Stopped,
	Jump = Jump,
	WaitUntilLanded = WaitUntilLanded,

	MoveTowardFor = MoveTowardFor,
	WalkTo = WalkTo,
	WalkRoute = WalkRoute,
}
