const Types = require("@s/types")

type ConfigValue = boolean | number | string | { [string]: boolean? }
export type PlanterConfig = { [string]: ConfigValue? }
type Config = PlanterConfig

export type Definition = {
	read Name: string,
	read Internal: string,
	read Reusable: boolean,
	read MaxGrowth: number,
}

export type Slot = {
	read Index: number,
	read Planter: string?,
	read Fields: { string },
	read Harvest: boolean,
	read Plant: boolean,
	read Percentage: boolean,
	read At: number,
	read Time: boolean,
	read Hours: number,
	read IgnoreSmoking: boolean,
}

export type NectarChoice = {
	read Name: string,
	read Priority: number,
	read Minimum: number,
}

const DEFINITIONS: { Definition } = {
	{ Name = "Paper Planter", Internal = "Paper", Reusable = false, MaxGrowth = 3600 },
	{ Name = "Ticket Planter", Internal = "Ticket", Reusable = false, MaxGrowth = 7200 },
	{ Name = "Sticker Planter", Internal = "Sticker", Reusable = false, MaxGrowth = 10800 },
	{ Name = "Festive Planter", Internal = "Festive", Reusable = false, MaxGrowth = 14400 },
	{ Name = "Plastic Planter", Internal = "Plastic", Reusable = true, MaxGrowth = 7200 },
	{ Name = "Candy Planter", Internal = "Candy", Reusable = true, MaxGrowth = 14400 },
	{ Name = "Red Clay Planter", Internal = "Red Clay", Reusable = true, MaxGrowth = 21600 },
	{ Name = "Blue Clay Planter", Internal = "Blue Clay", Reusable = true, MaxGrowth = 21600 },
	{ Name = "Tacky Planter", Internal = "Tacky", Reusable = true, MaxGrowth = 28800 },
	{ Name = "Pesticide Planter", Internal = "Pesticide", Reusable = true, MaxGrowth = 36000 },
	{ Name = "Petal Planter", Internal = "Petal", Reusable = true, MaxGrowth = 50400 },
	{ Name = "Heat-Treated Planter", Internal = "Heat-Treated", Reusable = true, MaxGrowth = 43200 },
	{ Name = "Hydroponic Planter", Internal = "Hydroponic", Reusable = true, MaxGrowth = 43200 },
	{ Name = "The Planter Of Plenty", Internal = "Plenty", Reusable = true, MaxGrowth = 57600 },
}

const NECTARS = { "Comforting", "Motivating", "Satisfying", "Refreshing", "Invigorating" }
const NECTAR_FIELDS: { [string]: { string } } = {
	Comforting = { "Dandelion Field", "Bamboo Field", "Pine Tree Forest", "Hub Field" },
	Motivating = { "Mushroom Field", "Spider Field", "Stump Field", "Rose Field" },
	Satisfying = { "Sunflower Field", "Pineapple Patch", "Pumpkin Patch" },
	Refreshing = { "Blue Flower Field", "Strawberry Field", "Coconut Field" },
	Invigorating = { "Clover Field", "Cactus Field", "Mountain Top Field", "Pepper Patch", "Ant Field" },
}

const PRESETS: { [string]: { string } } = {
	Blue = { "Motivating", "Comforting", "Refreshing" },
	Red = { "Invigorating", "Satisfying", "Refreshing" },
	White = { "Satisfying", "Comforting" },
}

const function Definition(name: string?): Definition?
	if type(name) ~= "string" then
		return nil
	end
	for _, definition in DEFINITIONS do
		if definition.Name == name or definition.Internal == name then
			return definition
		end
	end
	return nil
end

const function InventoryKey(name: string?): string?
	const definition = Definition(name)
	return if definition then definition.Internal .. "Planter" else nil
end

const function DisplayName(name: string?): string?
	const definition = Definition(name)
	return if definition then definition.Name else nil
end

const function Matches(planter: Types.PlanterData, name: string?): boolean
	const definition = Definition(name)
	return definition ~= nil and (planter.Type == definition.Internal or planter.Type == definition.Name)
end

const function Active(planter: Types.PlanterData): boolean
	return planter.Active == true and not planter.Collected and planter.IsMine ~= false and planter.ActorID ~= nil
end

const function Smoking(planter: Types.PlanterData): boolean
	if planter.Smoking or planter.Puffshroom then
		return true
	end
	const bulb = planter.BulbPart
	const spores = if bulb then bulb:FindFirstChild("PuffshroomSpores") else nil
	return spores ~= nil and spores:IsA("ParticleEmitter") and spores.Enabled
end

const function Field(planter: Types.PlanterData, find: (Vector3) -> string?): string?
	if planter.Field and planter.Field ~= "None" then
		return planter.Field
	end
	return if planter.Pos then find(planter.Pos) else nil
end

const function Ready(planter: Types.PlanterData, slot: Slot, elapsed: number?): boolean
	if not slot.Harvest or slot.IgnoreSmoking and Smoking(planter) then
		return false
	end
	if slot.Percentage and type(planter.GrowthPercent) == "number" and planter.GrowthPercent * 100 >= slot.At then
		return true
	end
	return slot.Time and elapsed ~= nil and elapsed >= slot.Hours * 3600
end

const function boolean(config: Config, key: string, default: boolean?): boolean
	const value = config[key]
	return if type(value) == "boolean" then value else default == true
end

const function number(config: Config, key: string, default: number, min: number, max: number): number
	const value = config[key]
	if type(value) == "number" and value == value and value > -math.huge and value < math.huge then
		return math.clamp(value, min, max)
	end
	return default
end

const function string_value(config: Config, key: string): string?
	const value = config[key]
	return if type(value) == "string" and value ~= "" and value ~= "None" then value else nil
end

const function field_list(config: Config, prefix: string, count: number, available: { [string]: boolean? }?): { string }
	const fields = {}
	const seen: { [string]: boolean? } = {}
	for i = 1, count do
		const field = string_value(config, prefix .. "field" .. i)
		if field and not seen[field] and (not available or available[field]) then
			seen[field] = true
			table.insert(fields, field)
		end
	end
	return fields
end

const function Manual(config: Config, available: { [string]: boolean? }?): { Slot }
	const slots = {}
	for index = 1, 3 do
		const prefix = `planters_manual_planter{index}_`
		table.insert(slots, {
			Index = index,
			Planter = string_value(config, prefix .. "planter"),
			Fields = field_list(config, prefix, 4, available),
			Harvest = boolean(config, prefix .. "harvest"),
			Plant = boolean(config, prefix .. "plant"),
			Percentage = boolean(config, prefix .. "harvest_at_percentage", true),
			At = number(config, prefix .. "harvest_at", 100, 1, 100),
			Time = boolean(config, prefix .. "harvest_after_time"),
			Hours = number(config, prefix .. "time_to_harvest", 4, 1, 16),
			IgnoreSmoking = boolean(config, prefix .. "ignore_smoking"),
		})
	end
	return slots
end

const function Cycle(config: Config, index: number, available: { [string]: boolean? }?): { Slot }
	const prefix = `planters_cycles_cycle{index}_`
	const slots = {}
	const harvest = boolean(config, prefix .. "harvest_at_percentage", true)
		or boolean(config, prefix .. "harvest_after_time")
	for planter_index = 1, 3 do
		const planter = string_value(config, prefix .. "planter" .. planter_index)
		const field = string_value(config, prefix .. "field" .. planter_index)
		if planter and field and (not available or available[field]) then
			table.insert(slots, {
				Index = planter_index,
				Planter = planter,
				Fields = { field },
				Harvest = harvest,
				Plant = true,
				Percentage = boolean(config, prefix .. "harvest_at_percentage", true),
				At = number(config, prefix .. "harvest_at", 100, 1, 100),
				Time = boolean(config, prefix .. "harvest_after_time"),
				Hours = number(config, prefix .. "time_to_harvest", 2, 1, 6),
				IgnoreSmoking = boolean(config, prefix .. "ignore_smoking"),
			})
		end
	end
	return slots
end

const function Cycles(config: Config, available: { [string]: boolean? }?): { number }
	const cycles = {}
	for index = 1, 5 do
		if #Cycle(config, index, available) > 0 then
			table.insert(cycles, index)
		end
	end
	return cycles
end

const function ChooseField(fields: { string }, occupied: { [string]: boolean? }?, last: string?): string?
	local start = 1
	if last then
		for index, field in fields do
			if field == last then
				start = index % #fields + 1
				break
			end
		end
	end

	for offset = 0, #fields - 1 do
		const field = fields[(start - 1 + offset) % #fields + 1]
		if not occupied or not occupied[field] then
			return field
		end
	end
	return fields[start]
end

const function NectarChoices(config: Config, remaining: { [string]: number? }?): { NectarChoice }
	const choices: { NectarChoice } = {}
	local explicit = false
	for _, name in NECTARS do
		if boolean(config, "planters_nectar_" .. string.lower(name)) then
			explicit = true
			break
		end
	end

	const preset = string_value(config, "planters_nectar_preset")
	const preset_names = if not explicit and preset then PRESETS[preset] else nil
	for index, name in NECTARS do
		const key = "planters_nectar_" .. string.lower(name)
		const enabled = boolean(config, key)
		const preset_priority = if preset_names then table.find(preset_names, name) else nil
		if not enabled and not preset_priority then
			continue
		end

		const priority = if enabled then number(config, key .. "_p", index, 1, 5) else preset_priority or index
		const minimum = number(config, key .. "_min", 16, 1, 24)
		if not remaining or (remaining[name] or 0) < minimum * 3600 then
			table.insert(choices, { Name = name, Priority = priority, Minimum = minimum })
		end
	end

	table.sort(choices, function(a: NectarChoice, b: NectarChoice)
		if a.Priority == b.Priority then
			return (table.find(NECTARS, a.Name) or 0) < (table.find(NECTARS, b.Name) or 0)
		end
		return a.Priority < b.Priority
	end)
	return choices
end

const function NectarFields(name: string): { string }
	return NECTAR_FIELDS[name] or {}
end

const function Allowed(config: Config, name: string?): boolean
	if not name then
		return false
	end
	const allowed = config.planters_nectar_allowed_planters
	if type(allowed) ~= "table" then
		return false
	end
	const definition = Definition(name)
	return allowed[name] == true
		or (definition ~= nil and (allowed[definition.Name] == true or allowed[definition.Internal] == true))
end

const function FarmField(
	config: Config,
	planters: { Types.PlanterData },
	find: (Vector3) -> string?,
	available: { [string]: boolean? }?
): string?
	if not boolean(config, "planters_enabled") then
		return nil
	end
	const method = string_value(config, "planters_method")
	if method == "Manual" and boolean(config, "planters_manual_farm_field") then
		for _, slot in Manual(config, available) do
			for _, planter in planters do
				const field = if Active(planter) and Matches(planter, slot.Planter) then Field(planter, find) else nil
				if field and (not available or available[field]) then
					return field
				end
			end
		end
	elseif method == "Nectar" and boolean(config, "planters_nectar_farm_field") then
		for _, planter in planters do
			const field = if Active(planter) and Allowed(config, DisplayName(planter.Type))
				then Field(planter, find)
				else nil
			if field and (not available or available[field]) then
				return field
			end
		end
	end
	return nil
end

return {
	Definitions = DEFINITIONS,
	Nectars = NECTARS,
	Definition = Definition,
	InventoryKey = InventoryKey,
	DisplayName = DisplayName,
	Matches = Matches,
	Active = Active,
	Smoking = Smoking,
	Field = Field,
	Ready = Ready,
	Manual = Manual,
	Cycle = Cycle,
	Cycles = Cycles,
	ChooseField = ChooseField,
	NectarChoices = NectarChoices,
	NectarFields = NectarFields,
	Allowed = Allowed,
	FarmField = FarmField,
}
