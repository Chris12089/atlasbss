const Types = require("@s/types")
const Values = require("@s/core/config").Values

const Planters = require("@s/features/planters")
const PlantersState = Planters.State

const Harvesting = require("@s/features/planters/harvest")
const Planting = require("@s/features/planters/plant")
const Travel = require("@s/movement/pathfinding/travel")

const function Check(): string?
	local can_harvest_any, can_plant_any = false, false

	for planter_index = 1, 3 do
		const prefix = `planters_manual_planter{planter_index}_`
		can_plant_any = can_plant_any or Values[prefix .. "plant"] == true

		if Values[prefix .. "harvest"] then
			const config = Harvesting.GetConfig(prefix)
			if not config.AtPercentage and not config.AfterTime then
				return `You must select a harvest condition for planter {planter_index}`
			end
			can_harvest_any = true
		end
	end

	if not can_harvest_any then
		return "You must enable at least one planter to harvest"
	elseif not can_plant_any then
		return "You must enable at least one planter to plant"
	end
	return nil
end

const function Harvest(planters: { Types.Planter }): boolean
	const ready: { Types.Planter } = {}
	const added: { [Types.Planter]: boolean? } = {}

	for planter_index = 1, 3 do
		const prefix = `planters_manual_planter{planter_index}_`
		if not Values[prefix .. "harvest"] then
			continue
		end

		const name = Values[prefix .. "planter"]
		const config = Harvesting.GetConfig(prefix)

		for _, planter in planters do
			if
				not added[planter]
				and Harvesting.GetName(planter) == name
				and Harvesting.CanHarvest(planter, config)
				and Harvesting.IsGrown(planter, config)
			then
				added[planter] = true
				table.insert(ready, planter)
			end
		end
	end

	for _, planter in
		Travel.Sort(ready, function(planter: Types.Planter): Vector3
			return planter.Pos
		end)
	do
		if Harvesting.Harvest(planter) then
			return true
		end
	end

	return false
end

const function Plant(): boolean
	for planter_index = 1, 3 do
		if not Planting.CanPlant() then
			break
		end

		const prefix = `planters_manual_planter{planter_index}_`
		const name = Values[prefix .. "planter"]

		if not Values[prefix .. "plant"] or type(name) ~= "string" then
			continue
		end

		const fields: { string } = {}
		for field_index = 1, 4 do
			const field = Values[`{prefix}field{field_index}`]
			if type(field) == "string" and field ~= "None" then
				table.insert(fields, field)
			end
		end

		const last_field = PlantersState.LastFields[name]
		const last_index = if last_field then table.find(fields, last_field) else nil

		-- stylua: ignore start
		const next_field = fields[(last_index or 0) + 1] or fields[1]
		if not next_field then continue end
		-- stylua: ignore end

		const best_type, best_field = Planters.FindSpecific(name, next_field)
		if best_type and best_field and not Planting.Plant(best_type, best_field) then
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
