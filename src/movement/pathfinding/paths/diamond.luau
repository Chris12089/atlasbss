const State = require("@s/state")
const WalkTo = require("@s/movement/walk").WalkTo
const GlideOnly = require("@s/movement/pathfinding/glide").GlideOnly

const START = Vector3.new(-340, 132, -378)

return {
	DiamondGlider = GlideOnly,
	Diamond1 = GlideOnly,
	Diamond2 = function(target: Vector3): boolean
		return WalkTo(State.Humanoid, State.Root, START, 5) and GlideOnly(target)
	end,
	Diamond3 = GlideOnly,
}
