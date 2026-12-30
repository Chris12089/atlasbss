const Types = require("@s/types")
const StateCofig = require("@s/core/config").Values
const Items = require("@s/listeners/state").Items

const State = require("@s/state")
const Context = State.Context

const Planters = require("@s/features/planters")
const PlantersState = Planters.State
const RetryAt = Planters.RetryAt

const Services = require("@s/services")
const Heartbeat = Services.RunService.Heartbeat
const WaitWhile = Services.WaitWhile

const Remotes = require("@s/remotes")
const PlanterTypes = Remotes.PlanterTypes

const Field = require("@s/movement/field")
const Move = require("@s/movement").Move
const Travel = require("@s/movement/pathfinding/travel")
const Farm = require("@s/tasks").Farm

const FULLY_GROWN_ONLY: { [string]: boolean? } = {
	Ticket = true,
	Sticker = true,
	Festive = true,
}

export type HarvestConfig = {
	AtPercentage: boolean,
	Percentage: number,
	AfterTime: boolean,
	Hours: number,
	IgnoreSmoking: boolean,
}

const function GetName(planter: Types.Planter): string
	const data = PlanterTypes[planter.Type]
	return if data then data.DisplayName else planter.Type
end

const function GetConfig(prefix: string): HarvestConfig
	return {
		AtPercentage = StateCofig[prefix .. "harvest_at_percentage"] == true,
		Percentage = StateCofig[prefix .. "harvest_at"] :: number,
		AfterTime = StateCofig[prefix .. "harvest_after_time"] == true,
		Hours = StateCofig[prefix .. "time_to_harvest"] :: number,
		IgnoreSmoking = StateCofig[prefix .. "ignore_smoking"] == true,
	}
end

const function IsSmoking(planter: Types.Planter): boolean
	return planter.Puffshroom or planter.BulbPart.PuffshroomSpores.Enabled
end

const function IsGrown(planter: Types.Planter, config: HarvestConfig): boolean
	const growth = planter.GrowthPercent
	if growth >= 1 then
		return true
	end

	if config.AtPercentage and growth * 100 >= config.Percentage then
		return true
	end

	if config.AfterTime then
		const data = PlanterTypes[planter.Type]

		if data then
			const hours = growth * data.MaxGrowth / 3600
			return hours >= config.Hours
		end
	end

	return false
end

const function CanHarvest(planter: Types.Planter, config: HarvestConfig): boolean
	if config.IgnoreSmoking and IsSmoking(planter) then
		return false
	end

	if FULLY_GROWN_ONLY[planter.Type] then
		return planter.GrowthPercent >= 1
	end

	return true
end

const function Harvest(planter: Types.Planter): boolean
	if Context.Cancelled or os.clock() < (RetryAt[planter.ActorID] or 0) then
		return false
	end

	const name = GetName(planter)
	const field = Field.Find(planter.Pos)

	if not field then
		const console = assert(State.Console)
		console.Warn("Failed to find field for", name)

		RetryAt[planter.ActorID] = os.clock() + 60
		return false
	end

	const console = assert(State.Console)
	console.Status(nil, "Harvesting", name, "in", field)

	if not Move(planter.Pos, name) then
		if not Context.Cancelled then
			RetryAt[planter.ActorID] = os.clock() + 60
			console.Warn("Failed to reach", name, "in", field)
		end

		return false
	end

	if planter.Active then
		planter.Collected = true
		Remotes.Event.PlanterModelCollect(planter.ActorID)

		WaitWhile(function()
			return not Context.Cancelled and planter.Active == true
		end, 10)
	end

	if planter.Active then
		if not Context.Cancelled then
			RetryAt[planter.ActorID] = os.clock() + 60
			console.Warn("Failed to harvest", name, "in", field)
		end

		planter.Collected = nil
		return false
	end

	PlantersState.LastFields[name] = field
	PlantersState.QuestFields[planter.Type] = nil
	const nectar = Planters.GetNectar(field)

	if nectar then
		PlantersState.LastFields[nectar] = field
	end

	Planters.SaveState()
	Field.Set(field)

	const options: Types.Context = {
		NoFarm = true,
		LootOnly = true,
		LootTreats = true,
		IgnorePrioBuff = true,

		SkipFlower = true,
		SkipMask = true,
		SkipMats = true,
		SkipConvert = true,
		SkipStatus = true,
	}

	const bucket = assert(Items.Field[field])
	const end_time = os.clock() + 8
	local last_loot: number?

	while not Context.Cancelled and os.clock() < end_time do
		if next(bucket.Sticker) or next(bucket.ItemToken) then
			last_loot = os.clock()
		elseif last_loot and os.clock() - last_loot > 0.5 then
			break
		end

		Farm(options)
		Heartbeat:Wait()
	end

	--todo webhook.stats["Total Planters"] += 1
	return true
end

--- Harvests the first one of the shortest trip around all of them
const function HarvestAny(planters: { Types.Planter }): boolean
	const now = os.clock()
	const ready: { Types.Planter } = {}

	for _, planter in planters do
		if now >= (RetryAt[planter.ActorID] or 0) then
			table.insert(ready, planter)
		end
	end

	for _, planter in
		Travel.Sort(ready, function(planter: Types.Planter): Vector3
			return planter.Pos
		end)
	do
		if Harvest(planter) then
			return true
		end
	end

	return false
end

return {
	GetName = GetName,
	GetConfig = GetConfig,

	IsSmoking = IsSmoking,
	IsGrown = IsGrown,
	FullyGrownOnly = FULLY_GROWN_ONLY,

	CanHarvest = CanHarvest,
	HarvestAny = HarvestAny,
}
