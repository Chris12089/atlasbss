type Token = {
	read Name: string,
	read Icon: string,
	read Default: boolean?,

	read Color: Color3?,
	read IconColor: Color3?,
	read DisplayIcon: string?,
}

const icons: { Token } = {
	{
		Name = "Inspire",
		Icon = "2000457501",
		Default = true,
		Color = Color3.fromRGB(95, 76, 98),
		IconColor = Color3.fromRGB(252, 253, 10),
	},
	{
		Name = "Scratch",
		Icon = "1104415222",
		Default = true,
		Color = Color3.fromRGB(0, 0, 0),
		IconColor = Color3.fromRGB(249, 157, 39),
	},
	{ Name = "Festive Mark", Icon = "6077288982", Default = true, Color = Color3.fromRGB(232, 68, 71) },

	{ Name = "Blue Boost", Icon = "1442863423", Color = Color3.fromRGB(144, 255, 142) },
	{ Name = "Red Boost", Icon = "1442859163", Color = Color3.fromRGB(144, 255, 142) },
	{ Name = "Haste", Icon = "65867881", Color = Color3.fromRGB(240, 240, 240) },
	{ Name = "Focus", Icon = "1629649299", Color = Color3.fromRGB(34, 255, 6), IconColor = Color3.fromRGB(20, 20, 20) },
	{
		Name = "Melody",
		Icon = "253828517",
		Color = Color3.fromRGB(240, 240, 240),
		IconColor = Color3.fromRGB(20, 20, 20),
	},
	{ Name = "Baby Love", Icon = "1472256444", Color = Color3.fromRGB(141, 228, 243) },
	{
		Name = "Inflate Balloon",
		Icon = "8083436978",
		Color = Color3.fromRGB(250, 253, 56),
		IconColor = Color3.fromRGB(35, 75, 255),
	},
	{ Name = "Surprise Party", Icon = "8083943936", Color = Color3.fromRGB(250, 253, 56) },
	{ Name = "Fuzz Bombs", Icon = "4889322534", Color = Color3.fromRGB(171, 129, 99) },
	{ Name = "Pollen Haze", Icon = "4889470194", Color = Color3.fromRGB(139, 180, 120) },
	{ Name = "Target Practice", Icon = "8173559749", Color = Color3.fromRGB(123, 61, 159) },
	{
		Name = "Flame Fuel",
		Icon = "4528208186",
		Color = Color3.fromRGB(183, 42, 24),
		IconColor = Color3.fromRGB(20, 20, 20),
	},
	{
		Name = "Summon Frog",
		Icon = "4528414666",
		Color = Color3.fromRGB(79, 217, 168),
		IconColor = Color3.fromRGB(61, 110, 63),
	},
	{ Name = "Pollen Mark", Icon = "2499540966", Color = Color3.fromRGB(250, 250, 250) },
	{ Name = "Honey Mark", Icon = "2499514197", Color = Color3.fromRGB(250, 250, 250) },
	{ Name = "Mark Surge", Icon = "4528379338", Color = Color3.fromRGB(145, 149, 159) },
	{ Name = "Festive Gift", Icon = "1874564120", DisplayIcon = "2652424740", Color = Color3.fromRGB(100, 3, 1) },
	{
		Name = "Inferno",
		Icon = "4519549299",
		Color = Color3.fromRGB(183, 42, 24),
		IconColor = Color3.fromRGB(255, 219, 12),
	},
	{ Name = "Triangulate", Icon = "4519523935", Color = Color3.fromRGB(183, 188, 200) },
	{ Name = "Tornado", Icon = "3582519526", Color = Color3.fromRGB(159, 177, 197) },
}

return icons
