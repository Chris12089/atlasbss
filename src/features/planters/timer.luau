const Types = require("@s/types")
const FormatTime = require("@s/utils/format").FormatTime

const Config = require("@s/core/config")
const StateConfig = Config.State
const Values = Config.Values

const PlanterTypes = require("@s/remotes").PlanterTypes
const Field = require("@s/movement/field")

const PlantersState = require("@s/features/planters").State
const Harvesting = require("@s/features/planters/harvest")

const Quests = require("@s/features/quests")
const QuestPlanters = require("@s/features/planters/quests")

const function get_config(planter: Types.Planter): Types.HarvestConfig?
	const method = StateConfig.planters_method

	if method == "Nectar" then
		return Harvesting.GetConfig("planters_nectar_")
	elseif method == "Manual" then
		const name = Harvesting.GetName(planter)

		for planter_index = 1, 3 do
			const prefix = `planters_manual_planter{planter_index}_`
			if Values[prefix .. "harvest"] and Values[prefix .. "planter"] == name then
				return Harvesting.GetConfig(prefix)
			end
		end
	end

	return nil
end

const function get_time_left(planter: Types.Planter): number?
	if not StateConfig.planters_enabled then
		return nil
	end

	if
		StateConfig.quest_enabled
		and StateConfig.quest_planters
		and QuestPlanters.IsForQuests(planter, Quests.State.Planters)
	then
		return nil
	end

	if StateConfig.planters_method == "Cycles" then
		const cycle, started = PlantersState.Cycle, PlantersState.CycleStarted
		if not cycle or not started then
			return nil
		end

		const config = Harvesting.GetConfig(`planters_cycles_cycle{cycle}_`)
		if not config.AfterTime or config.IgnoreSmoking and Harvesting.IsSmoking(planter) then
			return nil
		end

		return math.max(config.Hours * 3600 - (os.time() - started), 0)
	end

	const config = get_config(planter)
	const data = PlanterTypes[planter.Type]

	if not config or not config.AfterTime or not data then
		return nil
	end

	if config.IgnoreSmoking and Harvesting.IsSmoking(planter) then
		return nil
	end

	if Harvesting.CanHarvest(planter, config) and Harvesting.IsGrown(planter, config) then
		return nil
	end

	const fully_grown = Harvesting.FullyGrownOnly[planter.Type] == true
	local target = if fully_grown then data.MaxGrowth else math.min(config.Hours * 3600, data.MaxGrowth)

	if config.AtPercentage and not fully_grown then
		target = math.min(target, data.MaxGrowth * config.Percentage / 100)
	end

	return math.max(target - planter.GrowthPercent * data.MaxGrowth, 0)
end

const function GetTimer(planter: Types.Planter): string
	const time_left = get_time_left(planter)

	if time_left then
		return `{FormatTime(time_left)} left`
	end

	const percent = math.floor(planter.GrowthPercent * 1000) / 10
	return `{string.format("%.1f", percent)}%`
end

const function GetText(planter: Types.Planter): string
	const name = Harvesting.GetName(planter)
	const field = Field.Find(planter.Pos) or "Unknown Field"
	return `{name}: {GetTimer(planter)} ({field})`
end

return {
	GetTimer = GetTimer,
	GetText = GetText,
}
