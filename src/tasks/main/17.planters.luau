const Types = require("@s/types")
const Manager = require("@s/core/manager")

const State = require("@s/state")
const Context = State.Context

const Config = require("@s/core/config")
const StateConfig = Config.State

const GetPlanters = require("@s/remotes").GetPlanters
const RetryAt = require("@s/features/planters").RetryAt

const Quests = require("@s/features/quests")
const QuestPlanters = require("@s/features/planters/quests")

const Nectars = require("@s/utils/constants/planters/nectars")
const NectarPresets = require("@s/utils/constants/planters/nectar_presets")

type Method = {
	read Check: () -> string?,
	read Harvest: (planters: { Types.Planter }) -> boolean,
	read Plant: () -> boolean,
}

const methods: { [string]: Method? } = {
	Nectar = require("@s/features/planters/nectar"),
	Cycles = require("@s/features/planters/cycles"),
	Manual = require("@s/features/planters/manual"),
}

const CHECK_INTERVAL = 1
local next_wake = 0

const function disable(id: string, title: string, message: string)
	Config.Set(id, false)
	const notify = assert(State.Notify)
	notify(title, message)
end

Manager.Add("planters", function()
	if os.clock() < next_wake then
		return true
	end

	const method = if StateConfig.planters_enabled then methods[StateConfig.planters_method] else nil
	const use_quests = StateConfig.quest_enabled and StateConfig.quest_planters

	--config
	const err = if method then method.Check() else nil

	if err then
		disable("planters_enabled", "Auto Planters", err)
		return false
	end

	if use_quests and not next(StateConfig.quest_allowed_planters) then
		disable("quest_planters", "Auto Quest Planters", "You must select at least one planter")
		return false
	end

	local quests: { Types.QuestData } = {}
	if use_quests then
		Quests.Refresh()
		quests = Quests.State.Planters
	end

	--harvest
	if QuestPlanters.Harvest(quests) then
		return false
	end

	if method then
		const own: { Types.Planter } = {}
		for _, planter in GetPlanters() do
			if not QuestPlanters.IsForQuests(planter, quests) then
				table.insert(own, planter)
			end
		end

		if method.Harvest(own) then
			return false
		end
	end

	--plant
	if not QuestPlanters.Plant(quests) or method and not method.Plant() or Context.Cancelled then
		return false
	end

	next_wake = os.clock() + CHECK_INTERVAL
	return true
end, nil, { "Passive" })

const function refresh()
	next_wake = 0
	table.clear(RetryAt)

	const enabled = StateConfig.planters_enabled
	const method = StateConfig.planters_method

	const farm_field = method == "Nectar" and StateConfig.planters_nectar_farm_field
		or method == "Manual" and StateConfig.planters_manual_farm_field

	const t1 = State.Task1
	Manager.Cancel("planters", enabled or StateConfig.quest_planters, t1, "Cancelled", true)
	Manager.Cancel("planter_field", enabled and farm_field, t1, "Cancelled", true)
end

Config.OnChange("quest_planters", refresh)
Config.OnChange("quest_allowed_planters", refresh)

for id in Config.Defaults do
	if
		id == "planters_enabled"
		or id == "planters_method"
		or id:find("planters_manual_")
		or id:find("planters_cycles_")
		or id:find("planters_nectar_")
	then
		Config.OnChange(id, refresh)
	end
end

Config.OnChange("planters_nectar_preset", function(value, _old, loaded)
	if not loaded then
		const preset = if type(value) == "string" then NectarPresets[value] else nil

		if preset then
			for priority, nectar in preset do
				const key = `planters_nectar_{string.lower(nectar.Name)}`
				Config.Set(key, true, true)
				Config.Set(key .. "_p", priority, true)
				Config.Set(key .. "_min", nectar.Minimum, true)
			end
		end
	end

	refresh()
end)

const function set_custom(_value: Types.ConfigValue?, _old: Types.ConfigValue?, loaded: boolean?)
	if not loaded then
		Config.Set("planters_nectar_preset", "Custom", true)
	end

	refresh()
end

for _, nectar in Nectars do
	const key = `planters_nectar_{string.lower(nectar)}`
	Config.OnChange(key, set_custom)
	Config.OnChange(key .. "_p", set_custom)
	Config.OnChange(key .. "_min", set_custom)
end

refresh()
return nil
