const State = require("@s/state")
const WAIT_OFFSET = Vector3.new(0, 0, 2)

const Walk = require("@s/movement/walk")
const Stopped = Walk.Stopped
const MoveTowardFor = Walk.MoveTowardFor
const Jump = Walk.Jump
const WaitUntilLanded = Walk.WaitUntilLanded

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
	task.wait(0.25)

	if Stopped(humanoid) then
		return false
	end

	Jump()
	return MoveTowardFor(humanoid, root, target, 1) and WaitUntilLanded(character, humanoid)
end

return {
	DropWait = DropWait,
	TunnelBearDrop = TunnelBearDrop,
	Night = Night,
}
