const State = require("@s/state")
const WaitWhile = require("@s/services").WaitWhile
const UseToy = require("@s/movement/pathfinding/paths/toys")

const Walk = require("@s/movement/walk")
const DistanceSq = Walk.HorizontalDistanceSquared
const Stopped = Walk.Stopped
const MoveTowardFor = Walk.MoveTowardFor
const WaitUntilLanded = Walk.WaitUntilLanded

return function(target: Vector3, delay: number, duration: number): boolean
	if not UseToy("Red Cannon") then
		return false
	end

	const character = State.Character
	const humanoid = State.Humanoid
	const root = State.Root

	if duration == 0 then
		-- stylua: ignore
		WaitWhile(function()
			return DistanceSq(root.Position, target) > 16
				and not Stopped(humanoid)
		end, delay)
	else
		task.wait(delay)

		if Stopped(humanoid) then
			return false
		end

		humanoid.Jump = true
		humanoid.Jump = false
		humanoid.Jump = true
		humanoid.Jump = false

		if not MoveTowardFor(humanoid, root, target, duration) then
			return false
		end

		humanoid.Jump = true
	end

	return WaitUntilLanded(character, humanoid) and root.Position.Y >= target.Y - 6
end
