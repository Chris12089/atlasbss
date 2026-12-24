const Types = require("@s/types")

export type BalloonData = {
	read Body: BasePart,
	Field: string?,
}

export type BalloonsState = {
	Balloon: { [Instance]: BalloonData? },
}

return function(items: Types.ItemsState)
	items.Balloon = {}
end
