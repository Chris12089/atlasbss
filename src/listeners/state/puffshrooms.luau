const Types = require("@s/types")

export type Puffshroom = {
	read Rarity: number,
	read RarityName: string,
	read Level: number,
	read TimeLabel: TextLabel,

	read Pos: Vector3,
	read Field: string,
}

export type PuffshroomSporeEventData = {
	read Start: Vector3,
	read End: Vector3,
}

export type PuffshroomSpore = {
	read End: number,
	read Field: string,
}

export type PuffshroomsState = {
	Puffshroom: { [Instance]: Puffshroom? },
	PuffshroomSpore: { [Vector3]: PuffshroomSpore? },
	PuffshroomCurrent: Instance?,
	PuffshroomLooting: boolean?,
}

return function(items: Types.ItemsState)
	items.Puffshroom = {}
	items.PuffshroomSpore = {}
end
