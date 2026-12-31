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

export type PurchaseData = {
	Type: string,
	Category: "Bundle",
}

export type Events = {
	-- RemoteEvents
	PlayerActivesCommand: (data: ItemData) -> (),
	StickerPrinterActivate: (egg_name: string) -> (),
	PlayerSettingsEvent: (setting: string, value: boolean) -> (),
	PlanterModelCollect: (actor_id: number) -> (),
	WindShrineTrigger: () -> (),

	RoboBearQuestSelect: (option: number) -> (),
	RoboBearBeeSelect: (option: number) -> (),
	RoboBearUpgradeSelect: (option: number) -> (),
	RoboBearReroll: () -> (),
	RoboBearRoundStart: () -> (),
	RoboBearRoundEnd: (quit: boolean) -> (),
	RoboBearClaimRewards: () -> (),

	-- RemoteFunctions
	WindShrineDonation: (item: string, amount: number) -> (),
	ItemPackageEvent: (action: string, data: EquipData | PurchaseData) -> boolean,
}
