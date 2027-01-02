const Manager = require("@s/core/manager")
const Tasks = require("@s/core/tasks")
const State = require("@s/state")

const Config = require("@s/core/config")
const StateConfig = Config.State

const Field = require("@s/movement/field")
const FieldNames = Field.FieldNames
const FieldAvailable = require("@s/features/field_available")
const Toys = require("@s/features/toys")
const Remotes = require("@s/remotes")
const Types = require("@s/types")

type BoosterDef = {
	Name: string,
	Pool: { string },
	Gates: { string },
}

-- Pools come from each toy's ServerEffect; Gates are the physical entrances leading to the machine.
const BOOSTERS: { BoosterDef } = {
	{
		Name = "Field Booster",
		Pool = {
			"Sunflower Field",
			"Dandelion Field",
			"Clover Field",
			"Spider Field",
			"Pineapple Patch",
			"Pumpkin Patch",
			"Cactus Field",
		},
		Gates = { "25 Bee Gate" },
	},
	{
		Name = "Blue Field Booster",
		Pool = { "Blue Flower Field", "Bamboo Field", "Pine Tree Forest", "Stump Field" },
		Gates = { "Blue HQ Gate" },
	},
	{
		Name = "Red Field Booster",
		Pool = { "Mushroom Field", "Strawberry Field", "Rose Field", "Pepper Patch" },
		Gates = { "Red HQ Gate" },
	},
}

type ExtraItemDef = {
	Name: string,
	Key: Types.EggTypeName,
	Cooldown: number,
}

-- Cheaper dice first, glitter last. Cooldowns include a small margin over EggTypes UseCooldown.
const EXTRA_BOOST_ITEMS: { ExtraItemDef } = {
	{ Name = "Field Dice", Key = "FieldDice", Cooldown = 2 },
	{ Name = "Smooth Dice", Key = "SmoothDice", Cooldown = 3 },
	{ Name = "Loaded Dice", Key = "LoadedDice", Cooldown = 3 },
	{ Name = "Glitter", Key = "Glitter", Cooldown = 910 },
}

const CHECK_INTERVAL = 2
const ITEM_INTERVAL = 2
const ITEM_TICK = 0.5
const TOY_RETRY_INTERVAL = 60
const MAX_STACKS = 4

local next_check = 0
local next_item_at = 0
const item_attempted_at: { [string]: number } = {}
const toy_attempted_at: { [string]: number } = {}
const gate_reqs: { [Instance]: any } = {}

const function is_booster_allowed(name: string): boolean
	const allowed = StateConfig.boosters_allowed
	if type(allowed) ~= "table" or not next(allowed) then
		return true
	end
	return allowed[name] == true
end

const function get_boost(field: string, now: number): (number, number)
	const tile = Remotes.GetBuffTile(`{field} Boost`)
	if not tile or type(tile.TimerStart) ~= "number" or type(tile.TimerDur) ~= "number" then
		return 0, 0
	end

	const left = tile.TimerStart + tile.TimerDur - now
	if left <= 0 then
		return 0, 0
	end

	const stacks = if type(tile.Combo) == "number" and tile.Combo > 0 then tile.Combo else 1
	return stacks, left
end

-- Best boosted (or unboosted, when nothing runs) non-blacklisted field and its remaining seconds.
const function find_best(now: number): (string?, number, number)
	const bl = StateConfig.boosters_fields_bl
	local best_field: string? = nil
	local best_stack = 0
	local best_rem = 0

	for field in FieldNames do
		if type(bl) == "table" and bl[field] == true then
			continue
		end

		const stack, rem = get_boost(field, now)
		if stack > best_stack then
			best_stack = stack
			best_rem = rem
			best_field = field
		end
	end

	return best_field, best_stack, best_rem
end

-- True when at least one matching physical gate lets the player through (or requirements cannot be read).
const function gates_open(names: { string }, cache: any): boolean
	local gates_folder = workspace:FindFirstChild("Gates")
	if not gates_folder then
		return true
	end

	local found_any = false
	for _, gate_name in names do
		for _, gate in gates_folder:GetChildren() do
			if gate.Name ~= gate_name then
				continue
			end
			found_any = true

			local mod = gate:FindFirstChild("Requirements") or gate:FindFirstChild("HideRequirements")
			if not mod or not mod:IsA("ModuleScript") then
				return true
			end

			local reqs = gate_reqs[mod]
			if reqs == nil then
				local ok_r, result = pcall(require, mod)
				if ok_r then
					reqs = result
					gate_reqs[mod] = result
				end
			end

			if reqs == nil then
				return true
			end

			const ok_c, allowed = pcall(function()
				return Remotes.StatTools.CheckReqs(cache, reqs)
			end)
			if not ok_c or allowed == true then
				return true
			end
		end
	end

	return not found_any
end

const function pool_has_room(def: BoosterDef, wanted: number, now: number): boolean
	const bl = StateConfig.boosters_fields_bl
	for _, field in def.Pool do
		if not (type(bl) == "table" and bl[field] == true) and FieldNames[field] then
			const stack = get_boost(field, now)
			if stack < wanted then
				return true
			end
		end
	end
	return false
end

Manager.Add("boosters", function(context)
	const clock_now = os.clock()
	if clock_now < next_check then
		return true
	end
	next_check = clock_now + CHECK_INTERVAL

	if StateConfig.boosters_enabled ~= true or context.Cancelled then
		return true
	end

	const ok_cache, cache = pcall(Remotes.Cache)
	if not ok_cache or type(cache) ~= "table" then
		return true
	end

	const now = workspace:GetServerTimeNow()
	const wanted = if type(StateConfig.boosters_wanted) == "number"
		then math.clamp(StateConfig.boosters_wanted, 1, MAX_STACKS)
		else 1

	-- Free field booster machines (45 minute cooldown), at most one trip per pass.
	local toys_folder = workspace:FindFirstChild("Toys")
	if toys_folder then
		for _, def in BOOSTERS do
			if
				not is_booster_allowed(def.Name)
				or clock_now - (toy_attempted_at[def.Name] or -math.huge) < TOY_RETRY_INTERVAL
				or not pool_has_room(def, wanted, now)
				or not gates_open(def.Gates, cache)
			then
				continue
			end

			const toy = toys_folder:FindFirstChild(def.Name)
			const platform = if toy then toy:FindFirstChild("Platform") else nil
			if not toy or not platform or not platform:IsA("BasePart") then
				continue
			end

			if Toys.GetCooldown(def.Name, toy, cache) > 0 then
				continue
			end

			toy_attempted_at[def.Name] = clock_now
			const console = assert(State.Console)
			console.Log("Using field booster:", def.Name)
			Toys.DoToy(def.Name, { Instance = toy, Position = platform.Position })

			next_check = os.clock() + CHECK_INTERVAL
			return not context.Cancelled
		end
	end

	return not context.Cancelled
end, { "Passive" })

--Consumable boosters (explicitly selected in Allowed Boosters). Runs on its own background timer so
--main-queue tasks (travel, planters, fallback farm passes) cannot starve dice rolls. With Require Field
--Booster on, items wait until a field boost is active. Glitter only boosts the field stood on.
const function run_extra_items()
	const ok_cache, cache = pcall(Remotes.Cache)
	if not ok_cache or type(cache) ~= "table" or type(cache.Eggs) ~= "table" then
		return
	end

	const allowed = StateConfig.boosters_allowed
	if type(allowed) ~= "table" then
		return
	end

	const now = workspace:GetServerTimeNow()
	const _, best_stack, best_rem = find_best(now)
	const wanted = if type(StateConfig.boosters_wanted) == "number"
		then math.clamp(StateConfig.boosters_wanted, 1, MAX_STACKS)
		else 1
	const min_dice_time = if type(StateConfig.boosters_dice_time) == "number"
		then StateConfig.boosters_dice_time
		else 90
	if StateConfig.boosters_required == true and best_stack <= 0 then
		return
	end

	const times = if type(cache.PlayerActiveTimes) == "table" then cache.PlayerActiveTimes else {}
	const bl = StateConfig.boosters_fields_bl
	const target_field = StateConfig.field
	const standing_field = if State.Root then Field.Find(State.Root.Position) else nil
	const on_target_field = type(target_field) == "string"
		and standing_field == target_field
		and not (type(bl) == "table" and bl[target_field] == true)
		and FieldAvailable(target_field)

	const g_stack, g_rem = get_boost(target_field, now)

	for _, item in EXTRA_BOOST_ITEMS do
		if allowed[item.Name] ~= true or (cache.Eggs[item.Key] or 0) <= 0 then
			continue
		end

		local stack, rem = best_stack, best_rem
		if item.Name == "Glitter" then
			if not on_target_field then
				continue
			end
			stack, rem = g_stack, g_rem
		end

		if stack >= wanted or (stack > 0 and rem < min_dice_time) then
			continue
		end

		const saved_time = times[item.Name]
		const last_used: number = if type(saved_time) == "number" then saved_time else 0
		const last_try = item_attempted_at[item.Name] or -math.huge
		const retry_gap = if item.Name == "Glitter" then 30 else ITEM_INTERVAL
		if now - last_used < item.Cooldown or now - last_try < retry_gap then
			continue
		end

		item_attempted_at[item.Name] = now
		-- ItemData.Name omits consumable booster names even though PlayerActivesCommand uses them.
		const ok_fire = pcall(Remotes.Event.PlayerActivesCommand, { Name = item.Name :: any })
		next_item_at = os.clock() + ITEM_INTERVAL

		if ok_fire then
			const console = assert(State.Console)
			console.Log("Using field booster item:", item.Name)
		end
		break
	end
end

--Consumable timer is independent of the farm fallback queue; CancelAll cleans it up on unload.
Tasks.Add("boosters_items", function()
	while task.wait(ITEM_TICK) do
		if
			StateConfig.boosters_enabled == true
			and State.Active
			and State.Humanoid
			and State.Humanoid.Health > 0
			and os.clock() >= next_item_at
		then
			pcall(run_extra_items)
		end
	end
end)

const function refresh()
	next_check = 0
	next_item_at = 0
	Manager.Cancel("boosters", StateConfig.boosters_enabled, State.Task1, "Cancelled", true)
end

refresh()
Config.Subscribe("boosters_enabled", refresh)
Config.Subscribe("boosters_allowed", refresh)
Config.Subscribe("boosters_wanted", refresh)
Config.Subscribe("boosters_required", refresh)
return nil
