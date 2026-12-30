--!strict
-- Choices of the hive features with no Roblox access.

export type Slot = { X: number, Y: number }
export type Bee = {
	Type: string,
	Lvl: number?,
	Traits: { string }?,
	Mutas: { [string]: number }?,
	Equips: { any }?,
	Radiation: number?,
}

const COLUMNS, ROWS = 5, 10

--- Setting text to the name the game uses in a bee's data.
const MUTATIONS: { [string]: string } = {
	["Ability Rate"] = "AbilityRate",
	["Attack +"] = "AttackAdd",
	["Attack x"] = "AttackMul",
	["Convert Amount +"] = "ConvRateAdd",
	["Convert Amount x"] = "ConvRateMul",
	["Critical Chance"] = "CriticalChance",
	["Energy"] = "Energy",
	["Gather Amount +"] = "GatherAdd",
	["Gather Amount x"] = "GatherMul",
	["Instant Conversion"] = "InstantConversion",
	["Movespeed"] = "Movespeed",
}

--- Slots of a selection with keys like "4,9" (column, row), from the bottom row up. Wrong keys are left out, because a
--- bee cannot be brought back.
const function Slots(selected: { [string]: boolean? }): { Slot }
	const slots: { Slot } = {}

	for key, on in selected do
		const column, row = string.match(key, "^(%d+),(%d+)$")
		const x, y = tonumber(column), tonumber(row)
		if on and x and y and x >= 1 and x <= COLUMNS and y >= 1 and y <= ROWS then
			table.insert(slots, { X = x, Y = y })
		end
	end

	table.sort(slots, function(a, b)
		return if a.Y == b.Y then a.X < b.X else a.Y < b.Y
	end)
	return slots
end

const function IsGifted(bee: Bee): boolean
	return bee.Traits ~= nil and table.find(bee.Traits, "Gifted") ~= nil
end

--- What Royal Jelly may do with a bee: "done" is the wanted bee, "keep" a bee that must not be lost.
--- `ours` is true for a bee that these rolls brought. A gifted mythic needs both switches.
const function Jelly(
	bee: Bee,
	rarity: string?,
	want: string,
	gifted: boolean,
	replace_mythic: boolean,
	replace_gifted: boolean,
	ours: boolean
): "done" | "keep" | "roll"
	if bee.Type == want and (not gifted or IsGifted(bee)) then
		return "done"
	elseif not rarity or rarity == "Event" or bee.Equips and next(bee.Equips) ~= nil then
		return "keep"
	elseif rarity == "Mythic" then
		return if replace_mythic and (replace_gifted or not IsGifted(bee)) then "roll" else "keep"
	end
	return if IsGifted(bee) and not ours and not replace_gifted then "keep" else "roll"
end

--- Why Royal Jelly leaves this bee alone.
const function KeepReason(bee: Bee, rarity: string?, replace_gifted: boolean): string
	if not rarity or rarity == "Event" then
		return "Locked: Event Bees cannot be replaced"
	elseif bee.Equips and next(bee.Equips) ~= nil then
		return "Locked: take its Beequip off first"
	elseif IsGifted(bee) and not replace_gifted then
		return "Locked: turn on Replace Gifted Bees first"
	end
	return "Locked: turn on Replace Mythic Bees first"
end

const function Title(bee: Bee): string
	return (if IsGifted(bee) then "Gifted " else "") .. bee.Type .. (if bee.Lvl then ` Lv{bee.Lvl}` else "")
end

--- The mutations of a bee by the names of the settings, like "Gather Amount +2".
const function Mutations(bee: Bee): { string }
	const list = {}
	for name, key in MUTATIONS do
		const value = if bee.Mutas then bee.Mutas[key] else nil
		if value then
			table.insert(list, name .. " " .. math.round(value * 100) / 100)
		end
	end
	table.sort(list)
	return list
end

--- "2x Hasty Lv19, Fuzzy Lv19"
const function Count(names: { string }): string
	const counts: { [string]: number }, order: { string } = {}, {}
	for _, name in names do
		if not counts[name] then
			table.insert(order, name)
		end
		counts[name] = (counts[name] or 0) + 1
	end
	for i, name in order do
		order[i] = if counts[name] > 1 then `{counts[name]}x {name}` else name
	end
	return table.concat(order, ", ")
end

--- True when the bee has one of the mutations allowed by the setting.
const function HasMutation(bee: Bee, wanted: { [string]: boolean? }): boolean
	for name, key in MUTATIONS do
		if wanted[name] and bee.Mutas and bee.Mutas[key] then
			return true
		end
	end
	return false
end

return {
	Columns = COLUMNS,
	Rows = ROWS,
	Slots = Slots,
	KeepReason = KeepReason,
	Title = Title,
	Mutations = Mutations,
	Count = Count,
	IsGifted = IsGifted,
	Jelly = Jelly,
	HasMutation = HasMutation,
}
