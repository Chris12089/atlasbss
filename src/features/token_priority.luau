const Types = require("@s/types")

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

const function category(icon: string?, rainbow: boolean?): string
	if rainbow then
		return "Rainbow Tokens"
	end
	const id = if type(icon) == "string" then icon:match("%d+") else nil
	return if id and ICONS[id] then ICONS[id] else "Other Tokens"
end

const function selected(config: Config, name: string, loot: boolean?): boolean
	const list = if loot then config.priority_loot else config.priority
	return if list then list[name] == true else false
end

const function honey(icon: string?): boolean
	return category(icon) == "Honey"
end

const function buff(icon: string?): string?
	const name = category(icon)
	return if name ~= "Other Tokens"
			and name ~= "Rainbow Tokens"
			and name ~= "Honey"
			and name ~= "Token Link"
		then name
		else nil
end

const function clear(tokens: { [number]: Types.Token? }, id: number?): boolean
	if type(id) ~= "number" or id ~= id or id == math.huge then
		return false
	end
	const token = tokens[id]
	if not token then
		return false
	end
	local removed = false
	for _, bucket in { token.Bucket1, token.Bucket2, token.Bucket3 } do
		if bucket and bucket[id] ~= nil then
			bucket[id] = nil
			removed = true
		end
	end
	tokens[id] = nil
	return removed
end

const function reachable(token: Types.Token?, distance: number, speed: number, now: number): boolean
	if not token or type(token.End) ~= "number" or token.End ~= token.End then
		return false
	end
	if token.End <= now or type(token.RetryAfter) == "number" and now < token.RetryAfter then
		return false
	end
	const remaining = token.End - now
	const approach = math.max(math.sqrt(math.max(distance, 0)) - 2, 0)
	const margin = if approach <= 3 then 0.1 else 0.35
	const walk_speed = if type(speed) == "number" and speed > 0 and speed < math.huge then speed else 16
	return remaining >= approach / walk_speed + margin
end

return {
	Options = OPTIONS,
	Category = category,
	Selected = selected,
	Honey = honey,
	Buff = buff,
	Clear = clear,
	Reachable = reachable,
}
