const Types = require("@s/types")

export type TokenSpawnData = {
	read ID: number,
	read Pos: Vector3,
	read Dur: number?,
	read SpawnTime: number?,
	read Icon: string?,
	read Rainbow: boolean?,
}

export type TokenCollectData = {
	read ID: number,
}

export type BuffToken = {
	read Pos: Vector3,
	read Name: string,
}
export type Token = {
	read End: number,
	read Honey: boolean?,
	read Bucket1: TokenBucket,
	read Bucket2: TokenBucket?,
	read Bucket3: TokenBucket?,
	RetryAfter: number?,
	Attempts: number?,
}
export type TokenBucket = { [number]: Vector3? } | { [number]: BuffToken? }

export type PetalData = {
	read End: number,
	read Color: string?,
}

export type FieldBucket = {
	read Token: { [number]: Vector3? },
	read PriorityToken: { [number]: Vector3? },
	read PriorityTokenLoot: { [number]: Vector3? },
	read TreatToken: { [number]: Vector3? },
	read TokenLink: { [number]: Vector3? },

	read BuffToken: { [number]: BuffToken? },
	read Petal: { [Vector3]: PetalData? },
}

export type TokensState = {
	TokensIdMap: { [number]: Token? },
	Field: { [string]: FieldBucket? },
	Rare: { [number]: Vector3? },
}

const function create_field_bucket(): FieldBucket
	return {
		Token = {},
		PriorityToken = {},
		PriorityTokenLoot = {},
		TreatToken = {},
		TokenLink = {},

		BuffToken = {},
		Petal = {},
	}
end

return function(items: Types.ItemsState)
	const fields = { None = create_field_bucket() }
	for _, field in workspace.FlowerZones:GetChildren() do
		fields[field.Name] = create_field_bucket()
	end

	items.Field = fields
	items.TokensIdMap = {}
	items.Rare = {}
end
