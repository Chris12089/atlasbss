const State = require("@s/state")
const Context = State.Context
const WaitWhile = require("@s/services").WaitWhile
const Move = require("@s/movement").Move
const GetPath = require("@s/movement/pathfinding").GetPath
const StateConfig = require("@s/core/config").State
const Player = require("@s/services").LocalPlayer

const TRIES = 4

--one walk can fail from bumping into something, so start again from wherever that left us
return function(position: Vector3, name: string?): boolean
	--no way there even from the hive: behind a closed gate, so do not walk (or reset) for it
	const from_hive = Player.SpawnPos.Value.Position
	if
		(from_hive - position).Magnitude > 9
		and not GetPath(from_hive, position, StateConfig.cannon, StateConfig.jump_shortcuts)
	then
		return false
	end

	for attempt = 1, TRIES do
		if State.Humanoid.Health > 0 and Move(position, name) then
			return true
		end
		if Context.Cancelled or attempt == TRIES then
			return false
		end

		WaitWhile(function()
			return not Context.Cancelled
		end, 0.5 * attempt)
		if Context.Cancelled then
			return false
		end
	end
	return false
end
