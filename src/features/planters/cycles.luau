const Types = require("@s/types")
const Values = require("@s/core/config").Values

const GetPlanters = require("@s/remotes").GetPlanters
const Planters = require("@s/features/planters")
const PlantersState = Planters.State

const Harvesting = require("@s/features/planters/harvest")
const Planting = require("@s/features/planters/plant")

const CYCLE_AMOUNT = 5
local current_cycle: number?
local skipped_cycle: number?

const function get_cycle_planter(cycle: number, planter_index: number): string?
	const name = Values[`planters_cycles_cycle{cycle}_planter{planter_index}`]
	return if type(name) == "string" and name ~= "None" then name else nil
end

const function has_planters(cycle: number): boolean
	for planter_index = 1, 3 do
		if get_cycle_planter(cycle, planter_index) then
			return true
		end
	end

	return false
end

const function get_next_cycle(last: number): number?
	local cycle = last

	for _ = 1, CYCLE_AMOUNT do
		cycle = cycle % CYCLE_AMOUNT + 1

		if has_planters(cycle) then
			return cycle
		end
	end

	return nil
end

const function is_cycle_done(cycle: number, planters: { Types.Planter }): boolean
	const config = Harvesting.GetConfig(`planters_cycles_cycle{cycle}_`)

	if config.AfterTime and os.time() - (PlantersState.CycleStarted or 0) > config.Hours * 3600 then
		return true
	elseif not config.AtPercentage then
		return false
	end

	for _, planter in planters do
		if planter.GrowthPercent * 100 < config.Percentage then
			return false
		end
	end

	return true
end

const function Check(): string?
	if not get_next_cycle(0) then
		return "You must select at least one planter"
	end

	for index = 1, CYCLE_AMOUNT do
		const config = Harvesting.GetConfig(`planters_cycles_cycle{index}_`)

		if has_planters(index) and not config.AtPercentage and not config.AfterTime then
			return `You must select a harvest condition for cycle {index}`
		end
	end

	return nil
end

const function Harvest(planters: { Types.Planter }): boolean
	const saved = PlantersState.Cycle
	const last = if saved and has_planters(saved) then saved else nil

	const done = not last or is_cycle_done(last, planters)
	if not done then
		skipped_cycle = nil
	end

	current_cycle = if done then get_next_cycle(skipped_cycle or saved or 0) else last

	const current = last or current_cycle
	if not done or not current then
		return false
	end

	const config = Harvesting.GetConfig(`planters_cycles_cycle{current}_`)
	for _, planter in planters do
		if
			Harvesting.CanHarvest(planter, config)
			and (last or Harvesting.IsGrown(planter, config))
			and Harvesting.Harvest(planter)
		then
			return true
		end
	end

	return false
end

const function Plant(): boolean
	const cycle = current_cycle
	if not cycle then
		return true
	end

	local found = false
	for planter_index = 1, 3 do
		if not Planting.CanPlant() then
			return true
		end

		const name = get_cycle_planter(cycle, planter_index)
		const field = Values[`planters_cycles_cycle{cycle}_field{planter_index}`]

		if not name or type(field) ~= "string" then
			continue
		end

		const best_type, best_field = Planters.FindSpecific(name, field)
		if not best_type or not best_field then
			continue
		end

		found = true
		if not Planting.Plant(best_type, best_field, `Cycle {cycle}`) then
			return false
		end

		skipped_cycle = nil
		PlantersState.Cycle = cycle
		PlantersState.CycleStarted = os.time()
		Planters.SaveState()
	end

	--none of its planters are available, go on with the next cycle
	if not found and #GetPlanters() == 0 then
		skipped_cycle = cycle
	end

	return true
end

return {
	Check = Check,
	Harvest = Harvest,
	Plant = Plant,
}
