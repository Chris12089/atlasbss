const State = require("@s/state")
const PreRender = require("@s/services").RunService.PreRender
const WAIT_OFFSET = Vector3.new(0, 0, 2)

const Walk = require("@s/movement/walk")
const Stopped = Walk.Stopped
const MoveTowardFor = Walk.MoveTowardFor
const Jump = Walk.Jump
const WaitUntilLanded = Walk.WaitUntilLanded

const MIN_EDGE_LOOKAHEAD = 0.1
const EDGE_LOOKAHEAD_PAD = 0.0
const EDGE_RAY_DOWN = Vector3.new(0, -6, 0)

const edge_params = RaycastParams.new()
edge_params.RespectCanCollide = true

const function DropWait(_target: Vector3): boolean
	task.wait(0.5)
	return WaitUntilLanded(State.Character, State.Humanoid)
end

const function TunnelBearDrop(target: Vector3): boolean
	task.wait(0.2)
	const humanoid, root = State.Humanoid, State.Root
	return MoveTowardFor(humanoid, root, target, 0.2) and MoveTowardFor(humanoid, root, target + WAIT_OFFSET, 0.2)
end

const function Night(target: Vector3): boolean
	const character, humanoid, root = State.Character, State.Humanoid, State.Root

	if Stopped(humanoid) then
		return false
	end

	edge_params.ExcludeInstances = { character }

	-- Walk right up to the actual ledge before jumping; mesh waypoints sit inside the moon platform.
	-- Scale lookahead by frame time so lower FPS (e.g. while recording) doesn't step off into Air before Jump().
	local dt = 1 / 60
	const edge_deadline = os.clock() + 1
	while not Stopped(humanoid) and os.clock() < edge_deadline do
		const pos = root.Position
		const dx, dz = target.X - pos.X, target.Z - pos.Z
		const dist = math.sqrt(dx * dx + dz * dz)

		if dist < 4 then
			return true
		end

		const dir = Vector3.new(dx, 0, dz) / dist
		humanoid:Move(dir, false)

		const lookahead =
			math.max(MIN_EDGE_LOOKAHEAD, math.max(humanoid.WalkSpeed, 1) * math.min(dt, 0.05) + EDGE_LOOKAHEAD_PAD)
		if
			humanoid.FloorMaterial == Enum.Material.Air
			or not workspace:Raycast(pos + dir * lookahead, EDGE_RAY_DOWN, edge_params)
		then
			break
		end

		dt = PreRender:Wait()
	end

	if Stopped(humanoid) then
		return false
	end

	const start = root.Position
	const dx, dz = target.X - start.X, target.Z - start.Z
	const dist = math.sqrt(dx * dx + dz * dz)
	const speed = math.max(humanoid.WalkSpeed, 1)
	const duration = math.max(1, dist / speed + 0.5)

	if dist > 0 then
		humanoid:Move(Vector3.new(dx, 0, dz).Unit, false)
	end

	Jump()
	const moved = MoveTowardFor(humanoid, root, target, duration)
	const landed = if moved then WaitUntilLanded(character, humanoid) else false

	const pos = root.Position
	const ex, ez = target.X - pos.X, target.Z - pos.Z
	return landed and ex * ex + ez * ez <= 12 * 12 and pos.Y >= target.Y - 6
end

return {
	DropWait = DropWait,
	TunnelBearDrop = TunnelBearDrop,
	Night = Night,
}
