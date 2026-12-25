--!strict
-- Auto-generated from priv/types_gen/dumps/stat_reqs.json
-- 35 entries

export type StatReqName =
	| "Before Deadline"
	| "Boost Market Is Open"
	| "Bought Robux Deal"
	| "Claimed Hive"
	| "Complete RBC Round"
	| "Completed Quests"
	| "Discover Bees"
	| "Discover Gifted Types"
	| "Donate To Wind Shrine"
	| "During Robo Bear Challenge"
	| "During Robo Bear Challenge Round"
	| "Earn Badges"
	| "Earned Diamond Cog Amulet"
	| "Earned Gold Cog Amulet"
	| "Equip Accessory"
	| "Equip Collector"
	| "Give Presents"
	| "Give Presents 2020"
	| "Has Buff"
	| "Has Event Bee"
	| "Have Bees"
	| "Have Challenge Score"
	| "Have Fewer Bees"
	| "Have Flags"
	| "Have Gifted Types"
	| "Have Items"
	| "Have Ornaments"
	| "Have Pollen"
	| "Impossible"
	| "Join Group"
	| "Quest Is In Progress"
	| "Spawner Cooldown"
	| "System Cooldown"
	| "Talked To NPC"
	| "Use Toy"

export type StatReq = {
	Check: (...any) -> ...any,
	Description: (...any) -> ...any,
	Name: StatReqName,
	ProgressDescription: ((...any) -> ...any)?,
	UnitName: ((...any) -> ...any)?,
}

export type StatReqs = { [StatReqName]: StatReq }
