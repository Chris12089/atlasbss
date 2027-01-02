const PollenBomb = require("@s/services").ReplicatedStorage.Collectibles.PollenBomb

const icons: { read { read Name: string, read Icon: string } } = {
	{ Name = "Inspire", Icon = "rbxassetid://2000457501" },
	{ Name = "Glob", Icon = "rbxassetid://177997841" },

	{ Name = "Red Boost", Icon = "rbxassetid://1442859163" },
	{ Name = "Blue Boost", Icon = "rbxassetid://1442863423" },
	{ Name = "White Boost", Icon = "http://www.roblox.com/asset/?id=3877732821" },

	{ Name = "Buzz Bomb", Icon = "rbxassetid://1442725244" },
	{ Name = "Buzz Bomb+", Icon = PollenBomb.IconPlus.Texture },
	{ Name = "Red Bomb", Icon = "" }, --todo
	{ Name = "Red Bomb+", Icon = "" },
	{ Name = "Blue Bomb", Icon = "" },
	{ Name = "Blue Bomb+", Icon = "" },

	{ Name = "Focus", Icon = "rbxassetid://1629649299" },
	{ Name = "Rage", Icon = "rbxassetid://1442700745" },
	{ Name = "Honey Gift", Icon = "rbxassetid://1472135114" },

	{ Name = "SnowFlake", Icon = "rbxassetid://6087969886" },
	{ Name = "Treats", Icon = "rbxassetid://2028574353" },
}

return icons
