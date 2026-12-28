--- Token names a player can prioritise and the icon asset ids they use.
const ICONS: { [string]: number } = {
	["Baby Love"] = 1472256444,
	["Blue Boost"] = 1442863423,
	["Fetch"] = 2319100769,
	["Festive Gift"] = 1874564120,
	["Focus"] = 1629649299,
	["Haste"] = 65867881,
	["Inflate Balloon"] = 8083436978,
	["Inspire"] = 2000457501,
	["Melody"] = 253828517,
	["Red Boost"] = 1442859163,
	["Summon Frog"] = 4528414666,
	["Surprise Party"] = 8083943936,
}

const function Names(): { string }
	const names = {}
	for name in ICONS do
		table.insert(names, name)
	end
	table.sort(names)
	return names
end

const function AssetId(icon: string): number?
	const match = string.match(icon, "%d+")
	return if match then tonumber(match) else nil
end

const function IsPriority(selected: { [string]: boolean? }, id: number?): boolean
	if not id then
		return false
	end

	for name, on in selected do
		if on and ICONS[name] == id then
			return true
		end
	end

	return false
end

return {
	ICONS = ICONS,
	Names = Names,
	AssetId = AssetId,
	IsPriority = IsPriority,
}
