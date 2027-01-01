const Types = require("@s/types")

export type MonsterEventData = {
	read Action: string,
	read MonsterType: string,
	read Amount: number?,
	read KillTime: number?,
	read Spawner: string?,
}

export type MonsterBucket = {
	[Instance]: boolean?,
}

export type ViciousData = {
	read Instance: Model,
	read Field: string,
	read Gifted: boolean,
	read Lvl: number,
	read Root: BasePart,
}

export type AphidData = {
	read Field: string,
	read Root: BasePart,
	Dead: boolean?,
}

export type MonstersState = {
	Mondo: Model?,
	Vicious: ViciousData?,

	CocoCrab: Model?,
	KingBeetle: Model?,
	StumpSnail: Model?,
	TunnelBear: Model?,

	KillTime: { [string]: number },
	Mob: MonsterBucket,

	Aphid: { [Instance]: AphidData? },
	StickBug: MonsterBucket,
	Snowbear: MonsterBucket,
	WindyMob: MonsterBucket,
	Commando: MonsterBucket,
}

return function(items: Types.ItemsState)
	items.KillTime = {}
	items.Mob = {}

	items.Aphid = {}
	items.StickBug = {}
	items.Snowbear = {}
	items.WindyMob = {}
	items.Commando = {}
end
