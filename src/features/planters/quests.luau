const Types = require("@s/types")
const StateConfig = require("@s/core/config").State
const Field = require("@s/movement/field")

const Remotes = require("@s/remotes")
const PlanterTypes = Remotes.PlanterTypes
const GetPlanters = Remotes.GetPlanters

const Planters = require("@s/features/planters")
const QuestFields = Planters.State.QuestFields

const Harvesting = require("@s/features/planters/harvest")
const Planting = require("@s/features/planters/plant")

const PlanterItems = require("@s/utils/constants/planters/planter_items")
const NectarFields = require("@s/utils/constants/planters/nectar_fields")
const Travel = require("@s/movement/pathfinding/travel")

const function is_for_quest(planter: Types.Planter, quest: Types.QuestData): boolean
	const field = Field.Find(planter.Pos)

	if quest.Type == "Planter Items" then
		const sources = if quest.Item then PlanterItems[quest.Item] else nil

		if sources then
			for _, source in sources do
				if
					(not source.Planter or source.Planter == planter.Type)
					and (not source.Fields or field and table.find(source.Fields, field))
				then
					return true
				end
			end
		end
	elseif quest.Type == "Planter Tokens" then
		const name = quest.Planter
		const data = PlanterTypes[planter.Type]

		const quest_field = not quest.Field or quest.Field == field
		const quest_planter = not name or name == "Planter" or data ~= nil and data.DisplayName == name

		return quest_field and quest_planter
	elseif quest.Type == "Planter Nectar" then
		return field ~= nil and Planters.GetNectar(field) == quest.NectarType
	end

	return false
end

const function can_harvest(planter: Types.Planter): boolean
	return planter.GrowthPercent >= 1
		and not (StateConfig.quest_planters_ignore_smoking and Harvesting.IsSmoking(planter))
end

const function is_wanted(planter: Types.Planter, quest: Types.QuestData): boolean
	-- stylua: ignore
	return is_for_quest(planter, quest)
		or quest.Type == "Planter Tokens" and can_harvest(planter)
end

const function IsForQuests(planter: Types.Planter, quests: { Types.QuestData }): boolean
	for _, quest in quests do
		if is_wanted(planter, quest) then
			return true
		end
	end

	return false
end

const function Harvest(quests: { Types.QuestData }): boolean
	const ready: { Types.Planter } = {}
	for _, planter in GetPlanters() do
		if not can_harvest(planter) then
			continue
		end

		for _, quest in quests do
			if is_wanted(planter, quest) then
				table.insert(ready, planter)
				break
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

const function find_best_item(item: string, available: Types.PlanterTypes): (Types.PlanterTypeName?, string?)
	const sources = PlanterItems[item]
	if not sources then
		return nil, nil
	end

	for _, source in sources do
		const name = source.Planter
		const fields = source.Fields or Field.AllFields
		const choices = if name then { [name] = available[name] } else available

		const best_type, best_field = Planters.FindBest(choices, fields)
		if best_type then
			return best_type, best_field
		end
	end

	return nil, nil
end

const function find_best_nectar(
	quest: Types.QuestData,
	available: Types.PlanterTypes
): (Types.PlanterTypeName?, string?)
	const nectar, progress = quest.NectarType, quest.Progress
	const fields = if nectar then NectarFields[nectar] else nil

	if not nectar or not progress or not fields then
		return nil, nil
	end

	--3 = total, 2 = done
	local remaining = progress[3] - progress[2]

	for _, planter in GetPlanters() do
		const data = PlanterTypes[planter.Type]

		if data and is_for_quest(planter, quest) then
			const multi = data.NectarMultipliers[nectar] or 1
			remaining -= data.MaxGrowth * multi
		end
	end

	if remaining <= 0 then
		return nil, nil
	end

	return Planters.FindBest(available, fields, nectar)
end

const function find_best(
	quest: Types.QuestData,
	allowed: { [string]: boolean? }
): (Types.PlanterTypeName?, string?, string?)
	local best_type, best_field
	local target

	if quest.Type == "Planter Items" and quest.Item then
		target = quest.Item
		best_type, best_field = find_best_item(quest.Item, Planters.GetAvailable(allowed))
	elseif quest.Type == "Planter Tokens" then
		local choices = allowed
		const name = quest.Planter

		if name and name ~= "Planter" then
			choices = { [name :: string] = allowed[name] }
		end

		const available = Planters.GetAvailable(choices)
		const fields = if quest.Field then { quest.Field } else Field.AllFields

		target = "Tokens"
		best_type, best_field = Planters.FindBest(available, fields)
	elseif quest.Type == "Planter Nectar" and quest.NectarType then
		target = quest.NectarType
		best_type, best_field = find_best_nectar(quest, Planters.GetAvailable(allowed))
	end

	return best_type, best_field, target
end

const function Plant(quests: { Types.QuestData }): boolean
	for _, quest in quests do
		for _ = 1, if quest.Type == "Planter Nectar" then 3 else 1 do
			if not Planting.CanPlant() then
				return true
			end

			const best_type, best_field, target = find_best(quest, StateConfig.quest_allowed_planters)
			if not best_type or not best_field then
				break
			end

			if not Planting.Plant(best_type, best_field, `{quest.Title}: {target}`) then
				return false
			end

			QuestFields[best_type] = best_field
			Planters.SaveState()
		end
	end

	return true
end

return {
	IsForQuests = IsForQuests,
	Harvest = Harvest,
	Plant = Plant,
}
