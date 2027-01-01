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

-- Track actual movement commands across short WalkTo retries, not time spent
-- holding position for an attack, loot spawn, or an animation.
local anchor: Vector3? = nil
local since, lastCommand = 0, 0
local owner: Humanoid? = nil
local side = 1
const function Recover(humanoid: Humanoid, root: BasePart, target: Vector3): boolean
	const now = os.clock()
	const p = root.Position
	if owner ~= humanoid or now - lastCommand > 1.5 or not anchor or HorizontalDistanceSquared(p, anchor) > 4 then
		owner = humanoid
		anchor = p
		since = now
	end
	lastCommand = now
	if now - since < 4 or Stopped(humanoid) then
		return false
	end
	anchor = nil
	side = -side
	local x, z = target.X - p.X, target.Z - p.Z
	if x * x + z * z < 0.01 then
		x = 1
		z = 0
	end
	const back = Vector3.new(-x + side * z, 0, -z - side * x).Unit
	const stop = now + 0.32
	Jump()
	while os.clock() < stop and not Stopped(humanoid) and State.Humanoid == humanoid do
		humanoid:Move(back, false)
		PreRender:Wait()
	end
	humanoid:Move(Vector3.zero, false)
	return true
end

const function MoveTowardFor(
	humanoid: Humanoid,
	root: BasePart,
	target: Vector3,
	duration: number,
	radius: number?
): boolean
	const x, z = target.X, target.Z

	while not Stopped(humanoid) do
		const pos = root.Position
		const dx, dz = x - pos.X, z - pos.Z

		if dx * dx + dz * dz < (radius or 4) ^ 2 or duration <= 0 then
			return true
		end

		if Recover(humanoid, root, target) then
			return false
		end
		humanoid:Move(Vector3.new(dx, 0, dz).Unit, false)
		duration -= PreRender:Wait()
	end

	return false
end

-- At a low frame rate 0.1 seconds is one or two frames, too few to call the character stuck.
const STUCK_FRAMES = 6

const function WalkTo(
	humanoid: Humanoid,
	root: BasePart,
	target: Vector3,
	radius: number,
	spatial: boolean?,
	next_target: Vector3?,
	route_start_y: number?,
	farm_path: boolean?
): boolean
	const limit = radius * radius
	const bounded = not route_start_y and not farm_path
	const x, y, z = target.X, target.Y, target.Z
	local elapsed, stuck, stuck_frames = 0, 0, 0
	local last = root.Position
	local pos = last

	while not Stopped(humanoid) and not (farm_path and Context.Cancelled2) do
		const dx, dz = x - pos.X, z - pos.Z
		const dy = if spatial then y - pos.Y else 0
		const horizontal = dx * dx + dz * dz

		if horizontal + dy * dy < limit then
			return true
		end

		if next_target and route_start_y and route_start_y > pos.Y + 2 then
			if horizontal > HorizontalDistanceSquared(pos, next_target) then
				return true
			end
		end

		if (bounded and elapsed >= 6) or (stuck > 0.1 and stuck_frames >= STUCK_FRAMES) or horizontal == 0 then
			break
		end

		if Recover(humanoid, root, target) then
			return false
		end
		humanoid:Move(Vector3.new(dx, 0, dz).Unit, false)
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
	radius: number?
): boolean
	radius = radius or 4
	local reached = WalkTo(humanoid, root, target, radius, false, next_target, route_start_y)
	local misses = 0

	for _ = 1, 12 do
		const y = root.Position.Y
		if reached or misses >= 3 or Stopped(humanoid) or target.Y < y + 3 then
			break
		end

		Jump()
		reached = WalkTo(humanoid, root, target, radius, false, next_target, route_start_y)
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
	Recover = Recover,
}
