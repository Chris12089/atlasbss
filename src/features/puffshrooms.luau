type Config = {
	read puffs_enabled: boolean?,
	read puffs_high_lvl_priority: boolean?,
	read puffs_maintain: boolean?,
	read puffs_min_lvl: number?,
	read puffs_max_lvl: number?,
	read puffs_min_time: number?,
	read puffs_min_rarity: string?,
	read puffs_fields_bl: { [string]: boolean? }?,
	read puffs_priority_fields: { [string]: boolean? }?,
}

export type Puff = {
	Model: Model?,
	Field: string,
	Position: Vector3,
	Rarity: string?,
	Level: number?,
	Remaining: number?,
}

export type PuffQuest = { read Field: string?, read Rarity: string?, read Level: number? }

const RARITIES: { [string]: number } = { Common = 1, Rare = 2, Epic = 3, Legendary = 4, Mythic = 5 }

const function rarity(name: string?): string?
	if type(name) ~= "string" then
		return nil
	end
	for _, value in { "Mythic", "Legendary", "Epic", "Rare", "Common" } do
		if name:lower():find(value:lower(), 1, true) then
			return value
		end
	end
	return nil
end

const function rank(name: string?): number
	return if name then RARITIES[name] or 0 else 0
end

const function number(value: unknown): number?
	return if type(value) == "number"
			and value == value
			and value > -math.huge
			and value < math.huge
		then value
		else nil
end

const function time(text: string?): number?
	if type(text) ~= "string" then
		return nil
	end
	local minutes, seconds = text:match("(%d+)%s*:%s*(%d%d)")
	if minutes and seconds then
		const m, s = tonumber(minutes), tonumber(seconds)
		return if m and s then m * 60 + s else nil
	end
	local amount = text:match("(%d+)%s*[sS]")
	return if amount then tonumber(amount) else nil
end

const function level(text: string?): number?
	if type(text) ~= "string" then
		return nil
	end
	local value = text:match("[Ll][Vv][Ll]%s*%.?%s*(%d+)") or text:match("[Ll]evel%s*(%d+)")
	return if value then tonumber(value) else nil
end

const function quest_match(puff: Puff, quests: { read PuffQuest }): boolean
	for _, quest in quests do
		if quest.Field and quest.Field ~= puff.Field then
			continue
		end
		if quest.Rarity and (not puff.Rarity or rank(puff.Rarity) < rank(quest.Rarity)) then
			continue
		end
		if quest.Level and (not puff.Level or puff.Level < quest.Level) then
			continue
		end
		return true
	end
	return false
end

const function global_match(config: Config, puff: Puff): boolean
	if not config.puffs_enabled or (config.puffs_fields_bl and config.puffs_fields_bl[puff.Field]) then
		return false
	end
	const minimum = config.puffs_min_lvl
	const maximum = config.puffs_max_lvl
	if puff.Level and ((minimum and puff.Level < minimum) or (maximum and puff.Level > maximum)) then
		return false
	end
	if not puff.Level and minimum and minimum > 1 then
		return false
	end
	local min_rarity = config.puffs_min_rarity
	if min_rarity and rank(min_rarity) > 1 and (not puff.Rarity or rank(puff.Rarity) < rank(min_rarity)) then
		return false
	end
	local min_time = config.puffs_min_time
	if puff.Remaining and min_time and puff.Remaining < min_time then
		return false
	end
	return true
end

const function Select(
	config: Config,
	puffs: { Puff },
	quests: { read PuffQuest }?,
	position: Vector3?,
	blessing: number?
): Puff?
	if config.puffs_enabled and config.puffs_maintain and (blessing or 0) >= 100 and not (quests and #quests > 0) then
		return nil
	end
	local best: Puff?
	local best_distance = math.huge
	for _, puff in puffs do
		const from_quest = if quests and #quests > 0 then quest_match(puff, quests) else false
		if not global_match(config, puff) and not from_quest then
			continue
		end
		const dx = if position then puff.Position.X - position.X else 0
		const dz = if position then puff.Position.Z - position.Z else 0
		const distance = dx * dx + dz * dz
		const priority = if config.puffs_priority_fields then config.puffs_priority_fields[puff.Field] else nil
		local previous_priority = if best and config.puffs_priority_fields
			then config.puffs_priority_fields[best.Field]
			else nil
		if
			not best
			or (priority and not previous_priority)
			or (not priority and not previous_priority or priority and previous_priority)
				and (config.puffs_high_lvl_priority and (puff.Level or 0) > (best.Level or 0) or (not config.puffs_high_lvl_priority or (puff.Level or 0) == (best.Level or 0)) and distance < best_distance)
		then
			best, best_distance = puff, distance
		end
	end
	return best
end

return {
	Rarity = rarity,
	Rank = rank,
	Number = number,
	Time = time,
	Level = level,
	QuestMatch = quest_match,
	GlobalMatch = global_match,
	Select = Select,
}
