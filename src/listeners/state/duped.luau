const Types = require("@s/types")

export type DupedSpawnData = {
	read ID: number,
	read Pos: Vector3,
	read Icon: string,
	read EndTime: number,
}

export type DupedBucket = {
	[number]: DupedToken?,
}

export type DupedToken = {
	read Bucket: DupedBucket,
	read Position: Vector3,
	read Icon: string,
	read IconId: string?,
	read Start: number,
	read End: number,

	ChargeStart: number?,
	Field: string?,
}

export type DupedState = {
	DupedIdMap: DupedBucket,
	DupedTokens: DupedBucket,
	DupedBear: DupedBucket,
	DupedSmiley: DupedBucket,
}

return function(items: Types.ItemsState)
	items.DupedIdMap = {}
	items.DupedTokens = {}
	items.DupedBear = {}
	items.DupedSmiley = {}
end
