const State = require("@s/state")
const Services = require("@s/services")
const Heartbeat = Services.RunService.Heartbeat

const Movement = require("@s/movement/walk")
const Stopped = Movement.Stopped

const Face = require("@s/movement/face")
const ShiftLock = Face.ShiftLock

const RIGHT = Vector3.new(1, 0, 0)
const UP = Vector3.new(0, 1, -0.5)
const DOWN = Vector3.new(0, -1, -0.5)
const START = Vector3.new(-340, 132, -378)

const function glide(target: Vector3, duration: number): boolean
	const character, humanoid, root = State.Character, State.Humanoid, State.Root
	task.wait(0.3)

	const end_time = os.clock() + 1
	while not character:FindFirstChild("Glider") and not Stopped(humanoid) and os.clock() < end_time do
		humanoid.Jump = true
		Heartbeat:Wait()
		humanoid.Jump = false
		Heartbeat:Wait()
	end

	if character:FindFirstChild("Glider") then
		if not Movement.MoveTowardFor(humanoid, root, target, duration) then
			return false
		end

		humanoid.Jump = true
		humanoid.Jump = false
		return Movement.WaitUntilLanded(character, humanoid)
	end

	return false
end

const function aimed_glide(target: Vector3, up: Vector3): boolean
	const humanoid = State.Humanoid
	const camera = workspace.CurrentCamera

	if ShiftLock(true) then
		camera.CFrame = CFrame.fromMatrix(camera.CFrame.Position, RIGHT, up)
		task.wait(0.2)

		if not Stopped(humanoid) and ShiftLock(false) then
			return glide(target, 0.8)
		end
	end

	return false
end

return {
	DiamondGlider = function(target: Vector3): boolean
		return glide(target, 2.6)
	end,
	Diamond1 = function(target: Vector3): boolean
		return aimed_glide(target, UP)
	end,
	Diamond2 = function(target: Vector3): boolean
		return Movement.WalkTo(State.Humanoid, State.Root, START, 5) and aimed_glide(target, DOWN)
	end,
	Diamond3 = function(target: Vector3): boolean
		return aimed_glide(target, DOWN)
	end,
}
