export type NectarPreset = {
	read Name: string,
	read Minimum: number,
}

--higher priority first
const presets: { [string]: { NectarPreset }? } = {
	Blue = {
		{ Name = "Comforting", Minimum = 18 },
		{ Name = "Motivating", Minimum = 18 },
		{ Name = "Satisfying", Minimum = 18 },
		{ Name = "Refreshing", Minimum = 15 },
		{ Name = "Invigorating", Minimum = 10 },
	},
	Red = {
		{ Name = "Invigorating", Minimum = 18 },
		{ Name = "Refreshing", Minimum = 18 },
		{ Name = "Motivating", Minimum = 18 },
		{ Name = "Satisfying", Minimum = 15 },
		{ Name = "Comforting", Minimum = 10 },
	},
	White = {
		{ Name = "Satisfying", Minimum = 18 },
		{ Name = "Motivating", Minimum = 18 },
		{ Name = "Refreshing", Minimum = 18 },
		{ Name = "Comforting", Minimum = 15 },
		{ Name = "Invigorating", Minimum = 10 },
	},
}

return presets
