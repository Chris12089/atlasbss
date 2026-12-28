const Types = require("@s/types")

export type Puffshroom = {
	read Pos: Vector3,
	read Field: string,

	read Rarity: number,
	read RarityName: string,
	read Level: number,

	read TimeLabel: TextLabel?,
}

export type PuffshroomsState = {
	Puffshroom: { [Instance]: Puffshroom? },
	PuffshroomCurrentPrio: number?,
}

return function(items: Types.ItemsState)
	items.Puffshroom = {}
end
