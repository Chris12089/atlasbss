const Types = require("@s/types")

export type PlanterItemSource = {
	read Planter: Types.PlanterTypeName?,
	read Fields: { string }?,
}

--best source first
const items: { [string]: { PlanterItemSource }? } = {
	Gumdrops = {
		{ Planter = "Candy", Fields = { "Blue Flower Field", "Strawberry Field", "Pineapple Patch" } },
		{ Planter = "Plenty" },
		{ Planter = "Candy" },
		{ Fields = { "Stump Field" } },
	},
	Blueberry = {
		{ Fields = { "Blue Flower Field", "Bamboo Field", "Stump Field", "Pine Tree Forest" } },
	},
	Strawberry = {
		{ Fields = { "Mushroom Field", "Strawberry Field", "Rose Field", "Pepper Patch" } },
	},
	Pineapple = {
		{ Fields = { "Pineapple Patch" } },
	},
	SunflowerSeed = {
		{ Planter = "Tacky" },
		{ Fields = { "Sunflower Field" } },
	},
	Honeysuckle = {
		{ Planter = "Blue Clay" },
		{ Fields = { "Sunflower Field", "Blue Flower Field", "Rose Field" } },
	},
	Stinger = {
		{ Planter = "Heat-Treated", Fields = { "Cactus Field" } },
		{ Fields = { "Cactus Field", "Rose Field" } },
	},
	Whirligig = {
		{ Fields = { "Pine Tree Forest" } },
	},
	["Micro-Converter"] = {
		{ Planter = "Plenty" },
		{ Planter = "Blue Clay", Fields = { "Spider Field" } },
	},
	JellyBeans = {
		{ Planter = "Plenty" },
		{ Planter = "Petal" },
		{ Planter = "Candy" },
	},
	BlueExtract = {
		{ Planter = "Hydroponic" },
	},
	RedExtract = {
		{ Planter = "Heat-Treated" },
		{ Planter = "Red Clay" },
	},
	Glue = {
		{ Planter = "Candy", Fields = { "Stump Field" } },
	},
	Oil = {
		{ Planter = "Hydroponic", Fields = { "Sunflower Field" } },
		{ Planter = "Hydroponic" },
		{ Fields = { "Sunflower Field" } },
	},
	Enzymes = {
		{ Planter = "Heat-Treated", Fields = { "Pineapple Patch" } },
		{ Planter = "Heat-Treated" },
		{ Fields = { "Pineapple Patch" } },
	},
	Neonberry = {
		{ Planter = "Plenty" },
		{ Planter = "Pesticide" },
	},
}

return items
