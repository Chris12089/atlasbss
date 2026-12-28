const Types = require("@s/types")

export type ItemData = {
	Name: Types.Material | "Sprinkler Builder" | "Coconut" | "Whirligig" | "Magic Bean" | string,
}

export type EquipData = {
	Type: string,
	Category: "Accessory" | "Collector",
}

export type Events = {
	-- RemoteEvents
	PlayerActivesCommand: (data: ItemData) -> (),
	StickerPrinterActivate: (egg_name: string) -> (),
	PlanterModelCollect: (actor_id: number) -> (),
	PlayerSettingsEvent: (setting: string, value: boolean) -> (),

	-- RemoteFunctions
	ItemPackageEvent: (action: string, data: EquipData) -> boolean,
}
