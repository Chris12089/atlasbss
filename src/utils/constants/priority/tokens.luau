type Token = {
	read Name: string,
	read Icon: string,
	read Default: boolean?,

	read Color: Color3?,
	read IconColor: Color3?,
	read DisplayIcon: string?,
}

const ability: { Token } = {
	{
		Name = "Impale",
		Icon = "2319083910",
		Color = Color3.fromRGB(2, 2, 5),
		IconColor = Color3.fromRGB(152, 211, 255),
	},
	{
		Name = "Fetch",
		Icon = "2319100769",
		Color = Color3.fromRGB(250, 255, 250),
		IconColor = Color3.fromRGB(215, 255, 56),
	},
	{ Name = "Festive Nymph Blessing", Icon = "6299503651", Color = Color3.fromRGB(71, 172, 83) },
	{ Name = "Festive Blessing", Icon = "2652424740", Default = true, Color = Color3.fromRGB(23, 181, 45) },
	{ Name = "Beesmas Cheer", Icon = "2652364563", Default = true, Color = Color3.fromRGB(23, 181, 45) },
}

const loot: { Token } = {
	{ Name = "Ticket", Icon = "1674871631" },
	{ Name = "Cog", Icon = "11804999942" },
	{ Name = "Snowflake", Icon = "6087969886" },
	{ Name = "Gingerbread Bear", Icon = "6077173317" },

	{ Name = "Silver Egg", Icon = "1471848094" },
	{ Name = "Gold Egg", Icon = "1471849394" },
	{ Name = "Diamond Egg", Icon = "1471850677" },
	{ Name = "Mythic Egg", Icon = "4520739302", Default = true },

	{ Name = "Gifted Silver Egg", Icon = "1987253833" },
	{ Name = "Gifted Gold Egg", Icon = "1987255318" },
	{ Name = "Gifted Diamond Egg", Icon = "1987257040", Default = true },
	{ Name = "Gifted Mythic Egg", Icon = "6134473023", Default = true },

	{ Name = "Star Jelly", Icon = "2319943273" },
	{ Name = "Star Treat", Icon = "2028603146", Default = true },

	{ Name = "Hard Wax", Icon = "8277780065" },
	{ Name = "Caustic Wax", Icon = "8277781666" },
	{ Name = "Swirled Wax", Icon = "8277783113" },
	{ Name = "Turpentine", Icon = "8310376128", Default = true },

	{ Name = "Marshmallow Bee", Icon = "3027672238", Default = true },
	{ Name = "Red Extract", Icon = "2495935291" },
	{ Name = "Blue Extract", Icon = "2495936060" },
	{ Name = "Glue", Icon = "2504978518" },
	{ Name = "Oil", Icon = "2545746569" },
	{ Name = "Enzymes", Icon = "2584584968" },
	{ Name = "Glitter", Icon = "2542899798" },
	{ Name = "Magic Bean", Icon = "2529092020" },
	{ Name = "Cloud Vial", Icon = "3030569073" },
	{ Name = "Smooth Dice", Icon = "8054996680" },
}

const treats: { Token } = {
	{ Name = "Sunflower Seed", Icon = "1952682401" },
	{ Name = "Strawberry", Icon = "1952740625" },
	{ Name = "Pineapple", Icon = "1952796032" },
	{ Name = "Blueberry", Icon = "2028453802" },
	{ Name = "Coconut", Icon = "3012679515" },
	{ Name = "Neonberry", Icon = "4483267595" },
	{ Name = "Bitterberry", Icon = "4483236276" },
	{ Name = "Moon Charm", Icon = "2306224708" },
}

return {
	Ability = ability,
	Loot = loot,
	Treats = treats,
}
