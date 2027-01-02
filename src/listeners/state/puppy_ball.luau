const Types = require("@s/types")

export type PuppyBallData = {
	read Ball: BasePart,
	ReadyAt: number,
}

export type PuppyBallState = {
	PuppyBall: { [Instance]: PuppyBallData? },
	FetchToken: { read Pos: Vector3, read Time: number }?,
}

return function(items: Types.ItemsState)
	items.PuppyBall = {}
end
