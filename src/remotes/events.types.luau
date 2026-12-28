const Types = require("@s/types")

export type ItemData = {
	Name: Types.Material | "Sprinkler Builder" | "Coconut" | "Whirligig" | "Magic Bean",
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

export type Events = {
	-- RemoteEvents
	WindShrineTrigger: () -> (),
	PlayerActivesCommand: (data: ItemData) -> (),
	StickerPrinterActivate: (egg_name: string) -> (),
	PlayerSettingsEvent: (setting: string, value: boolean) -> (),

	-- RemoteFunctions
	WindShrineDonation: (item: string, amount: number) -> { unknown }?,
	ItemPackageEvent: (action: string, data: EquipData) -> boolean,
}
