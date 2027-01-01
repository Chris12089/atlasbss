const State = require("@s/state")

const Services = require("@s/services")
const RunService = Services.RunService
const Player = Services.LocalPlayer

const Movement = require("@s/movement/walk")
const Stopped = Movement.Stopped
const WaitUntilLanded = Movement.WaitUntilLanded
const Jump = Movement.Jump

const AIR_DECELERATION = 145

const gap_params = RaycastParams.new()
gap_params.RespectCanCollide = true

const function Reset(_target: Vector3): boolean
	State.Humanoid.Health = 0
	Player.CharacterAdded:Wait()

	task.wait(1)
	return not Stopped(State.Humanoid)
end

const function jump_to(target: Vector3, coconut: boolean): boolean
	const humanoid, root = State.Humanoid, State.Root
	const x, y, z = target.X, target.Y, target.Z + (if coconut then 10 else 0)
	const end_time = os.clock() + 2

	while not Stopped(humanoid) and os.clock() < end_time do
		const pos = root.Position
		const height = math.abs(pos.Y - y)

		const dx = x - pos.X
		const dz = z - pos.Z
		const distance = dx * dx + dz * dz

		if
			coconut and height < 2 and humanoid:GetState() == Enum.HumanoidStateType.Landed
			or not coconut and distance < 16
		then
			return true
		end

		if coconut or height > 2 then
			Jump()
		end

		humanoid:Move(Vector3.new(dx, 0, dz).Unit, false)
		RunService.PreRender:Wait()
	end

	return false
end

const function MultiJump(target: Vector3): boolean
	return jump_to(target, false)
end

const function CoconutJump(target: Vector3): boolean
	return jump_to(target, true)
end

const function JumpGap(target: Vector3): boolean
	const character, humanoid, root = State.Character, State.Humanoid, State.Root
	gap_params.ExcludeInstances = { character }

	if not WaitUntilLanded(character, humanoid) then
		return false
	end

	const function get_offset(): Vector3
		const pos = root.Position
		return Vector3.new(target.X - pos.X, 0, target.Z - pos.Z)
	end

	const edge_time = os.clock() + 2
	local dt = 1 / 60

	while not Stopped(humanoid) and os.clock() < edge_time do
		const pos = root.Position
		const offset = get_offset()

		if offset.Magnitude < 2 then
			return true
		end

		const dir = offset.Unit
		humanoid:Move(dir, false)

		const ahead = 1 + humanoid.WalkSpeed * math.min(dt, 0.05)
		const edge = not workspace:Raycast(pos + dir * ahead, Vector3.new(0, -6, 0), gap_params)

		if edge or workspace:Raycast(pos - Vector3.yAxis, dir * (ahead + 1), gap_params) then
			break
		end

		dt = RunService.PreRender:Wait()
	end

	if Stopped(humanoid) then
		return false
	end

	Jump()

	const land_time = os.clock() + 3
	local airborne = false

	while humanoid.Health > 0 and os.clock() < land_time do
		const velocity = root.AssemblyLinearVelocity * Vector3.new(1, 0, 1)
		const stop_offset = get_offset() - velocity * velocity.Magnitude / (2 * AIR_DECELERATION)
		const strength = math.min(stop_offset.Magnitude / 3, 1)

		humanoid:Move(if strength > 0 then stop_offset.Unit * strength else Vector3.zero, false)
		RunService.PreRender:Wait()

		if humanoid.FloorMaterial == Enum.Material.Air then
			airborne = true
		elseif airborne and root.AssemblyLinearVelocity.Y < 1 then
			break
		end
	end

	humanoid:Move(Vector3.zero, false)
	return not Stopped(humanoid) and root.Position.Y > target.Y and get_offset().Magnitude < 8
end

return {
	Reset = Reset,
	MultiJump = MultiJump,
	CoconutJump = CoconutJump,
	JumpGap = JumpGap,
}
