export type CacheNumberMap = { [string]: number? }
export type CacheNumberMaps = { [string]: CacheNumberMap? }

export type CacheTotals = {
	GBCRem: number?,
}

export type HiveBalloonData = {
	Pollen: number,
	LastDecayUpdate: number,
	PollenReached: number,
}

export type BlenderOrder = {
	Recipe: string,
	Count: number,
}

export type BlenderState = BlenderOrder & {
	StartTime: number,
}

export type AbilityData = {
	StartTime: number,
	UseTime: number,
	OnCooldown: boolean,
	TriggerValues: { number },
}

export type ClientStatCache = {
	Abilities: { [string]: AbilityData? },
	Accessories: { string },
	BlenderState: BlenderState?,
	Collectors: { string },
	Eggs: CacheNumberMap,
	EquippedParachute: string,
	EquippedSprinkler: string,
	Groups: { number },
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
	Totals: CacheTotals,
	SystemTimes: CacheNumberMap,
	ToyTimes: CacheNumberMap,
	ToyPlaytimes: CacheNumberMap?,
	WindShrine: { WindyFavor: number? }?,
}
