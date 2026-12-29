const ReplicatedStorage = require("@s/services").ReplicatedStorage
const StateConfig = require("@s/core/config").State
const Hooks = require("@s/listeners/state").List

const WaxTypes = require(ReplicatedStorage.WaxTypes) :: any
const BeeStatMods = require(ReplicatedStorage.BeeStats.BeeStatMods) :: any
const StatModifiers = require(ReplicatedStorage.StatModifiers) :: any
const update = (require(ReplicatedStorage.Gui.BeequipMenus.BeequipInspector) :: any).UpdateWaxWindow

--a successful wax is saved with a random number from 1 to this, together with the seed it decides the upgrades
const ROLLS = 32

local build: ((...any) -> ...any)?
for _, value in debug.getupvalues(update) do
	if type(value) == "function" and debug.info(value, "n") == "buildWaxButton" then
		build = value
	end
end

local original_update: (...any) -> ...any
local original_build: (...any) -> ...any

local beequip: any
local shown: string?

--- Total upgrades from waxes and how the game words them, by stat
const function get_upgrades(file: any): { [string]: { Amount: number, Describe: (number) -> string } }
	const upgrades = {}
	const stats, bonuses, abilities = file:GenerateModifiers()

	for _, stat in stats or {} do
		if stat.FromUpgrade then
			const kind = BeeStatMods.GetType(stat.Stat)
			upgrades[stat.Stat] = {
				Amount = stat.FromUpgrade,
				Describe = function(amount)
					return (kind.Desc({ Stat = stat.Stat, Value = if kind.Op == "Mul" then amount + 1 else amount }))
				end,
			}
		end
	end

	for _, bonus in bonuses or {} do
		if bonus.FromUpgrade then
			const function describe(amount: number): string
				const data = { Type = bonus.Type, Op = bonus.Op, Params = bonus.Params, Value = amount }
				return `[Hive Bonus] {(StatModifiers.Description(data))}`
			end

			--the same bonus can be there for several colors or fields
			upgrades[describe(1)] = { Amount = bonus.FromUpgrade, Describe = describe }
		end
	end

	for _, ability in abilities or {} do
		if ability[2] then
			upgrades[`ability {ability[1]}`] = {
				Amount = 1,
				Describe = function()
					return `+Ability: {ability[1]}`
				end,
			}
		end
	end

	return upgrades
end

const function predict(file: any, wax: any): string
	const before = get_upgrades(file)
	const results = {}
	const list = {}

	for roll = 1, ROLLS do
		const copy = file:Clone()
		copy:AppendWaxHistory({ wax.ID, true, roll })

		for key, upgrade in get_upgrades(copy) do
			const old = before[key]
			const amount = upgrade.Amount - (if old then old.Amount else 0)
			if amount < 1e-6 then
				continue
			end

			local result = results[key]
			if not result then
				result = { Key = key, Count = 0, Min = amount, Max = amount, Describe = upgrade.Describe }
				results[key] = result
				table.insert(list, result)
			end

			result.Count += 1
			result.Min = math.min(result.Min, amount)
			result.Max = math.max(result.Max, amount)
		end
	end

	table.sort(list, function(a, b)
		if a.Count == b.Count then
			return a.Key < b.Key
		end
		return a.Count > b.Count
	end)

	const lines = { "If it works:" }
	for _, result in list do
		const min, max = result.Describe(result.Min), result.Describe(result.Max)
		const text = if min == max then min else `{min} up to {max}`
		table.insert(lines, `{math.round(result.Count / ROLLS * 100)}%: {text}`)
	end

	if #list == 0 then
		table.insert(lines, "No upgrades")
	end

	return table.concat(lines, "\n")
end

const function on_update(inspector: any): ...any
	const target = inspector:GetWaxTarget()
	beequip = if target then target.Beequip else nil

	const key = if beequip then `{beequip:GetSeed()} {beequip:GetWaxUseCount()}` else nil
	if key ~= shown then
		shown = key
		--the game only rebuilds the buttons when the wax amounts change
		inspector.WaxWindowShown = nil
	end

	return original_update(inspector)
end

const function on_build(name: string, def: any, count: number, blocked: string?): ...any
	const wax = WaxTypes.Get((string.gsub(name, "Wax$", "")))

	if beequip and not blocked and wax and wax.Upgrades then
		const success, text = pcall(predict, beequip, wax)
		if success then
			--the button only uses these for its tooltip
			def = { DisplayName = def.DisplayName, Description = `{def.Description}\n{text}` }
		end
	end

	return original_build(name, def, count, blocked)
end

return function()
	if not build then
		return
	end

	const hooked = isfunctionhooked(update)

	if not StateConfig.bq_wax_predictor then
		if hooked then
			for _, func in { update, build } do
				restorefunction(func)
				Hooks[func] = nil
			end
			beequip = nil
			shown = nil
		end
	elseif not hooked then
		original_update = hookfunction(update, newcclosure(on_update))
		original_build = hookfunction(build, newcclosure(on_build))
		Hooks[update] = true
		Hooks[build] = true
	end
end
