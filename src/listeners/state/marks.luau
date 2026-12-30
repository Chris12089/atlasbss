const Types = require("@s/types")

export type MarkSpawnData = {
	read Id: number,
	read Radius: number,
	read Targets: { Player }?,

	read Model: Model & {
		read Base: Part?,
		read Sign: (Part & {
			read FrontDecal: Decal,
		})?,
	},
}

export type MarkCollectData = {
	read Id: number,
}

export type MarkType = "Honey" | "Pollen" | "Festive" | "Precise"

export type MarkData = {
	read Position: Vector3,
	read Radius: number,
	Type: MarkType?,
	Field: string?,
	Model: Model?,
}

export type MarksState = {
	Mark: { [number]: MarkData? },
	PreciseMark: { [number]: boolean? },
}

return function(items: Types.ItemsState)
	items.Mark = {}
	items.PreciseMark = {}
end
