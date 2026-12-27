export type Lob = {
	read Name: string,
	read Icon: string,
	read Bomb: string?,
	read Plus: boolean?,
}

const icons: { read Lob } = {
	{ Name = "Inspire", Icon = "rbxassetid://2000457501" },
	{ Name = "Glob", Icon = "rbxassetid://177997841" },

	{ Name = "Red Boost", Icon = "rbxassetid://1442859163" },
	{ Name = "Blue Boost", Icon = "rbxassetid://1442863423" },
	{ Name = "White Boost", Icon = "http://www.roblox.com/asset/?id=3877732821" },

	{ Name = "Buzz Bomb", Icon = "rbxassetid://1442725244", Bomb = "Buzz" },
	{ Name = "Buzz Bomb+", Icon = "rbxassetid://1442725244", Bomb = "Buzz", Plus = true },
	{ Name = "Red Bomb", Icon = "", Bomb = "Red" },
	{ Name = "Red Bomb+", Icon = "", Bomb = "Red", Plus = true },
	{ Name = "Blue Bomb", Icon = "", Bomb = "Blue" },
	{ Name = "Blue Bomb+", Icon = "", Bomb = "Blue", Plus = true },

	{ Name = "Focus", Icon = "rbxassetid://1629649299" },
	{ Name = "Rage", Icon = "rbxassetid://1442700745" },

	{ Name = "SnowFlake", Icon = "rbxassetid://6087969886" },
	{ Name = "Treats", Icon = "rbxassetid://2028574353" },
	{ Name = "Other Lobs", Icon = "" },
}

return icons
