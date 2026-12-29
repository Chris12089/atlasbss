const Types = require("@s/types")
const StateConfig = require("@s/core/config").State
const GetUpdateEvent = require("@s/core/config").GetUpdateEvent
const Remotes = require("@s/remotes")
const FormatNum = require("@s/utils/format").FormatNum

const LevelBonds = Remotes.LevelBonds

const TREAT_BOND = 10
const TREAT_PRICE = 10000

export type HiveBee = {
	X: number,
	Y: number,
	Level: number,
	Bond: number,
}

local multiplier = 1

const function Refresh(): Types.ClientStatCache
	const honeycomb = Remotes.Event.RetrievePlayerStat({ "Honeycomb" })
	const treats = Remotes.Event.RetrievePlayerStat({ "Eggs", "Treat" })
	const data = Remotes.Cache()

	if type(honeycomb) == "table" then
		data.Honeycomb = honeycomb :: Types.Honeycomb
	end
	if type(treats) == "number" then
		data.Eggs.Treat = treats
	end

	return data
end

const function GetBees(data: Types.ClientStatCache, target: number): { HiveBee }
	const bees: { HiveBee } = {}

	for x, column in data.Honeycomb do
		for y, bee in column do
			const pos_x, pos_y = tonumber(string.sub(x, 2)), tonumber(string.sub(y, 2))

			if pos_x and pos_y and bee.Type and bee.Lvl < target then
				table.insert(bees, { X = pos_x, Y = pos_y, Level = bee.Lvl, Bond = bee.Bond or 0 })
			end
		end
	end

	table.sort(bees, function(a: HiveBee, b: HiveBee)
		return a.Bond < b.Bond
	end)

	return bees
end

const function GetTreats(bee: HiveBee, level: number): number
	return math.max(math.ceil((LevelBonds[level] - bee.Bond) / (TREAT_BOND * multiplier)), 1)
end

const function GetTotalTreats(bees: { HiveBee }, level: number): number
	local total = 0
	for _, bee in bees do
		total += GetTreats(bee, level)
	end
	return total
end

const function UpdateMultiplier(bee: HiveBee)
	const _, bond_multiplier = Remotes.Event.GetBondToLevel(bee.X, bee.Y, "Treat")
	if type(bond_multiplier) == "number" and bond_multiplier > 0 then
		multiplier = bond_multiplier
	end
end

const function UpdateLabel()
	const update = GetUpdateEvent("hive_honey_needed")
	if not update then
		return
	end

	const target = StateConfig.hive_target_lvl
	const data = Refresh()
	const bees = GetBees(data, target)

	if bees[1] then
		UpdateMultiplier(bees[1])
	end

	const missing = math.max(GetTotalTreats(bees, target) - (data.Eggs.Treat or 0), 0)
	update(`Honey Needed: {FormatNum(missing * TREAT_PRICE)}`)
end

return {
	TREAT_PRICE = TREAT_PRICE,

	Refresh = Refresh,
	GetBees = GetBees,
	GetTreats = GetTreats,
	GetTotalTreats = GetTotalTreats,
	UpdateMultiplier = UpdateMultiplier,
	UpdateLabel = UpdateLabel,
}
