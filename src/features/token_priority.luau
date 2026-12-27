type Config = {
	read priority: { [string]: boolean? }?,
	read priority_loot: { [string]: boolean? }?,
	read ignore_honey_tokens: boolean?,
}

const ICONS: { [string]: string } = {
	["1629649299"] = "Focus",
	["1472256444"] = "Baby Love",
	["4097473201"] = "Dark Heat",
	["253828517"] = "Melody",
	["4528208186"] = "Flame Fuel",
	["8173559749"] = "Precision",
	["1442859163"] = "Red Boost",
	["1442863423"] = "Blue Boost",
	["1629547638"] = "Token Link",
	["1472135114"] = "Honey",
	["2028574353"] = "Honey",
}

const OPTIONS = {
	"Focus",
	"Baby Love",
	"Dark Heat",
	"Melody",
	"Flame Fuel",
	"Precision",
	"Red Boost",
	"Blue Boost",
	"Token Link",
	"Honey",
	"Rainbow Tokens",
	"Other Tokens",
}

const function category(icon: string, rainbow: boolean?): string
	if rainbow then
		return "Rainbow Tokens"
	end
	const id = icon:match("%d+")
	return if id and ICONS[id] then ICONS[id] else "Other Tokens"
end

const function selected(config: Config, name: string, loot: boolean?): boolean
	const list = if loot then config.priority_loot else config.priority
	return if list then list[name] == true else false
end

const function honey(icon: string): boolean
	return category(icon) == "Honey"
end

return { Options = OPTIONS, Category = category, Selected = selected, Honey = honey }
