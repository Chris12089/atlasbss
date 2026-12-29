const Types = require("@s/types")
const Manager = require("@s/core/manager")
const State = require("@s/state")

const Config = require("@s/core/config")
const StateConfig = Config.State

const Movement = require("@s/movement")
const GetPath = require("@s/movement/pathfinding").GetPath
const Shops = require("@s/movement/shops")

const Remotes = require("@s/remotes")
const Toys = require("@s/features/toys")
const WindShrine = require("@s/features/wind_shrine")
const QuestToys = require("@s/features/quests").State.Toys

local next_wake, next_wealth_wake = 0, 0
local gummy_platform: BasePart?
local known_quest_toys: { [string]: boolean? } = {}

const failures: { [string]: number } = {}
const retry_at: { [string]: number } = {}

const function toy_failed(name: string)
	const times = (failures[name] or 0) + 1
	failures[name] = times
	retry_at[name] = os.clock() + math.min(60 * 2 ^ (times - 1), 1800)
end

type Route = {
	Name: string,
	Waypoints: Types.Path?,
}

const toy_configs: { [string]: string } = {
	["Wealth Clock"] = "wealth_clock",
	Honeystorm = "honeystorm",
	["Sprout Summoner"] = "sprout_summoner",
	["Mythic Meteor Shower"] = "meteor",

	["Beesmas Feast"] = "beesmas_feast",
	["Honeyday Candles"] = "candles",
	["Gingerbread House"] = "gingerbread_house",
	["Onett's Lid Art"] = "onett_lid_art",
	Samovar = "samovar",
	Stockings = "stockings",
	["Snow Machine"] = "snow_machine",

	["Blueberry Dispenser"] = "dispenser_blueberry",
	["Honey Dispenser"] = "dispenser_honey",
	["Strawberry Dispenser"] = "dispenser_strawberry",
	["Treat Dispenser"] = "dispenser_treat",
	["Coconut Dispenser"] = "dispenser_coconut",
	["Free Ant Pass Dispenser"] = "dispenser_antpass",
	["Free Robo Pass Dispenser"] = "dispenser_robopass",
	["Free Royal Jelly Dispenser"] = "dispenser_royaljelly",
	["Glue Dispenser"] = "dispenser_glue",

	["Memory Match"] = "memorymatch_basic",
	["Mega Memory Match"] = "memorymatch_mega",
	["Night Memory Match"] = "memorymatch_night",
	["Extreme Memory Match"] = "memorymatch_extreme",
	["Winter Memory Match"] = "memorymatch_winter",
	["Sticker Printer"] = "printer",
	["Wind Shrine"] = "windshrine",

	--["Gummy Beacon"] = "gummy_beacon_activate",
	--["Sticker Stack"] = "stacker",
	--["Dapper Shop"] = "dapper",
}

const wealth_config = {
	["Wealth Clock"] = toy_configs["Wealth Clock"],
}

const function use_quest_toys(): boolean
	return StateConfig.quest_enabled and StateConfig.quest_toys
end

const function has_new_quest_toy(): boolean
	const known = known_quest_toys
	known_quest_toys = table.clone(QuestToys)

	for name in QuestToys do
		if not known[name] then
			return true
		end
	end

	return false
end

const function get_ready(data: Types.ClientStatCache, wealth_only: boolean?): ({ [string]: Types.Toy }, number)
	const ready = {}
	local cooldown = 300
	const configs = if wealth_only then wealth_config else toy_configs

	for name, config_key in configs do
		const enabled = (wealth_only or StateConfig.toys_enabled) and Config.Values[config_key]
		const for_quest = not wealth_only and use_quest_toys() and QuestToys[name]

		if not enabled and not for_quest then
			continue
		end

		const toy = if name == "Wind Shrine"
			then workspace.NPCs:FindFirstChild(name)
			else workspace.Toys:FindFirstChild(name)
		const p = if toy then toy:FindFirstChild("Platform") else nil
		const platform = if p and p:IsA("BasePart") then p else nil

		if toy and platform then
			const retry_cooldown = (retry_at[name] or 0) - os.clock()
			const remaining = math.max(Toys.GetCooldown(name, toy, data), retry_cooldown)

			if remaining > 0 then
				cooldown = math.min(cooldown, remaining)
			else
				ready[name] = {
					Instance = toy,
					Position = platform.Position,
				}
			end
		end
	end

	return ready, cooldown
end

const function get_next(ready: { [string]: Types.Toy }): Route?
	const start_pos = State.Root.Position
	local best: Route?
	local best_cost = math.huge

	for name, toy in ready do
		const glue = name == "Glue Dispenser"
		const glue_claimer = glue and (start_pos - toy.Position).Magnitude > 500

		if glue_claimer and not gummy_platform then
			const claimer = workspace.Toys:FindFirstChild("Gummy Bee Claimer")
			const platform = if claimer then claimer:FindFirstChild("Platform") else nil

			if platform and platform:IsA("BasePart") then
				gummy_platform = platform
			else
				continue
			end
		end

		const target = if glue_claimer and gummy_platform then assert(gummy_platform).Position else toy.Position
		const distance = (start_pos - target).Magnitude

		local path: Types.Path?
		local cost = distance

		if distance > 9 and not (glue and target == toy.Position) then
			path = GetPath(start_pos, target, StateConfig.cannon, StateConfig.jump_shortcuts)

			if not path then
				toy_failed(name)
				ready[name] = nil
				continue
			end

			cost = 0
			local previous = start_pos

			for _, point in path do
				cost += (point.Position - previous).Magnitude
				previous = point.Position
			end
		end

		if name == "Night Memory Match" then
			return {
				Name = name,
				Waypoints = path,
			}
		end

		if cost < best_cost then
			const route: Route = {
				Name = name,
				Waypoints = if glue then nil else path,
			}

			best_cost = cost
			best = route
		end
	end

	return best
end

Manager.Add("toys", function(context, rbc)
	const wealth_only = rbc == true

	if not wealth_only and use_quest_toys() and has_new_quest_toy() then
		next_wake = 0
	end

	const wake = if wealth_only then next_wealth_wake else next_wake

	if os.clock() < wake then
		return true
	end

	const data = Remotes.Cache()
	const ready, cooldown = get_ready(data, wealth_only)

	while next(ready) and not context.Cancelled do
		const in_cave = (State.Root.Position - Shops.GummyBearShop).Magnitude < 500
		if in_cave and not ready["Glue Dispenser"] and not Movement.GummyLeave() then
			return false
		end

		const route: Route? = if in_cave and ready["Glue Dispenser"]
			then { Name = "Glue Dispenser" }
			else get_next(ready)

		if not route then
			break
		end

		const toy = ready[route.Name]
		const name = route.Name
		ready[name] = nil

		if not Toys.DoToy(name, toy, route.Waypoints) then
			if not context.Cancelled then
				toy_failed(name)
			end
			return false
		end
		failures[name] = nil
	end

	if context.Cancelled then
		return false
	end

	if wealth_only then
		next_wealth_wake = os.clock() + cooldown
	else
		next_wake = os.clock() + cooldown
	end

	return true
end, nil, { "Passive" })

const function refresh(value: Types.ConfigValue?, _old: Types.ConfigValue?, loaded: boolean?)
	if value == true and not loaded then
		Config.Set("toys_enabled", true, true)
	end

	table.clear(failures)
	table.clear(retry_at)

	next_wake, next_wealth_wake = 0, 0
	Manager.Cancel("toys", StateConfig.toys_enabled or use_quest_toys(), State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("toys_enabled", refresh)

for _, key in toy_configs do
	Config.OnChange(key, refresh)
end

const function recheck()
	next_wake, next_wealth_wake = 0, 0
	Manager.Cancel("toys", StateConfig.toys_enabled or use_quest_toys(), State.Task1, "Cancelled", true)
end

Config.OnChange("quest_enabled", recheck)
Config.OnChange("quest_toys", recheck)
Config.OnChange("printer_eggs", recheck)
Config.OnChange("windshrine_amount", recheck)

Config.OnChange("windshrine_item", function(value, _, loaded)
	const notify = State.Notify
	if not loaded and notify and not WindShrine.FindItem() then
		notify("Wind Shrine", `"{value}" can't be donated`, { Type = "error" })
	end
	recheck()
end)

Config.OnChange("check_gingerbread_house", require("@s/features/gingerbread_house"))

return nil
