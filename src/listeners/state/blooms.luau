const Types = require("@s/types")

export type BloomSpawnData = {
	read ID: number,
	read Position: Vector3,
}

export type Bloom = {
	read Position: Vector3,
	Field: string?,
}

export type BloomsState = {
	Bloom: { [number]: Bloom? },
}

return function(items: Types.ItemsState)
	items.Bloom = {}
end
