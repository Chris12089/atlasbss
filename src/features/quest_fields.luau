local function selectField(tasks, available, groups, preferred, current, boost, seasonal)
	local candidates = {}
	for _, task in ipairs(tasks) do
		if task.Type ~= "Farm" and task.Type ~= "Goo" then
			continue
		end
		local fields = {}
		if task.Field then
			fields = { task.Field }
		elseif task.Color and groups[task.Color] then
			fields = groups[task.Color]
			local choice = preferred[task.Color]
			if choice and available[choice] and table.find(fields, choice) then
				fields = { choice }
			end
		end
		for _, field in ipairs(fields) do
			if not available[field] then
				continue
			end
			local entry = candidates[field]
			if not entry then
				entry = { count = 0, seasonal = 0, boost = boost(field) }
				candidates[field] = entry
			end
			entry.count += 1
			if seasonal and task.Theme == "Xmas" then
				entry.seasonal += 1
			end
		end
	end

	local best
	local function better(field, other)
		local a, b = candidates[field], candidates[other]
		if a.seasonal ~= b.seasonal then
			return a.seasonal > b.seasonal
		end
		if a.boost ~= b.boost then
			return a.boost > b.boost
		end
		if a.count ~= b.count then
			return a.count > b.count
		end
		if field == current or other == current then
			return field == current
		end
		return field < other
	end
	for field in pairs(candidates) do
		if not best or better(field, best) then
			best = field
		end
	end
	return best
end

local function activeBoost(tile, now)
	if not tile or type(tile.TimerStart) ~= "number" or type(tile.TimerDur) ~= "number"
		or tile.TimerStart > now or tile.TimerStart + tile.TimerDur <= now then
		return 0
	end
	return if type(tile.Combo) == "number" then math.clamp(tile.Combo, 1, 4) else 1
end

return { Select = selectField, ActiveBoost = activeBoost }
