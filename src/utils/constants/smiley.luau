type Condition = {
	read title: string,
	read value: string,
	read min: number?,
	read max: number?,
	read default: number?,
}

const Conditions: { read [number]: Condition } = {
	{ title = "Bear morph", value = "morph" },
	{ title = "Baby love", value = "love" },
	{ title = "Melody", value = "melody" },
	{ title = "Scorching star aura", value = "scorching", min = 1, max = 250, default = 100 },
	{ title = "Inspire", value = "inspire", max = 10 },
	{ title = "Focus", value = "focus", max = 13 },
	{ title = "Haste", value = "haste", max = 12 },
	{ title = "Red boost", value = "red", max = 16 },
	{ title = "Blue boost", value = "blue", max = 15 },
	{ title = "White boost", value = "white", max = 14 },
	{ title = "Duped tokens in field", value = "duped", max = 10 },
	{ title = "Honey marks", value = "honey_marks", max = 5 },
	{ title = "Pollen marks", value = "pollen_marks", max = 5 },
	{ title = "Precise marks", value = "precise_marks", max = 3 },
	{ title = "Festive mark", value = "festive_mark" },
}

return Conditions
