--quest MonsterType, config id
const Settings: { [string]: string? } = {
	Ladybug = "ladybug",
	["Rhino Beetle"] = "beetle",
	Spider = "spider",
	Mantis = "mantis",
	Scorpion = "scorpion",
	Werewolf = "werewolf",
}

--field, spawner name, config id
const Spawners: { [string]: { [string]: string } } = {
	["Mushroom Field"] = { MushroomBush = "ladybug" },
	["Clover Field"] = { ["Ladybug Bush"] = "ladybug", ["Rhino Bush"] = "beetle" },
	["Strawberry Field"] = { ["Ladybug Bush 2"] = "ladybug", ["Ladybug Bush 3"] = "ladybug" },
	["Blue Flower Field"] = { ["Rhino Cave 1"] = "beetle" },
	["Bamboo Field"] = { ["Rhino Cave 2"] = "beetle", ["Rhino Cave 3"] = "beetle" },
	["Pineapple Patch"] = { PineappleBeetle = "beetle", PineappleMantis1 = "mantis" },
	["Pine Tree Forest"] = { ForestMantis1 = "mantis", ForestMantis2 = "mantis" },
	["Spider Field"] = { ["Spider Cave"] = "spider" },
	["Rose Field"] = { RoseBush = "scorpion", RoseBush2 = "scorpion" },
	["Cactus Field"] = { WerewolfCave = "werewolf" },
}

return {
	Settings = Settings,
	Spawners = Spawners,
}
