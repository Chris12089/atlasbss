const State = require("@s/state")
const Heartbeat = require("@s/services").RunService.Heartbeat

const LIFT_SPEED = 75

--- Carries the character in a straight line through the air. `stopped` is asked every frame.
return function(goal: Vector3, stopped: () -> boolean): boolean
	const root = State.Root
	const from = root.Position
	const seconds = (goal - from).Magnitude / LIFT_SPEED
	const start = os.clock()

	while not stopped() do
		const share = math.min((os.clock() - start) / math.max(seconds, 0.05), 1)
		root.CFrame = root.CFrame.Rotation + from:Lerp(goal, share)
		root.AssemblyLinearVelocity = Vector3.zero
		if share >= 1 then
			return true
		end
		Heartbeat:Wait()
	end
	return false
end
