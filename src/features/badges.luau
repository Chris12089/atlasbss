type Config = {
	read badges: boolean?,
	read badges_bl: { [string]: boolean? }?,
	read badges_prio: string?,
	read badges_claim: boolean?,
}

export type Set = {
	Name: string,
	Count: number?,
	Task: { Type: string?, Zone: string? }?,
}

export type Data = {
	Collectible: boolean?,
	LastTier: number?,
	NextTier: number?,
	CurrentAmount: number?,
	GoalAmount: number?,
}

const function field_name(name: string): string?
	if name == "Pine Tree" then
		return "Pine Tree Forest"
	elseif name == "Pineapple" or name == "Pumpkin" or name == "Pepper" then
		return name .. " Patch"
	elseif
		name == "Ant"
		or name == "Bamboo"
		or name == "Blue Flower"
		or name == "Cactus"
		or name == "Clover"
		or name == "Coconut"
		or name == "Dandelion"
		or name == "Mountain Top"
		or name == "Mushroom"
		or name == "Rose"
		or name == "Spider"
		or name == "Strawberry"
		or name == "Stump"
		or name == "Sunflower"
	then
		return name .. " Field"
	end
	return nil
end

const function allowed(name: string, blacklist: { [string]: boolean? }?): boolean
	if not blacklist then
		return true
	end
	const field = field_name(name)
	return not (blacklist[name] or (field and blacklist[field]))
end

const function tier(data: Data): number
	return data.LastTier or 0
end

const function remaining(data: Data): number
	const goal = data.GoalAmount
	const current = data.CurrentAmount
	if type(goal) ~= "number" or goal <= 0 then
		return math.huge
	end
	return math.max(0, goal - (if type(current) == "number" then current else 0))
end

const function Field(
	config: Config,
	sets: { Set },
	get_data: (string) -> Data?,
	available: { [string]: boolean? }?
): string?
	if not config.badges then
		return nil
	end
	local best: string?
	local best_tier, best_remaining = 0, math.huge
	for _, set in sets do
		const name = set.Name
		const field = if set.Task and set.Task.Type == "Collect Pollen" then set.Task.Zone or field_name(name) else nil
		if not field or (available and not available[field]) or not allowed(name, config.badges_bl) then
			continue
		end
		const data = get_data(name)
		if not data or data.Collectible or not data.NextTier then
			continue
		end
		const current_tier, left = tier(data), remaining(data)
		if left == math.huge then
			continue
		end
		local better = not best
		if best and config.badges_prio == "Highest Level" then
			better = current_tier > best_tier or (current_tier == best_tier and left < best_remaining)
		elseif best and config.badges_prio == "Lowest Level" then
			better = current_tier < best_tier or (current_tier == best_tier and left < best_remaining)
		elseif best then
			better = left < best_remaining or (left == best_remaining and current_tier < best_tier)
		end
		if better then
			best, best_tier, best_remaining = field, current_tier, left
		end
	end
	return best
end

const function Claimable(config: Config, sets: { Set }, get_data: (string) -> Data?): { string }
	const result = {}
	if not config.badges_claim then
		return result
	end
	for _, set in sets do
		const data = get_data(set.Name)
		if data and data.Collectible then
			table.insert(result, set.Name)
		end
	end
	return result
end

return {
	FieldName = field_name,
	Allowed = allowed,
	Field = Field,
	Claimable = Claimable,
}
