type Config = {
	read boosters_enabled: boolean?,
	read boosters_required: boolean?,
	read boosters_fields_bl: { [string]: boolean? }?,
	read boosters_allowed: { [string]: boolean? }?,
	read boosters_min: number?,
	read boosters_wanted: number?,
	read boosters_dice_time: number?,
	read field: string?,
}

export type Tile = { read TimerStart: number?, read TimerDur: number?, read Combo: number? }
export type Candidate = { Name: string, Field: string? }

const TOYS: { [string]: { [string]: number } } = {
	["Field Booster"] = {
		["Sunflower Field"] = 3,
		["Dandelion Field"] = 3,
		["Clover Field"] = 2,
		["Spider Field"] = 2,
		["Pineapple Patch"] = 2,
		["Pumpkin Patch"] = 2,
		["Cactus Field"] = 1,
	},
	["Blue Field Booster"] = {
		["Blue Flower Field"] = 3,
		["Bamboo Field"] = 1,
		["Pine Tree Forest"] = 1,
		["Stump Field"] = 1,
	},
	["Red Field Booster"] = {
		["Mushroom Field"] = 3,
		["Strawberry Field"] = 1,
		["Rose Field"] = 1,
		["Pepper Patch"] = 1,
	},
}

const DICE = { "Loaded Dice", "Smooth Dice", "Field Dice" }
const INVENTORY = {
	["Loaded Dice"] = "LoadedDice",
	["Smooth Dice"] = "SmoothDice",
	["Field Dice"] = "FieldDice",
	Glitter = "Glitter",
}
const COOLDOWN = { ["Loaded Dice"] = 2, ["Smooth Dice"] = 2, ["Field Dice"] = 1, Glitter = 905 }
const BOOST_DURATION = 900

const function allowed(config: Config, name: string): boolean
	return config.boosters_allowed and config.boosters_allowed[name] == true or false
end

const function field_allowed(config: Config, field: string): boolean
	return not (config.boosters_fields_bl and config.boosters_fields_bl[field])
end

const function stack(tile: Tile?, now: number): (number, number)
	if not tile or type(tile.TimerStart) ~= "number" or type(tile.TimerDur) ~= "number" then
		return 0, 0
	end
	const remaining = tile.TimerStart + tile.TimerDur - now
	if remaining <= 0 then
		return 0, 0
	end
	return if type(tile.Combo) == "number" then math.max(0, tile.Combo) else 1, remaining
end

const function limit(value: number?, fallback: number): number
	if type(value) == "number" and value == value and value > 0 and value < math.huge then
		return math.clamp(math.floor(value), 1, 4)
	end
	return fallback
end

const function Field(
	config: Config,
	fields: { [string]: boolean? },
	get_tile: (string) -> Tile?,
	now: number,
	current: string?
): string?
	if not config.boosters_enabled then
		return nil
	end
	const minimum = limit(config.boosters_min, 1)
	local best: string?
	local best_stack, best_time = 0, 0
	for field in fields do
		if not field_allowed(config, field) then
			continue
		end
		const stacks, remaining = stack(get_tile(field .. " Boost"), now)
		if stacks < minimum then
			continue
		end
		if
			not best
			or stacks > best_stack
			or (stacks == best_stack and (field == current or (best ~= current and remaining > best_time)))
		then
			best, best_stack, best_time = field, stacks, remaining
		end
	end
	return best
end

const function toy_for(config: Config, field: string?, times: { [string]: number? }, now: number): string?
	if not field or not field_allowed(config, field) then
		return nil
	end
	local best: string?
	local amount = 0
	for _, name in { "Field Booster", "Blue Field Booster", "Red Field Booster" } do
		if not allowed(config, name) then
			continue
		end
		const value = TOYS[name][field] or 0
		const last = times[name]
		if value > amount and (not last or now - last >= BOOST_DURATION) then
			best, amount = name, value
		end
	end
	return best
end

const function required_met(
	config: Config,
	field: string?,
	times: { [string]: number? },
	get_tile: (string) -> Tile?,
	now: number
): boolean
	if not config.boosters_required then
		return true
	end
	if not field then
		return false
	end
	const stacks = stack(get_tile(field .. " Boost"), now)
	if stacks <= 0 then
		return false
	end
	for name, targets in TOYS do
		const last = times[name]
		if allowed(config, name) and targets[field] and last and now >= last and now - last < BOOST_DURATION then
			return true
		end
	end
	return false
end

const function Dice(
	config: Config,
	field: string?,
	tile: Tile?,
	inventory: { [string]: number? },
	times: { [string]: number? },
	now: number
): string?
	if not config.boosters_enabled or not field or not field_allowed(config, field) then
		return nil
	end
	const stacks, remaining = stack(tile, now)
	if stacks >= limit(config.boosters_wanted, 1) then
		return nil
	end
	const wait = config.boosters_dice_time
	const minimum = if type(wait) == "number" and wait >= 0 and wait < math.huge then wait else 90
	if stacks > 0 and remaining > minimum then
		return nil
	end
	for _, name in DICE do
		const key = INVENTORY[name]
		const last = times[name]
		if allowed(config, name) and (inventory[key] or 0) > 0 and (not last or now - last >= COOLDOWN[name]) then
			return name
		end
	end
	return nil
end

const function Glitter(
	config: Config,
	field: string?,
	tile: Tile?,
	inventory: { [string]: number? },
	times: { [string]: number? },
	now: number
): boolean
	if
		not config.boosters_enabled
		or not field
		or not field_allowed(config, field)
		or not allowed(config, "Glitter")
	then
		return false
	end
	const stacks = stack(tile, now)
	const last = times.Glitter
	return stacks < limit(config.boosters_wanted, 1)
		and (inventory.Glitter or 0) > 0
		and (not last or now - last >= COOLDOWN.Glitter)
end

return {
	Toys = TOYS,
	Allowed = allowed,
	FieldAllowed = field_allowed,
	Stack = stack,
	Field = Field,
	Toy = toy_for,
	Required = required_met,
	Dice = Dice,
	Glitter = Glitter,
}
