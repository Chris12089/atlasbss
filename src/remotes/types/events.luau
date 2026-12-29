const Types = require("@s/types")

export type ItemData = {
	Name: Types.Material | Types.PlanterTypeDisplayName | "Sprinkler Builder" | "Coconut" | "Whirligig" | "Magic Bean",
}

export type EquipData = {
	Type: string,
	Category: "Accessory" | "Collector",
}

export type EggTypes = {
	[string]: {
		DisplayName: string,
		PluralDisplayName: string,
		DonatableToWindShrine: boolean?,
	},
}

export type BlenderRecipes = {
	[string]: {
		Time: number,
		Ingredients: { { Type: string, Amount: number } },
	},
}

export type Events = {
	-- RemoteEvents
	PlayerActivesCommand: (data: ItemData) -> (),
	StickerPrinterActivate: (egg_name: string) -> (),
	PlayerSettingsEvent: (setting: string, value: boolean) -> (),
	PlanterModelCollect: (actor_id: number) -> (),
	WindShrineTrigger: () -> (),

	-- RemoteFunctions
	BlenderCommand: (action: "PlaceOrder" | "StopOrder", order: Types.BlenderOrder?) -> Types.BlenderState?,
	WindShrineDonation: (item: string, amount: number) -> (),
	ItemPackageEvent: (action: string, data: EquipData) -> boolean,
}
