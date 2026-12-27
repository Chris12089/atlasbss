export type PlanterRewardConfig = { [string]: (boolean | number | string | { [string]: boolean? })? }

export type Reward = {
	read ID: string,
	read Planter: string,
	read Name: string,
	read Fields: { string },
	read Cooldown: number,
	read Amount: string?,
	read Wax: string?,
	read Alternatives: boolean?,
	read Chance: boolean?,
}

export type Snapshot = {
	Timers: { [string]: number? },
	History: { [string]: { string } },
}

const DAY = 86400
const HISTORY_LIMIT = 8

const function reward(
	id: string,
	planter: string,
	name: string,
	fields: { string },
	days: number,
	amount: string?,
	wax: string?,
	alternatives: boolean?,
	chance: boolean?
): Reward
	return {
		ID = id,
		Planter = planter,
		Name = name,
		Fields = fields,
		Cooldown = days * DAY,
		Amount = amount,
		Wax = wax,
		Alternatives = alternatives,
		Chance = chance,
	}
end

-- Single-field rewards are independent. The order in a chain is intentionally preserved.
-- 30/36-day entries are community estimates; Dapper's dialogue describes these as roughly monthly.
const LIST: { Reward } = {
	reward("plastic_swirled", "Plastic", "Swirled Wax", { "Coconut Field" }, 30, "1", "swirled"),
	reward("plastic_caustic", "Plastic", "Caustic Wax", { "Rose Field" }, 30, "1", "caustic"),
	reward("candy_swirled", "Candy", "Swirled Wax", { "Cactus Field" }, 36, "1", "swirled"),
	reward("candy_caustic", "Candy", "Caustic Wax", { "Mountain Top Field" }, 36, "1", "caustic"),
	reward("candy_glue", "Candy", "Glue", { "Stump Field", "Stump Field", "Stump Field" }, 7, "10"),
	reward("red_clay_swirled", "Red Clay", "Swirled Wax", { "Sunflower Field" }, 30, "1", "swirled"),
	reward("red_clay_caustic", "Red Clay", "Caustic Wax", { "Clover Field" }, 30, "1", "caustic"),
	reward("red_clay_stingers", "Red Clay", "Stingers", { "Clover Field", "Spider Field", "Cactus Field" }, 14, "10"),
	reward("blue_clay_swirled", "Blue Clay", "Swirled Wax", { "Spider Field" }, 30, "1", "swirled"),
	reward("blue_clay_caustic", "Blue Clay", "Caustic Wax", { "Clover Field" }, 30, "1", "caustic"),
	reward("tacky_swirled", "Tacky", "Swirled Wax", { "Pumpkin Patch" }, 30, "1", "swirled"),
	reward("tacky_caustic", "Tacky", "Caustic Wax", { "Bamboo Field" }, 30, "1", "caustic"),
	reward("tacky_loaded", "Tacky", "Loaded Dice", { "Mountain Top Field" }, 30, "1–2"),
	reward("pesticide_swirled", "Pesticide", "Swirled Wax", { "Strawberry Field" }, 36, "1", "swirled"),
	reward(
		"pesticide_caustic",
		"Pesticide",
		"Caustic Wax",
		{ "Strawberry Field", "Bamboo Field" },
		0,
		nil,
		"caustic",
		true,
		true
	),
	reward(
		"pesticide_neonberries",
		"Pesticide",
		"Neonberries",
		{ "Stump Field", "Mountain Top Field", "Coconut Field" },
		7,
		"25+"
	),
	reward("heat_swirled", "Heat-Treated", "Swirled Wax", { "Blue Flower Field" }, 36, "1", "swirled"),
	reward("heat_caustic", "Heat-Treated", "Caustic Wax", { "Coconut Field" }, 36, "1", "caustic"),
	reward("heat_loaded", "Heat-Treated", "Loaded Dice", { "Mushroom Field" }, 1, "1"),
	reward(
		"heat_red_extract",
		"Heat-Treated",
		"Red Extract",
		{ "Mushroom Field", "Strawberry Field", "Rose Field", "Pepper Patch" },
		30,
		"100"
	),
	reward(
		"heat_enzymes",
		"Heat-Treated",
		"Enzymes",
		{ "Pineapple Patch", "Pineapple Patch", "Pineapple Patch" },
		30,
		"100"
	),
	reward("hydro_swirled", "Hydroponic", "Swirled Wax", { "Mushroom Field" }, 36, "1", "swirled"),
	reward("hydro_caustic", "Hydroponic", "Caustic Wax", { "Coconut Field" }, 36, "1", "caustic"),
	reward("hydro_loaded", "Hydroponic", "Loaded Dice", { "Blue Flower Field" }, 1, "1"),
	reward(
		"hydro_blue_extract",
		"Hydroponic",
		"Blue Extract",
		{ "Blue Flower Field", "Bamboo Field", "Pine Tree Forest", "Stump Field" },
		30,
		"100"
	),
	reward("hydro_oil", "Hydroponic", "Oil", { "Sunflower Field", "Sunflower Field", "Sunflower Field" }, 30, "100"),
	reward("petal_swirled", "Petal", "Swirled Wax", { "Strawberry Field" }, 30, "1", "swirled"),
	reward("petal_caustic", "Petal", "Caustic Wax", { "Dandelion Field" }, 30, "1", "caustic"),
	reward("plenty_smoothie", "Plenty", "Super Smoothie", { "Bamboo Field" }, 30, "10"),
}

const OTHER_NAMES = {
	"Loaded Dice",
	"Stingers",
	"Glue",
	"Neonberries",
	"Red Extract",
	"Blue Extract",
	"Enzymes",
	"Oil",
	"Super Smoothie",
}

const function DisplayName(planter: string): string
	return if planter == "Plenty" then "The Planter Of Plenty" else planter .. " Planter"
end

const function normalize(value: string?): string?
	if type(value) ~= "string" then
		return nil
	end
	local key = string.lower(value)
	key = string.gsub(key, "^the%s+", "")
	key = string.gsub(key, "%s+planter%s*$", "")
	key = string.gsub(key, "%s+of%s+", " of ")
	if key == "planter of plenty" or key == "plenty" then
		return "plenty"
	end
	return key
end

const function Matches(planter: string?, value: string?): boolean
	return type(planter) == "string" and type(value) == "string" and normalize(planter) == normalize(value)
end

const function Find(id: string): Reward?
	for _, entry in LIST do
		if entry.ID == id then
			return entry
		end
	end
	return nil
end

const function selected(config: PlanterRewardConfig, entry: Reward): boolean
	if entry.Wax then
		if config["planters_rewards_" .. entry.Wax] ~= true then
			return false
		end
		const planters = config["planters_rewards_" .. entry.Wax .. "_p"]
		if type(planters) ~= "table" then
			return false
		end
		for name, enabled in planters do
			if enabled == true and Matches(name, entry.Planter) then
				return true
			end
		end
		return false
	end
	const names = config.planters_rewards_selected
	return type(names) == "table" and names[entry.Name] == true
end

const function valid_time(value: unknown): boolean
	return type(value) == "number" and value == value and value >= 0 and value < math.huge
end

const function remaining(entry: Reward, timer: number?, now: number): number
	if not timer or entry.Cooldown == 0 then
		return 0
	end
	return math.max(0, entry.Cooldown - (now - timer))
end

const function full(growth: number?): boolean
	return type(growth) == "number" and growth >= 1
end

const function fields(entry: Reward): string
	if entry.Alternatives then
		return table.concat(entry.Fields, " or ")
	end
	return table.concat(entry.Fields, " → ")
end

const function duration(seconds: number): string
	if seconds <= 0 then
		return "Ready"
	end
	const days = math.floor(seconds / DAY)
	const hours = math.floor(seconds / 3600) % 24
	const minutes = math.floor(seconds / 60) % 60
	if days > 0 then
		return `{days}d {hours}h`
	end
	if hours > 0 then
		return `{hours}h {minutes}m`
	end
	return `{math.max(1, minutes)}m`
end

const function status(entry: Reward, timer: number?, now: number): string
	if entry.Chance then
		return "Chance (no timer)"
	end
	if not timer then
		return "Ready / untracked"
	end
	const left = remaining(entry, timer, now)
	return if left > 0 then "Ready in " .. duration(left) else "Ready"
end

const function progress(entry: Reward, history: { string }?): number
	if entry.Alternatives or #entry.Fields <= 1 or not history then
		return 0
	end
	local best = 0
	for index = math.min(#history, #entry.Fields - 1), 1, -1 do
		local match = true
		for offset = 1, index do
			if history[#history - index + offset] ~= entry.Fields[offset] then
				match = false
				break
			end
		end
		if match then
			best = index
			break
		end
	end
	return best
end

const function next_field(entry: Reward, history: { string }?): string?
	return entry.Fields[progress(entry, history) + 1]
end

const function field_matches(entry: Reward, field: string, history: { string }?): boolean
	if entry.Alternatives then
		return table.find(entry.Fields, field) ~= nil
	end
	return next_field(entry, history) == field
end

const function available_field(
	entry: Reward,
	available: { [string]: boolean? }?,
	occupied: { [string]: boolean? }?,
	history: { string }?
): string?
	if not entry.Alternatives then
		const field = next_field(entry, history)
		return if field and (not available or available[field]) then field else nil
	end
	local fallback: string?
	for _, field in entry.Fields do
		if not available or available[field] then
			if not occupied or not occupied[field] then
				return field
			end
			fallback = fallback or field
		end
	end
	return fallback
end

const function candidates(config: PlanterRewardConfig, timers: { [string]: number? }, now: number): { Reward }
	const result = {}
	for _, entry in LIST do
		if selected(config, entry) and remaining(entry, timers[entry.ID], now) == 0 then
			table.insert(result, entry)
		end
	end
	return result
end

const function completed(entry: Reward, history: { string }): boolean
	if entry.Alternatives then
		return table.find(entry.Fields, history[#history]) ~= nil
	end
	if #history < #entry.Fields then
		return false
	end
	for index, field in entry.Fields do
		if history[#history - #entry.Fields + index] ~= field then
			return false
		end
	end
	return true
end

const function New()
	const timers: { [string]: number? } = {}
	const history: { [string]: { string } } = {}

	const function Clear()
		table.clear(timers)
		table.clear(history)
	end

	const function Export(): Snapshot
		const copy = {}
		for key, values in history do
			copy[key] = table.clone(values)
		end
		return { Timers = table.clone(timers), History = copy }
	end

	const function Import(data: unknown)
		if type(data) ~= "table" then
			return
		end
		const saved = data :: { Timers: { [string]: unknown }?, History: { [string]: unknown }? }
		local saved_timers = saved.Timers
		local saved_history = saved.History
		if type(saved_timers) == "table" then
			for _, entry in LIST do
				const at = saved_timers[entry.ID]
				if type(at) == "number" and valid_time(at) then
					timers[entry.ID] = at
				end
			end
		end
		if type(saved_history) == "table" then
			for _, entry in LIST do
				const key = normalize(entry.Planter)
				const values = if key then saved_history[key] else nil
				if key and type(values) == "table" and not history[key] then
					const fields = {}
					for _, value in values do
						if type(value) == "string" and #value <= 80 and #fields < HISTORY_LIMIT then
							table.insert(fields, value)
						end
					end
					if #fields > 0 then
						history[key] = fields
					end
				end
			end
		end
	end

	const function Mark(id: string, now: number): boolean
		const entry = Find(id)
		if not entry or entry.Cooldown == 0 or not valid_time(now) then
			return false
		end
		if timers[id] == now then
			return false
		end
		timers[id] = now
		return true
	end

	const function Reset(id: string): boolean
		if not Find(id) or timers[id] == nil then
			return false
		end
		timers[id] = nil
		return true
	end

	const function GetHistory(planter: string?): { string }?
		const key = normalize(planter)
		return if key then history[key] else nil
	end

	const function Harvest(planter: string, field: string, growth: number?, now: number): { string }
		const marked = {}
		const key = normalize(planter)
		if not key or not full(growth) or not valid_time(now) then
			return marked
		end
		local values = history[key]
		if not values then
			values = {}
			history[key] = values
		end
		table.insert(values, field)
		if #values > HISTORY_LIMIT then
			table.remove(values, 1)
		end
		local clear_chain = false
		for _, entry in LIST do
			if Matches(planter, entry.Planter) and completed(entry, values) then
				if #entry.Fields > 1 and not entry.Alternatives then
					clear_chain = true
				end
				if remaining(entry, timers[entry.ID], now) == 0 and Mark(entry.ID, now) then
					table.insert(marked, entry.ID)
				end
			end
		end
		if clear_chain then
			history[key] = {}
		end
		return marked
	end

	return {
		Timers = timers,
		History = GetHistory,
		Clear = Clear,
		Export = Export,
		Import = Import,
		Mark = Mark,
		Reset = Reset,
		Harvest = Harvest,
	}
end

return {
	List = LIST,
	Names = OTHER_NAMES,
	Day = DAY,
	DisplayName = DisplayName,
	Matches = Matches,
	Find = Find,
	Selected = selected,
	Remaining = remaining,
	Full = full,
	Fields = fields,
	Duration = duration,
	Status = status,
	Progress = progress,
	NextField = next_field,
	FieldMatches = field_matches,
	AvailableField = available_field,
	Candidates = candidates,
	New = New,
}
