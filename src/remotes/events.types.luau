const Types = require("@s/types")

export type ItemData = {
	Name: Types.Material | Types.PlanterName | "Sprinkler Builder" | "Coconut" | "Whirligig" | "Magic Bean",
}

export type EquipData = {
	Type: string,
	Category: "Accessory" | "Collector",
}

export type PurchaseData = {
	Type: string,
	Category: "Bundle",
	Amount: number?,
}

export type Events = {
	-- RemoteEvents
	PlayerActivesCommand: (data: ItemData) -> (),
	StickerPrinterActivate: (egg_name: string) -> (),
	StickerStackActivate: (sticker: Types.StickerFile | "Tickets") -> (),
	StickerDiscard: (sticker: Types.StickerFile, flag: boolean) -> (),
	PlayerSettingsEvent: (setting: string, value: boolean) -> (),
	PlanterModelCollect: (actor_id: number | string) -> (),
	NectarCondenser: (nectar: string) -> (),
	ClientAcceptAmulet: (group: string, amulet_type: string, description: string) -> (),
	ClientRejectAmulet: (group: string, amulet_type: string) -> (),
	CompleteQuest: (name: string) -> (),
	CompleteQuestFromPool: (pool: string) -> (),
	GiveQuest: (name: string) -> (),
	GiveQuestFromPool: (pool: string) -> (),
	RoboBearQuestSelect: (option: number) -> (),
	RoboBearBeeSelect: (option: number) -> (),
	RoboBearUpgradeSelect: (option: number) -> (),
	RoboBearReroll: () -> (),
	RoboBearRoundStart: () -> (),
	RoboBearRoundEnd: (quit: boolean) -> (),
	RoboBearClaimRewards: () -> (),
	SelectNPCOption: (tag: string) -> (),

	-- RemoteFunctions
	ItemPackageEvent: (action: string, data: EquipData | PurchaseData) -> boolean,
}
