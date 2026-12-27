const Types = require("@s/types")
const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const State = require("@s/state")
const Context = State.Context
const Field = require("@s/movement/field")
const Movement = require("@s/movement")
const Planters = require("@s/features/planters")
const Rewards = require("@s/features/planter_rewards")
const RewardStore = require("@s/features/planter_rewards_store")
const Remotes = require("@s/remotes")
const Services = require("@s/services")

const FAILURE_COOLDOWN = 15
const MAX_PLANTERS = 3
const observations: { [number | string]: number? } = {}
const failures: { [string]: number? } = {}
const last_fields: { [string]: string? } = {}
const cycle_seen: { [number]: boolean? } = {}
const cycle_done: { [number]: boolean? } = {}
local cycle: number?
local cycle_signature: string?

const function config(): Planters.PlanterConfig
	return Config.Values
end

const function field_position(name: string): Vector3?
	const field = workspace.FlowerZones:FindFirstChild(name)
	return if field and field:IsA("BasePart") then field.Position else nil
end

const function field_name(planter: Types.PlanterData): string?
	return Planters.Field(planter, Field.Find)
end

const function active_planters(): { Types.PlanterData }
	const result = {}
	for _, planter in Remotes.GetPlanters() do
		if Planters.Active(planter) then
			table.insert(result, planter)
		end
	end
	return result
end

const function observe(planters: { Types.PlanterData }, now: number)
	const present: { [number | string]: boolean? } = {}
	for _, planter in planters do
		const id = planter.ActorID
		present[id] = true
		if not observations[id] then
			observations[id] = now
		end
		RewardStore.Observe(id, planter.Type, field_name(planter), planter.GrowthPercent)
	end
	for id in observations do
		if not present[id] then
			observations[id] = nil
		end
	end
end

const function elapsed(planter: Types.PlanterData, now: number): number?
	const since = observations[planter.ActorID]
	return if since then math.max(0, now - since) else nil
end

const function retry_key(kind: string, name: string?, field: string?): string
	return kind .. ":" .. (name or "") .. ":" .. (field or "")
end

const function failed(key: string, now: number): boolean
	const at = failures[key]
	if at and now - at < FAILURE_COOLDOWN then
		return true
	end
	if at then
		failures[key] = nil
	end
	return false
end

const function mark_failed(key: string, now: number)
	failures[key] = now
end

const function reusable(name: string?): boolean
	const definition = Planters.Definition(name)
	if not definition then
		return false
	end
	const data = Remotes.PlanterTypes.Get(definition.Internal)
	return if data and type(data.Reusable) == "boolean" then data.Reusable else definition.Reusable
end

const function inventory(name: string?): number
	const key = Planters.InventoryKey(name)
	return if key then (Remotes.Cache().Eggs[key] or 0) else 0
end

const function has_active(planters: { Types.PlanterData }, name: string?): boolean
	for _, planter in planters do
		if Planters.Matches(planter, name) then
			return true
		end
	end
	return false
end

const function match(
	planters: { Types.PlanterData },
	slot: Planters.Slot,
	claimed: { [Types.PlanterData]: boolean? }
): Types.PlanterData?
	local fallback: Types.PlanterData?
	for _, planter in planters do
		if claimed[planter] or not Planters.Matches(planter, slot.Planter) then
			continue
		end
		const field = field_name(planter)
		if field and table.find(slot.Fields, field) then
			return planter
		end
		if not field and not fallback then
			fallback = planter
		end
	end
	return fallback
end

const function occupied(planters: { Types.PlanterData }): { [string]: boolean? }
	const result = {}
	for _, planter in planters do
		const field = field_name(planter)
		if field then
			result[field] = true
		end
	end
	return result
end

const function position_for(field: string, index: number, planters: { Types.PlanterData }): Vector3?
	const base = field_position(field)
	if not base then
		return nil
	end
	const part = workspace.FlowerZones:FindFirstChild(field)
	const size = if part and part:IsA("BasePart") then part.Size else Vector3.new(100, 0, 100)
	const x = math.min(12, math.max(0, size.X * 0.5 - 3))
	const z = math.min(12, math.max(0, size.Z * 0.5 - 3))
	const offsets = { Vector3.new(x, 0, 0), Vector3.new(-x, 0, 0), Vector3.new(0, 0, z), Vector3.new(0, 0, -z) }
	const existing = {}
	for _, planter in planters do
		if field_name(planter) == field and planter.Pos then
			table.insert(existing, planter.Pos)
		end
	end
	if #existing == 0 then
		return base
	end

	for offset = 0, #offsets - 1 do
		const candidate = base + offsets[(index - 1 + offset) % #offsets + 1]
		local clear = true
		for _, pos in existing do
			if (candidate - pos).Magnitude < 10 then
				clear = false
				break
			end
		end
		if clear then
			return candidate
		end
	end
	return base
end

const function move_to(position: Vector3, name: string): boolean
	if not Movement.Move(position, name) then
		return false
	end
	if (State.Root.Position - position).Magnitude > 3 then
		return Movement.FarmParticle(position, 3)
	end
	return not Context.Cancelled
end

const function harvest(planter: Types.PlanterData, name: string?, now: number): boolean
	const id = planter.ActorID
	const key = retry_key("harvest", tostring(id))
	if failed(key, now) or not planter.Pos then
		return false
	end
	if not move_to(planter.Pos, name or "Planter") then
		mark_failed(key, now)
		return false
	end
	if Context.Cancelled then
		return false
	end

	RewardStore.Observe(id, planter.Type, field_name(planter), planter.GrowthPercent)
	Remotes.Event.PlanterModelCollect(id)
	const started = Services.WaitWhile(function()
		return not Context.Cancelled and Planters.Active(planter) and not planter.Collecting
	end, 4)
	if not started or Context.Cancelled then
		mark_failed(key, now)
		return false
	end
	if planter.Collecting then
		Services.WaitWhile(function()
			return not Context.Cancelled and Planters.Active(planter) and planter.Collecting ~= nil
		end, 8)
	end
	if not Planters.Active(planter) then
		RewardStore.Finish(id)
	end
	failures[key] = now
	return not Context.Cancelled
end

const function plant(name: string, field: string, index: number, planters: { Types.PlanterData }, now: number): boolean
	const display = Planters.DisplayName(name)
	if not display then
		return false
	end
	const key = retry_key("plant", display, field)
	if failed(key, now) or inventory(display) <= 0 or reusable(display) and has_active(planters, display) then
		return false
	end
	const position = position_for(field, index, planters)
	if not position or not move_to(position, field) then
		mark_failed(key, now)
		return false
	end
	if Context.Cancelled then
		return false
	end

	Remotes.Event.PlayerActivesCommand({ Name = display :: Types.PlanterName })
	const started = Services.WaitWhile(function()
		if Context.Cancelled then
			return false
		end
		for _, planter in active_planters() do
			if Planters.Matches(planter, display) and field_name(planter) == field then
				return false
			end
		end
		return true
	end, 4)
	if not started or Context.Cancelled then
		mark_failed(key, now)
		return false
	end
	failures[key] = nil
	return true
end

const function nectar_remaining(): { [string]: number? }
	const result = {}
	const now = workspace:GetServerTimeNow()
	for _, name in Planters.Nectars do
		const tile = Remotes.GetBuffTile(name .. " Nectar")
		if tile and type(tile.TimerStart) == "number" and type(tile.TimerDur) == "number" then
			result[name] = math.max(0, tile.TimerStart + tile.TimerDur - now)
		end
	end
	return result
end

const function nectar_slot(values: Planters.PlanterConfig, planter: string?, fields: { string }): Planters.Slot
	return {
		Index = 1,
		Planter = planter,
		Fields = fields,
		Harvest = true,
		Plant = true,
		Percentage = values.planters_nectar_harvest_atpercentage == true,
		At = if type(values.planters_nectar_harvest_at) == "number" then values.planters_nectar_harvest_at else 100,
		Time = values.planters_nectar_harvest_after_time == true,
		Hours = if type(values.planters_nectar_time_to_harvest) == "number"
			then values.planters_nectar_time_to_harvest
			else 2,
		IgnoreSmoking = values.planters_nectar_ignore_smoking == true,
	}
end

const function nectar_planter(values: Planters.PlanterConfig, choice: string, planters: { Types.PlanterData }): string?
	local best: string?
	local score = -math.huge
	const eggs = Remotes.Cache().Eggs
	for index, definition in Planters.Definitions do
		const key = Planters.InventoryKey(definition.Name)
		if not Planters.Allowed(values, definition.Name) or not key or (eggs[key] or 0) <= 0 then
			continue
		end
		if reusable(definition.Name) and has_active(planters, definition.Name) then
			continue
		end
		const data = Remotes.PlanterTypes.Get(definition.Internal)
		const multipliers = if data then data.NectarMultipliers else nil
		const multiplier = if multipliers then multipliers[choice] else nil
		const value = (if type(multiplier) == "number" then multiplier else 1) * 100 - index
		if value > score then
			best = definition.Name
			score = value
		end
	end
	return best
end

const function nectar_fields(values: Planters.PlanterConfig, name: string, planters: { Types.PlanterData }): { string }
	const fields = {}
	const blacklist = values.planters_nectar_fields_bl
	const degraded = {}
	if values.planters_nectar_ignore_field_degradation ~= true then
		for _, planter in planters do
			const field = field_name(planter)
			if field and type(planter.FieldDeg) == "number" and planter.FieldDeg > 0.01 then
				degraded[field] = true
			end
		end
	end
	for _, field in Planters.NectarFields(name) do
		if
			Field.FieldNames[field]
			and not (type(blacklist) == "table" and blacklist[field])
			and not degraded[field]
		then
			table.insert(fields, field)
		end
	end
	return fields
end

const function run_slots(slots: { Planters.Slot }, planters: { Types.PlanterData }, now: number): boolean
	const claimed: { [Types.PlanterData]: boolean? } = {}
	const matched_slots: { [number]: boolean? } = {}
	for _, slot in slots do
		const planter = match(planters, slot, claimed)
		if planter then
			claimed[planter] = true
			matched_slots[slot.Index] = true
			if Planters.Ready(planter, slot, elapsed(planter, now)) then
				if harvest(planter, slot.Planter, now) then
					const field = field_name(planter)
					if field then
						last_fields[tostring(slot.Index) .. ":" .. (slot.Planter or "")] = field
					end
					return true
				end
			end
		end
	end

	if #planters >= MAX_PLANTERS then
		return true
	end
	for _, slot in slots do
		if not slot.Plant or not slot.Planter or matched_slots[slot.Index] then
			continue
		end
		const key = tostring(slot.Index) .. ":" .. slot.Planter
		const field = Planters.ChooseField(slot.Fields, occupied(planters), last_fields[key])
		if field and plant(slot.Planter, field, slot.Index, planters, now) then
			last_fields[key] = field
			return true
		end
	end
	return true
end

const function reset_cycle()
	cycle = nil
	cycle_signature = nil
	table.clear(cycle_seen)
	table.clear(cycle_done)
end

const function get_cycle(values: Planters.PlanterConfig, planters: { Types.PlanterData }): (number?, { Planters.Slot })
	const cycles = Planters.Cycles(values, Field.FieldNames)
	const signature = {}
	for _, index in cycles do
		for _, slot in Planters.Cycle(values, index, Field.FieldNames) do
			table.insert(signature, tostring(index) .. ":" .. (slot.Planter or "") .. ":" .. (slot.Fields[1] or ""))
		end
	end
	const key = table.concat(signature, "|")
	if key ~= cycle_signature then
		reset_cycle()
		cycle_signature = key
	end
	if #cycles == 0 then
		return nil, {}
	end
	if not cycle then
		cycle = cycles[1]
		for _, index in cycles do
			const slots = Planters.Cycle(values, index, Field.FieldNames)
			for _, slot in slots do
				if match(planters, slot, {}) then
					cycle = index
					return index, slots
				end
			end
		end
	end
	const current = cycle or cycles[1]
	return current, Planters.Cycle(values, current, Field.FieldNames)
end

const function run_cycles(values: Planters.PlanterConfig, planters: { Types.PlanterData }, now: number): boolean
	const index, slots = get_cycle(values, planters)
	if not index or #slots == 0 then
		return true
	end

	const claimed: { [Types.PlanterData]: boolean? } = {}
	local complete = true
	for _, slot in slots do
		const planter = match(planters, slot, claimed)
		if planter then
			claimed[planter] = true
			cycle_seen[slot.Index] = true
		elseif cycle_seen[slot.Index] then
			cycle_done[slot.Index] = true
		end
		if not cycle_done[slot.Index] then
			complete = false
		end
	end

	if complete then
		const cycles = Planters.Cycles(values, Field.FieldNames)
		const at = table.find(cycles, index) or 1
		cycle = cycles[at % #cycles + 1]
		table.clear(cycle_seen)
		table.clear(cycle_done)
		return true
	end

	for _, slot in slots do
		if cycle_done[slot.Index] then
			continue
		end
		const planter = match(planters, slot, {})
		if planter and Planters.Ready(planter, slot, elapsed(planter, now)) then
			if harvest(planter, slot.Planter, now) then
				if not Planters.Active(planter) then
					cycle_done[slot.Index] = true
				end
				return true
			end
		end
	end

	if #planters >= MAX_PLANTERS then
		return true
	end
	for _, slot in slots do
		if cycle_done[slot.Index] or match(planters, slot, claimed) or not slot.Planter then
			continue
		end
		const field = slot.Fields[1]
		if field and plant(slot.Planter, field, slot.Index, planters, now) then
			cycle_seen[slot.Index] = true
			return true
		end
	end
	return true
end

const function run_nectar(values: Planters.PlanterConfig, planters: { Types.PlanterData }, now: number): boolean
	const choices = Planters.NectarChoices(values, nectar_remaining())
	for _, planter in planters do
		const name = Planters.DisplayName(planter.Type)
		const field = field_name(planter)
		const blacklist = values.planters_nectar_fields_bl
		if
			name
			and field
			and Planters.Allowed(values, name)
			and not (type(blacklist) == "table" and blacklist[field])
		then
			const slot = nectar_slot(values, name, { field })
			if Planters.Ready(planter, slot, elapsed(planter, now)) and harvest(planter, name, now) then
				last_fields["nectar:" .. name] = field
				return true
			end
		end
	end

	if #planters >= MAX_PLANTERS then
		return true
	end
	for _, choice in choices do
		local active = false
		for _, planter in planters do
			const field = field_name(planter)
			if
				field
				and Planters.Allowed(values, Planters.DisplayName(planter.Type))
				and table.find(Planters.NectarFields(choice.Name), field)
			then
				active = true
				break
			end
		end
		if active then
			continue
		end

		const name = nectar_planter(values, choice.Name, planters)
		if not name then
			continue
		end
		const fields = nectar_fields(values, choice.Name, planters)
		const field = Planters.ChooseField(fields, occupied(planters), last_fields["nectar:" .. choice.Name])
		if field and plant(name, field, choice.Priority, planters, now) then
			last_fields["nectar:" .. choice.Name] = field
			return true
		end
	end
	return true
end

const function reward_candidates(values: Planters.PlanterConfig): { Rewards.Reward }
	const result = Rewards.Candidates(values, RewardStore.Timers(), RewardStore.Now())
	table.sort(result, function(a: Rewards.Reward, b: Rewards.Reward)
		const a_progress = Rewards.Progress(a, RewardStore.History(a.Planter))
		const b_progress = Rewards.Progress(b, RewardStore.History(b.Planter))
		if a_progress ~= b_progress then
			return a_progress > b_progress
		end
		if a.Chance ~= b.Chance then
			return a.Chance ~= true
		end
		return (table.find(Rewards.List, a) or 0) < (table.find(Rewards.List, b) or 0)
	end)
	return result
end

const function run_rewards(values: Planters.PlanterConfig, planters: { Types.PlanterData }, now: number): boolean
	local handled = false
	const candidates = reward_candidates(values)
	for _, planter in planters do
		const field = field_name(planter)
		if not field then
			continue
		end
		local wanted = false
		local matching = false
		for _, entry in candidates do
			if Rewards.Matches(planter.Type, entry.Planter) then
				wanted = true
				if Rewards.FieldMatches(entry, field, RewardStore.History(entry.Planter)) then
					matching = true
					break
				end
			end
		end
		if wanted then
			if matching then
				handled = true
				if not Rewards.Full(planter.GrowthPercent) then
					continue
				end
			elseif not Rewards.Full(planter.GrowthPercent) then
				continue
			end
			if harvest(planter, Planters.DisplayName(planter.Type), now) then
				return true
			end
		end
	end

	if #planters >= MAX_PLANTERS then
		return handled
	end
	const used = occupied(planters)
	for _, entry in candidates do
		const name = Rewards.DisplayName(entry.Planter)
		if inventory(name) <= 0 or has_active(planters, name) then
			continue
		end
		const field = Rewards.AvailableField(entry, Field.FieldNames, used, RewardStore.History(entry.Planter))
		if field and plant(name, field, #planters + 1, planters, now) then
			return true
		end
	end
	return handled
end

const function update_timers(planters: { Types.PlanterData }, now: number)
	for index = 1, 3 do
		const update = Config.GetUpdateEvent(`planter_timer{index}`)
		if not update then
			continue
		end
		const planter = planters[index]
		if not planter then
			update(`Planter {index}: None`)
		else
			const name = Planters.DisplayName(planter.Type) or planter.Type
			const growth = if type(planter.GrowthPercent) == "number"
				then math.floor(planter.GrowthPercent * 100)
				else 0
			const seen = elapsed(planter, now) or 0
			update(`Planter {index}: {name} ({growth}%, {math.floor(seen / 60)}m observed)`)
		end
	end
end

Manager.Add("planters", function()
	const values = config()
	const base_enabled = values.planters_enabled == true
	const monthly_enabled = values.planters_rewards_enabled == true
	const method = values.planters_method
	const now = os.clock()
	const planters = active_planters()
	observe(planters, now)
	update_timers(planters, now)

	if Remotes.StatTools.CheckIfRoboBearChallengeRoundIsRunning() then
		return true
	end
	if monthly_enabled and run_rewards(values, planters, now) then
		return true
	end
	if not base_enabled then
		return true
	end

	if method == "Manual" then
		return run_slots(Planters.Manual(values, Field.FieldNames), planters, now)
	elseif method == "Cycles" then
		return run_cycles(values, planters, now)
	elseif method == "Nectar" then
		return run_nectar(values, planters, now)
	end
	return true
end, nil, { "Passive" })

const function refresh()
	Manager.Cancel(
		"planters",
		Config.State.planters_enabled or Config.State.planters_rewards_enabled,
		State.Task1,
		"Cancelled"
	)
	if not Config.State.planters_enabled then
		reset_cycle()
	end
end

Manager.EnabledTasks.planters = true
refresh()
Config.OnChange("planters_enabled", refresh)
Config.OnChange("planters_rewards_enabled", refresh)
Config.OnChange("planters_method", reset_cycle)
return nil
