const Types = require("@s/types")

export type FlowerEffectData = {
	Field: string?,
	RetryAt: number?,
}

export type FlowersState = {
	Leaves: { [BasePart]: FlowerEffectData? },
	Sparkles: { [BasePart]: FlowerEffectData? },
	AntFire: { [Instance]: boolean? },
}

return function(items: Types.ItemsState)
	items.Leaves = {}
	items.Sparkles = {}
	items.AntFire = {}
end
