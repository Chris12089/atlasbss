const Types = require("@s/types")

export type ItemData = {
	Name: Types.Material
		| Types.PlanterTypeDisplayName
		| "Sprinkler Builder"
		| "Coconut"
		| "Micro-Converter"
		| "Whirligig"
		| "Magic Bean",
}

export type EquipData = {
	Type: string,
	Category: "Accessory" | "Collector",
}

export type BlenderRecipes = {
	[string]: {
		Time: number,
		Ingredients: { { Type: string, Amount: number } },
	},
}

export type StatModifier = {
	read Dur: number,
	read Start: number,
}

export type StickerFile = {
	read TypeID: number,
	read IsPlaced: (self: StickerFile) -> boolean,
}

export type Events = {
	-- RemoteEvents
	PlayerActivesCommand: (data: ItemData) -> (),
	StickerPrinterActivate: (egg_name: string) -> (),
	StickerStackActivate: (sticker: StickerFile | "Tickets") -> (),
	PlayerSettingsEvent: (setting: string, value: boolean) -> (),
	PlanterModelCollect: (actor_id: number) -> (),
	WindShrineTrigger: () -> (),

	-- RemoteFunctions
	BlenderCommand: (action: "PlaceOrder" | "StopOrder", order: Types.BlenderOrder?) -> Types.BlenderState?,
	WindShrineDonation: (item: string, amount: number) -> (),
	ItemPackageEvent: (action: string, data: EquipData) -> boolean,
}
