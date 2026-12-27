const State = require("@s/state")
const Services = require("@s/services")
const Heartbeat = Services.RunService.Heartbeat
const PreRender = Services.RunService.PreRender
const Walk = require("@s/movement/walk")
const Glider = require("@s/movement/pathfinding/glider")

const function pulse(humanoid: Humanoid)
	humanoid.Jump = true
	Heartbeat:Wait()
	humanoid.Jump = false
end

const function Stop(): boolean
	const character, humanoid = State.Character, State.Humanoid
	if not Glider.IsActive(character) then
		return true
	end

	pulse(humanoid)
	const end_time = os.clock() + 2
	while Glider.IsActive(character) and not Walk.Stopped(humanoid) and os.clock() < end_time do
		Heartbeat:Wait()
	end

	return not Glider.IsActive(character)
end

const function Glide(target: Vector3): boolean
	const character, humanoid, root = State.Character, State.Humanoid, State.Root
	if Walk.Stopped(humanoid) then
		return false
	end

	if not Glider.IsActive(character) then
		if not Walk.InAir(character, humanoid) then
			Walk.Jump()
			local airborne = os.clock() + 0.5
			while not Walk.InAir(character, humanoid) and not Walk.Stopped(humanoid) and os.clock() < airborne do
				Heartbeat:Wait()
			end
		end

		const end_time = os.clock() + 2
		while not Glider.IsActive(character) and not Walk.Stopped(humanoid) and os.clock() < end_time do
			pulse(humanoid)
			Heartbeat:Wait()
		end
	end

	if not Glider.IsActive(character) or Walk.Stopped(humanoid) then
		return false
	end

	const deadline = os.clock() + Glider.FlightTime(root.Position, target)
	local reached = false
	local last = root.Position
	local elapsed, stuck = 0, 0

	while not Walk.Stopped(humanoid) and Glider.IsActive(character) and os.clock() < deadline do
		const pos = root.Position
		const dx, dz = target.X - pos.X, target.Z - pos.Z
		const distance = dx * dx + dz * dz
		if distance < 25 then
			reached = true
			break
		end

		humanoid:Move(Vector3.new(dx, 0, dz).Unit, false)
		const dt = PreRender:Wait()
		elapsed += dt
		const next_pos = root.Position
		if elapsed > 0.3 and (next_pos - last).Magnitude < 0.1 then
			stuck += dt
			if stuck > 0.5 then
				break
			end
		else
			last = next_pos
			stuck = 0
		end
	end

	humanoid:Move(Vector3.zero, false)
	Stop()
	if not reached or Walk.Stopped(humanoid) then
		return false
	end

	return Walk.WaitUntilLanded(character, humanoid)
end

return {
	Glide = Glide,
	Stop = Stop,
}
