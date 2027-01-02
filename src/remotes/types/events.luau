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
	Category: "Accessory" | "Collector" | "Eggs",
	Amount: number?,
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
	WindShrineDonation: (item: string, amount: number) -> (),
	ItemPackageEvent: (action: string, data: EquipData) -> boolean,
	RetrievePlayerStat: (path: { string }) -> unknown,
	GetBondToLevel: (x: number, y: number, item: string) -> (number?, number?),
	ConstructHiveCellFromEgg: (
		x: number,
		y: number,
		item: string,
		amount: number,
		until_gifted: boolean
	) -> (number?, boolean?, Types.Honeycomb?),
}
