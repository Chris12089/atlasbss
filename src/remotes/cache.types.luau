export type CacheNumberMap = { [string]: number? }
export type CacheNumberMaps = { [string]: CacheNumberMap? }

export type HiveBalloonData = {
	Pollen: number,
	LastDecayUpdate: number,
	PollenReached: number,
}

export type AbilityData = {
	StartTime: number,
	UseTime: number,
	OnCooldown: boolean,
	TriggerValues: { number },
}

export type PlanterName =
	"Paper Planter"
	| "Ticket Planter"
	| "Sticker Planter"
	| "Festive Planter"
	| "Plastic Planter"
	| "Candy Planter"
	| "Red Clay Planter"
	| "Blue Clay Planter"
	| "Tacky Planter"
	| "Pesticide Planter"
	| "Petal Planter"
	| "Heat-Treated Planter"
	| "Hydroponic Planter"
	| "The Planter Of Plenty"

export type PlanterData = {
	ActorID: number | string,
	Active: boolean?,
	Collected: boolean?,
	Collecting: unknown?,
	Type: string,
	Pos: Vector3?,
	Field: string?,
	GrowthPercent: number?,
	FieldDeg: number?,
	Puffshroom: boolean?,
	Smoking: boolean?,
	BulbPart: BasePart?,
	IsMine: boolean?,
}

export type PlanterType = {
	read DisplayName: string,
	read MaxGrowth: number?,
	read Reusable: boolean?,
	read NectarMultipliers: { [string]: number? }?,
}

export type StickerFile = { [any]: any }

export type AmuletMod = {
	Type: string,
	Op: string?,
	Value: number?,
	Params: { [string]: any }?,
}

export type AmuletData = {
	Type: string,
	Mods: { AmuletMod },
	Category: string?,
}

export type RBCQuestTask = {
	Type: string,
	Zone: string?,
	Color: string?,
	Tag: string?,
	MonsterType: string?,
	Amount: number?,
	StartValue: number?,
	AtHive: boolean?,
}

export type RBCQuest = {
	Tasks: { RBCQuestTask },
	Reward: number?,
	Tag: string?,
}

export type RBCChallenge = {
	Round: number,
	RoundState: string?,
	QuestRerolls: number?,
	RoundBeeRerolls: number?,
	RoundUpgradeRerolls: number?,
	ActiveQuest: RBCQuest?,
	ActiveUpgradeOptions: { [number]: any }?,
	ActiveUpgrades: { [number]: { [number]: any } }?,
	ActiveBees: { [string]: { [string]: boolean? } }?,
}

export type BeeFile = {
	Type: string,
	Lvl: number?,
	Traits: { string }?,
	Gifted: boolean?,
}

export type ClientStatCache = {
	RoboChallenges: { ActiveChallenge: RBCChallenge?, HighestRound: number? }?,
	Amulets: { [string]: AmuletData? }?,
	Honey: number?,
	Honeycomb: { [string]: { [string]: BeeFile? }? }?,
	BlenderState: { Recipe: string, Count: number, StartTime: number? }?,
	WindShrine: { Donations: CacheNumberMap? }?,
	Totals: { Bundles: CacheNumberMap?, Purchases: { Eggs: CacheNumberMap? }?, EggUses: CacheNumberMap? }?,
	Abilities: { [string]: AbilityData? },
	Accessories: { string },
	Collectors: { string },
	Eggs: CacheNumberMap,
	EquippedParachute: string?,
	EquippedSprinkler: string,
	Groups: { number },
	Parachutes: { string }?,
	HiveBalloon: HiveBalloonData?,
	MonsterTimes: CacheNumberMap,
	PlayerActiveTimes: CacheNumberMap,
	Quests: {
		Active: { { Name: string, StartValues: { number } } },
		Completed: { string },
		PoolTimers: CacheNumberMap,
		PoolLastQuests: { [string]: string? },
	},
	Settings: {
		PlayerActivesBar: { string }?,
		RollToGifted: boolean?,
		RollToLegendary: boolean?,
		RollToMythic: boolean?,
		RollToMutation: boolean?,
		RollToBeeType: unknown?,
		RollToRarity: unknown?,
		RollToMutationType: unknown?,
		MusicMuted: boolean?,
		PollenPopUps: boolean?,
		PollenTextLarge: boolean?,
		Hotkeys: boolean?,
		MConvHotkey: boolean?,
		TRequests: boolean?,
		HideGlitchFX: boolean?,
		HideOtherBees: boolean?,
		HoneysuckleOn: boolean?,
		HideAds: boolean?,
	},
	Stickers: {
		BookSize: number,
		Book: { [number]: { number }? },
		Inbox: { [number]: { number }? },

		SpreadID: number,
		SpreadEpoch: number,

		Stack: {
			IDs: { number },
			LastAddTime: number,
			LastActivateTime: number,
		},
	},
	SystemTimes: CacheNumberMap,
	ToyTimes: CacheNumberMap,
	ToyPlaytimes: CacheNumberMap?,
}
