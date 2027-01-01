const State = require("@s/state")
const PreRender = require("@s/services").RunService.PreRender

const Walk = require("@s/movement/walk")
const Stopped = Walk.Stopped
const MoveTowardFor = Walk.MoveTowardFor
const Jump = Walk.Jump
const WaitUntilLanded = Walk.WaitUntilLanded
const HorizontalDistanceSquared = Walk.HorizontalDistanceSquared

const edge_params = RaycastParams.new()
edge_params.RespectCanCollide = true

const function DropWait(_target: Vector3): boolean
	task.wait(0.5)
	return WaitUntilLanded(State.Character, State.Humanoid)
end

const function TunnelBearDrop(target: Vector3): boolean
	task.wait(0.2)
	const humanoid, root = State.Humanoid, State.Root

	return MoveTowardFor(humanoid, root, target, 0.2)
		and MoveTowardFor(humanoid, root, target + Vector3.new(0, 0, 2), 0.2)
end

const function Night(target: Vector3): boolean
	const character, humanoid, root = State.Character, State.Humanoid, State.Root
	edge_params.ExcludeInstances = { character }

	const end_time = os.clock() + 1
	local dt = 1 / 60

	while not Stopped(humanoid) and os.clock() < end_time do
		const pos = root.Position
		const offset = Vector3.new(target.X - pos.X, 0, target.Z - pos.Z)

		if offset.Magnitude < 4 then
			return true
		end

		const dir = offset.Unit
		humanoid:Move(dir, false)

		if humanoid.FloorMaterial == Enum.Material.Air then
			break
		end

		const lookahead = math.max(0.1, humanoid.WalkSpeed * math.min(dt, 0.05))
		const edge_pos = pos + dir * lookahead

		if not workspace:Raycast(edge_pos, Vector3.new(0, -6, 0), edge_params) then
			break
		end

		dt = PreRender:Wait()
	end

	if Stopped(humanoid) then
		return false
	end

	const dist = math.sqrt(HorizontalDistanceSquared(root.Position, target))
	const duration = math.max(1, dist / math.max(humanoid.WalkSpeed, 1) + 0.5)

	Jump()
	return MoveTowardFor(humanoid, root, target, duration)
		and WaitUntilLanded(character, humanoid)
		and HorizontalDistanceSquared(root.Position, target) <= 12 * 12
		and root.Position.Y >= target.Y - 6
end

return {
	DropWait = DropWait,
	TunnelBearDrop = TunnelBearDrop,
	Night = Night,
}
