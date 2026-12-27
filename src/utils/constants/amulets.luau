export type Group = {
	Key: string,
	Title: string,
	Group: string,
	Master: string,
	Keep: string?,
}

export type Stat = {
	Name: string,
	Type: string,
	Color: string?,
	Tag: string?,
	Zone: string?,
	Absolute: boolean?,
	Groups: { string }?,
}

const Groups: { Group } = {
	{ Key = "star", Title = "Star", Group = "Star", Master = "star_amulet" },
	{ Key = "kb", Title = "King Beetle", Group = "King Beetle", Master = "amulet_kb", Keep = "amulet_kb_old" },
	{ Key = "snail", Title = "Shell", Group = "Shell", Master = "amulet_snail", Keep = "amulet_snail_old" },
	{ Key = "ant", Title = "Ant", Group = "Ant", Master = "amulet_ant", Keep = "amulet_ant_old" },
	{ Key = "cog", Title = "Cog", Group = "Cog", Master = "amulet_cog", Keep = "amulet_cog_old" },
}

const Stats: { Stat } = {
	{ Name = "Pollen", Type = "PollenBonus", Groups = { "star", "snail", "ant", "cog" } },
	{ Name = "White Pollen", Type = "PollenBonus", Color = "White", Groups = { "star", "snail", "ant", "cog" } },
	{ Name = "Red Pollen", Type = "PollenBonus", Color = "Red", Groups = { "star", "ant", "cog" } },
	{ Name = "Blue Pollen", Type = "PollenBonus", Color = "Blue", Groups = { "star", "ant", "cog" } },
	{ Name = "Bee Gather Pollen", Type = "PollenBonus", Tag = "Bee Gather", Groups = { "star", "cog" } },
	{ Name = "Pollen From Tools", Type = "PollenBonus", Tag = "Tool", Groups = { "snail" } },
	{ Name = "Pollen From Bubbles", Type = "PollenBonus", Tag = "Bubble", Groups = { "cog" } },
	{ Name = "Pollen From Flames", Type = "PollenBonus", Tag = "Flame", Groups = { "cog" } },
	{ Name = "Pollen From Marks", Type = "PollenBonus", Tag = "Mark Ability", Groups = { "cog" } },
	{ Name = "Pollen From Event Bees", Type = "PollenBonus", Tag = "Event Bee", Groups = { "cog" } },
	{ Name = "Mushroom Field Pollen", Type = "PollenBonus", Zone = "Mushroom Field", Groups = { "kb" } },
	{ Name = "Blue Flower Field Pollen", Type = "PollenBonus", Zone = "Blue Flower Field", Groups = { "kb" } },
	{ Name = "Clover Field Pollen", Type = "PollenBonus", Zone = "Clover Field", Groups = { "kb", "snail" } },
	{ Name = "Strawberry Field Pollen", Type = "PollenBonus", Zone = "Strawberry Field", Groups = { "kb" } },
	{ Name = "Bamboo Field Pollen", Type = "PollenBonus", Zone = "Bamboo Field", Groups = { "kb" } },
	{ Name = "Stump Field Pollen", Type = "PollenBonus", Zone = "Stump Field", Groups = { "snail" } },
	{ Name = "Cactus Field Pollen", Type = "PollenBonus", Zone = "Cactus Field", Groups = { "snail" } },
	{ Name = "Pineapple Patch Pollen", Type = "PollenBonus", Zone = "Pineapple Patch", Groups = { "snail" } },
	{ Name = "Pumpkin Patch Pollen", Type = "PollenBonus", Zone = "Pumpkin Patch", Groups = { "snail" } },
	{ Name = "Dandelion Field Pollen", Type = "PollenBonus", Zone = "Dandelion Field", Groups = { "snail" } },
	{ Name = "Spider Field Pollen", Type = "PollenBonus", Zone = "Spider Field", Groups = { "snail" } },
	{ Name = "Sunflower Field Pollen", Type = "PollenBonus", Zone = "Sunflower Field", Groups = { "snail" } },
	{ Name = "Bee Ability Rate", Type = "BeeAbilityRate", Groups = { "star" } },
	{ Name = "Critical Chance", Type = "CriticalChance", Groups = { "star", "ant" } },
	{ Name = "Critical Power", Type = "CriticalPower", Groups = { "ant" } },
	{ Name = "Super-Crit Power", Type = "SuperCritPower", Groups = { "cog" } },
	{ Name = "Convert Rate", Type = "BaseProductionRate", Groups = { "star", "kb", "ant" } },
	{ Name = "Convert Amount", Type = "BaseConversionRate", Absolute = true, Groups = { "snail" } },
	{ Name = "Instant Conversion", Type = "PollenConversion", Groups = { "star" } },
	{ Name = "Instant White Conversion", Type = "PollenConversion", Color = "White", Groups = { "cog" } },
	{ Name = "Instant Red Conversion", Type = "PollenConversion", Color = "Red", Groups = { "cog" } },
	{ Name = "Instant Blue Conversion", Type = "PollenConversion", Color = "Blue", Groups = { "cog" } },
	{ Name = "Player Movespeed", Type = "PlayerMovespeed", Groups = { "ant" } },
	{ Name = "Capacity", Type = "ContainerSpaceMultiplier", Groups = { "star" } },
	{ Name = "Capacity (flat)", Type = "ContainerSpace", Absolute = true, Groups = { "cog" } },
	{ Name = "Bee Attack", Type = "BeeAttack", Absolute = true, Groups = { "kb", "ant", "cog" } },
	{ Name = "Red Bee Attack", Type = "BeeAttack", Color = "Red", Absolute = true, Groups = { "kb" } },
	{ Name = "Blue Bee Attack", Type = "BeeAttack", Color = "Blue", Absolute = true, Groups = { "kb" } },
	{ Name = "Bee Attack (percent)", Type = "BeeAttackMultiplier", Groups = { "cog" } },
	{ Name = "Goo", Type = "GooAmount", Groups = { "snail" } },
	{ Name = "Goo Conversion", Type = "GooConversion", Groups = { "snail" } },
	{ Name = "Damage Reduction", Type = "DamageReduction", Groups = { "snail" } },
	{ Name = "Honey From Tokens", Type = "HoneyFromTokens", Groups = { "snail", "cog" } },
	{ Name = "Nectar", Type = "NectarMultiplier", Groups = { "cog" } },
	{ Name = "Ability Token Lifespan", Type = "AbilityTokenLifespan", Groups = { "cog" } },
	{ Name = "Bond From Battle", Type = "BattleBondMultiplier", Groups = { "snail" } },
}

const Passives = { "Guiding Star", "Pop Star", "Star Shower", "Gummy Star", "Scorching Star", "Star Saw" }

const function StatID(name: string): string
	const slug = name:lower():gsub("[^%w]+", "_"):gsub("^_", ""):gsub("_$", "")
	return slug
end

const function StatsFor(key: string): { Stat }
	const result = {}
	for _, stat in Stats do
		if not stat.Groups or table.find(stat.Groups, key) then
			table.insert(result, stat)
		end
	end
	return result
end

const function StatLimit(stat: Stat): (number, number)
	if stat.Name == "Capacity (flat)" then
		return 1000000, 1000
	elseif stat.Name == "Convert Amount" then
		return 1000, 1
	elseif stat.Type == "BeeAttack" then
		return 10, 1
	end
	return 100, 1
end

return {
	Groups = Groups,
	Stats = Stats,
	Passives = Passives,
	StatID = StatID,
	StatsFor = StatsFor,
	StatLimit = StatLimit,
}
