const Types = require("@s/types")

export type Sprout = {
	read Rarity: number,
	read RarityName: Types.SproutRarities,

	read Pos: Vector3,
	read Field: string,
}

export type SproutsState = {
	Sprout: { [Instance]: Sprout? },
	SproutCurrentRarity: number?,
	SproutLooting: boolean?,
}

return function(items: Types.ItemsState)
	items.Sprout = {}
end
