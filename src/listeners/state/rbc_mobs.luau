const Types = require("@s/types")
export type Entity = EntityData & {
	read ID: number,
	read Alive: boolean?,
	read Pos: Vector3?,
	read Part: BasePart?,
}

export type EntityData = {
	read TypeName: string,
	read ClientParams: {
		read Gold: boolean?,
		read Party: boolean?,
	}?,
}

export type RbcMobsBucket = { [number]: Entity? }

export type RbcMobsState = {
	RbcMobsIdToBucket: { [number]: RbcMobsBucket? },
	GoldCog: RbcMobsBucket,

	Cog: RbcMobsBucket,
	CogTurret: RbcMobsBucket,
	Mech: RbcMobsBucket,
	MegaMech: RbcMobsBucket,

	PartyCog: RbcMobsBucket,
	PartyCogTurret: RbcMobsBucket,
	PartyMech: RbcMobsBucket,
	PartyMegaMech: RbcMobsBucket,
}

const function weak_values(): { [any]: any? }
	return setmetatable({}, { __mode = "v" }) :: any
end

return function(items: Types.ItemsState)
	items.RbcMobsIdToBucket = weak_values()
	items.GoldCog = weak_values()

	items.Cog = weak_values()
	items.CogTurret = weak_values()
	items.Mech = weak_values()
	items.MegaMech = weak_values()

	items.PartyCog = weak_values()
	items.PartyCogTurret = weak_values()
	items.PartyMech = weak_values()
	items.PartyMegaMech = weak_values()
end
