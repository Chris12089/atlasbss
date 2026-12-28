const Types = require("@s/types")

export type ItemData = {
	Name: Types.Material | Types.PlanterTypeDisplayName | "Sprinkler Builder" | "Coconut" | "Whirligig" | "Magic Bean",
}

export type EquipData = {
	Type: string,
	Category: "Accessory" | "Collector",
}

export type Events = {
	-- RemoteEvents
	PlayerActivesCommand: (data: ItemData) -> (),
	StickerPrinterActivate: (egg_name: string) -> (),
	PlayerSettingsEvent: (setting: string, value: boolean) -> (),
	PlanterModelCollect: (actor_id: number) -> (),

	-- RemoteFunctions
	ItemPackageEvent: (action: string, data: EquipData) -> boolean,
}
