const Types = require("@s/types")

export type PuppyBallData = {
	read Ball: Part,
	Ready: boolean,
}

export type PuppyBallState = {
	PuppyBall: { [Instance]: PuppyBallData? },
	FetchToken: { read Pos: Vector3, read Time: number }?,
}

return function(items: Types.ItemsState)
	items.PuppyBall = {}
end
