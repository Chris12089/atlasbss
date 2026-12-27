const Types = require("@s/types")
const Config = require("@s/core/config")
const Constants = require("@s/utils/constants/amulets")

export type Generator = {
	Name: string,
	Type: string,
	Gifted: number,
	Cost: number,
	Cooldown: number?,
	Instance: Instance?,
}

const DOUBLE_COST = 490000000000
const TIERS: { [string]: number } = { Bronze = 1, Silver = 2, Gold = 3, Diamond = 4, Supreme = 5 }
local star_pending: number?

const function Tier(name: string): number
	for tier, rank in TIERS do
		if name:find(tier, 1, true) then
			return rank
		end
	end
	return 0
end

const function group_for(name: string): Constants.Group?
	for _, group in Constants.Groups do
		if name:find(group.Group, 1, true) then
			return group
		end
	end
	return nil
end

const function selected(key: string): { string }
	const value = Config.Values[key]
	const result = {}
	if type(value) == "table" then
		for name, enabled in value do
			if enabled then
				table.insert(result, name)
			end
		end
	end
	table.sort(result)
	return result
end

const function stat_value(amulet: Types.AmuletData, name: string): number?
	local stat: Constants.Stat?
	for _, entry in Constants.Stats do
		if entry.Name == name then
			stat = entry
			break
		end
	end
	if not stat then
		return nil
	end
	for _, mod in amulet.Mods do
		if mod.Type ~= stat.Type then
			continue
		end
		const params = mod.Params
		if stat.Color and (not params or params.Color ~= stat.Color) then
			continue
		end
		if stat.Tag and (not params or params.Tag ~= stat.Tag) then
			continue
		end
		if stat.Zone and (not params or params.Zone ~= stat.Zone) then
			continue
		end
		if
			not stat.Color
			and not stat.Tag
			and not stat.Zone
			and params
			and (params.Color or params.Tag or params.Zone or params.Rarity)
		then
			continue
		end
		const value = mod.Value
		if type(value) == "number" then
			if stat.Absolute then
				return value
			end
			return if mod.Op == "Mul" then (value - 1) * 100 else value * 100
		end
	end
	return nil
end

const function passives(amulet: Types.AmuletData): { [string]: boolean? }
	const result = {}
	for _, mod in amulet.Mods do
		if mod.Type == "PlayerAbility" and mod.Params and type(mod.Params.Ability) == "string" then
			result[mod.Params.Ability] = true
		end
	end
	return result
end

const function criteria(group: Constants.Group): ({ string }, { string }, number, boolean)
	const prefix = "amulet_" .. group.Key
	const stats = selected(prefix .. "_stats")
	const abilities = selected(prefix .. "_passives")
	const raw = Config.Values[prefix .. "_min"]
	const minimum = if type(raw) == "number" then math.clamp(raw, 0, 100) else 0
	return stats, abilities, minimum, Config.Values[prefix .. "_all"] == true
end

const function stat_minimum(group: Constants.Group, name: string, minimum: number): number
	for _, stat in Constants.Stats do
		if stat.Name == name and stat.Absolute then
			const id = "amulet_" .. group.Key .. "_stat_" .. Constants.StatID(name)
			const value = Config.Values[id]
			return if type(value) == "number" then value else 0
		end
	end
	return minimum
end

const function HasCriteria(group: Constants.Group): boolean
	const stats, abilities = criteria(group)
	return #stats > 0 or #abilities > 0 or group.Key == "star" and Config.Values.star_amulet_double == true
end

const function Decision(amulet: Types.AmuletData, old: Types.AmuletData?): boolean?
	const group = group_for(amulet.Type)
	if not group or Config.Values[group.Master] ~= true then
		return nil
	end
	if group.Keep and Config.Values[group.Keep] == true and old then
		return false
	end
	const stats, abilities, minimum, all = criteria(group)
	local passive_count = 0
	const found = passives(amulet)
	for _ in found do
		passive_count += 1
	end
	const double = group.Key == "star" and Config.Values.star_amulet_double == true
	if not old and #stats == 0 and #abilities == 0 and not double then
		return true
	end
	if #stats == 0 and #abilities == 0 and not double then
		return if group.Key == "star" and old then Tier(amulet.Type) > Tier(old.Type) else false
	end
	for _, name in stats do
		const value = stat_value(amulet, name)
		if value == nil or value < stat_minimum(group, name, minimum) then
			return false
		end
	end
	if double and passive_count < 2 then
		return false
	end
	if #abilities > 0 then
		local matches = 0
		for _, name in abilities do
			if found[name] then
				matches += 1
			end
		end
		const required = if all then #abilities elseif double and #abilities > 1 then 2 else 1
		if matches < required then
			return false
		end
	end
	return true
end

const function Group(name: string): Constants.Group?
	return group_for(name)
end

const function GeneratorCost(generator: Generator, double: boolean): number
	return generator.Cost + if double and generator.Type == "Supreme Star Amulet" then DOUBLE_COST else 0
end

const function ChooseGenerator(generators: { Generator }, gifted: number, honey: number, double: boolean): Generator?
	local best: Generator?
	for _, generator in generators do
		if generator.Gifted > gifted or generator.Cost <= 0 or (double and generator.Type ~= "Supreme Star Amulet") then
			continue
		end
		if
			not best
			or generator.Gifted > best.Gifted
			or generator.Gifted == best.Gifted and generator.Cost > best.Cost
		then
			best = generator
		end
	end
	if best and honey >= GeneratorCost(best, double) then
		return best
	end
	return nil
end

const function Rolls(generator: Generator?, honey: number, double: boolean): number
	if not generator then
		return 0
	end
	const cost = GeneratorCost(generator, double)
	return if cost > 0 then math.max(0, math.floor(honey / cost)) else 0
end

const function Possible(generator: Generator): boolean
	const group = group_for(generator.Type)
	if not group or group.Key ~= "star" then
		return true
	end
	const rank = Tier(generator.Type)
	const stats, abilities, _, all = criteria(group)
	local random_stats = 0
	for _, name in stats do
		if name ~= "Capacity" then
			random_stats += 1
		end
	end
	const slots = if rank == 1 then 2 elseif rank == 2 then 3 elseif rank == 3 then 4 else 5
	if random_stats > slots then
		return false
	end
	if #abilities > 0 then
		if rank < 4 then
			return false
		end
		local available = 0
		for _, name in abilities do
			if rank >= 5 or name == "Guiding Star" or name == "Star Shower" then
				available += 1
			end
		end
		const double = Config.Values.star_amulet_double == true
		const required = if all then #abilities elseif double and #abilities > 1 then 2 else 1
		if available < required or rank < 5 and required > 1 then
			return false
		end
	end
	return true
end

const function Honey(data: Types.ClientStatCache, player: Player): number
	const cached = data.Honey
	if type(cached) == "number" then
		return cached
	end
	const core = player:FindFirstChild("CoreStats")
	const honey = if core then core:FindFirstChild("Honey") else nil
	return if honey and honey:IsA("NumberValue") then honey.Value else 0
end

const function Generators(toys: Instance): { Generator }
	const result = {}
	for _, name in { "Bronze", "Silver", "Gold", "Diamond", "Supreme" } do
		const toy = toys:FindFirstChild(name .. " Star Amulet Generator")
		if not toy then
			continue
		end
		const cost = toy:FindFirstChild("CostAmount")
		const requirement = toy:FindFirstChild("GiftedReq")
		const cooldown = toy:FindFirstChild("Cooldown")
		if cost and cost:IsA("IntValue") and requirement and requirement:IsA("IntValue") then
			table.insert(result, {
				Name = toy.Name,
				Type = name .. " Star Amulet",
				Gifted = requirement.Value,
				Cost = cost.Value,
				Cooldown = if cooldown and cooldown:IsA("NumberValue") then cooldown.Value else nil,
				Instance = toy,
			})
		end
	end
	return result
end

const function Offer(
	rewards: { Types.AmuletData },
	amulets: { [string]: Types.AmuletData? }?
): (Constants.Group?, Types.AmuletData?, boolean?)
	if type(rewards) ~= "table" then
		return nil, nil, nil
	end
	for _, reward in rewards do
		if reward.Category ~= "Amulet" or type(reward.Type) ~= "string" or type(reward.Mods) ~= "table" then
			continue
		end
		const group = group_for(reward.Type)
		if group then
			const old = if amulets then amulets[group.Group] else nil
			return group, reward, Decision(reward, old)
		end
	end
	return nil, nil, nil
end

const function MarkRoll(now: number)
	star_pending = now
end

const function ClearRoll()
	star_pending = nil
end

const function Pending(now: number, timeout: number?): boolean
	return star_pending ~= nil and now - star_pending < (timeout or 20)
end

return {
	Decision = Decision,
	Group = Group,
	HasCriteria = HasCriteria,
	Tier = Tier,
	StatValue = stat_value,
	Passives = passives,
	ChooseGenerator = ChooseGenerator,
	GeneratorCost = GeneratorCost,
	Generators = Generators,
	Honey = Honey,
	Rolls = Rolls,
	Possible = Possible,
	Offer = Offer,
	MarkRoll = MarkRoll,
	ClearRoll = ClearRoll,
	Pending = Pending,
	DoubleCost = DOUBLE_COST,
}
