const Types = require("@s/types")

export type BloomSpawnData = {
	read ID: number,
	read Pos: Vector3,
	read Petals: { string }?,
}

export type Bloom = {
	read Position: Vector3,
	read Petals: { string }?,
	Field: string?,
}

export type BloomsState = {
	Bloom: { [number]: Bloom? },
}

return function(items: Types.ItemsState)
	items.Bloom = {}
end
