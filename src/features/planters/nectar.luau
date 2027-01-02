const Types = require("@s/types")
const Field = require("@s/movement/field")
const FieldNames = Field.FieldNames
const GetPlanters = require("@s/remotes").GetPlanters

const Config = require("@s/core/config")
const StateConfig = Config.State
const Values = Config.Values

const Planters = require("@s/features/planters")
const PlantersState = Planters.State

const Harvesting = require("@s/features/planters/harvest")
const Planting = require("@s/features/planters/plant")

const NectarFields = require("@s/utils/constants/planters/nectar_fields")
const Nectars = require("@s/utils/constants/planters/nectars")

const function Check(): string?
	if not next(StateConfig.planters_nectar_allowed_planters) then
		return "You must select at least one planter"
	end

	if not StateConfig.planters_nectar_harvest_at_percentage and not StateConfig.planters_nectar_harvest_after_time then
		return "You must select a harvest condition"
	end

	for _, nectar in Nectars do
		if Values[`planters_nectar_{string.lower(nectar)}`] then
			return nil
		end
	end

	return "You must select at least one nectar type"
end

const function Harvest(planters: { Types.Planter }): boolean
	const config = {
		AtPercentage = StateConfig.planters_nectar_harvest_at_percentage,
		Percentage = StateConfig.planters_nectar_harvest_at,
		AfterTime = StateConfig.planters_nectar_harvest_after_time,
		Hours = StateConfig.planters_nectar_time_to_harvest,
		IgnoreSmoking = StateConfig.planters_nectar_ignore_smoking,
	}

	for _, planter in planters do
		if
			Harvesting.CanHarvest(planter, config)
			and Harvesting.IsGrown(planter, config)
			and Harvesting.Harvest(planter)
		then
			return true
		end
	end

	return false
end

type WantedNectar = {
	Name: string,
	Hours: number,
	Low: boolean,
	Priority: number,
}

const function find_best(): (Types.PlanterTypeName?, string?, string?)
	const wanted: { WantedNectar } = {}

	for _, nectar in Nectars do
		-- stylua: ignore start
		const key = `planters_nectar_{string.lower(nectar)}`
		if not Values[key] then continue end
		-- stylua: ignore end

		local growing = 0
		for _, planter in GetPlanters() do
			const field = Field.Find(planter.Pos)

			if field and Planters.GetNectar(field) == nectar then
				growing += 1
			end
		end

		const hours = Planters.GetNectarHours(nectar)
		const low = hours < (Values[key .. "_min"] :: number)

		if growing == 0 or growing == 1 and low then
			table.insert(wanted, {
				Name = nectar,
				Hours = hours,
				Low = low,
				Priority = Values[key .. "_p"] :: number,
			})
		end
	end

	table.sort(wanted, function(a: WantedNectar, b: WantedNectar)
		if a.Low ~= b.Low then
			return a.Low
		elseif a.Low and a.Priority ~= b.Priority then
			return a.Priority < b.Priority
		end

		return a.Hours < b.Hours
	end)

	const available = Planters.GetAvailable(StateConfig.planters_nectar_allowed_planters)

	for _, nectar in wanted do
		const name = nectar.Name
		const fields = {}

		for _, field in NectarFields[name] or {} do
			if FieldNames[field] and not StateConfig.planters_nectar_fields_bl[field] then
				table.insert(fields, field)
			end
		end

		--with only one field there is no other one to switch to
		if not StateConfig.planters_nectar_ignore_field_degradation and #fields > 1 then
			const last = PlantersState.LastFields[name]
			const index = if last then table.find(fields, last) else nil

			if index then
				table.remove(fields, index)
			end
		end

		const best_type, best_field = Planters.FindBest(available, fields, name)
		if best_type and best_field then
			return best_type, best_field, name
		end
	end

	return nil, nil, nil
end

const function Plant(): boolean
	while Planting.CanPlant() do
		const best_type, best_field, nectar = find_best()
		if not best_type or not best_field then
			break
		end

		if not Planting.Plant(best_type, best_field, nectar) then
			return false
		end
	end

	return true
end

return {
	Check = Check,
	Harvest = Harvest,
	Plant = Plant,
}
