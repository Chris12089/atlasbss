const Types = require("@s/types")
const Config = require("@s/core/config")
const StateConfig = Config.State

const Hive = require("@s/features/hive")
const Core = require("@s/features/hive_core")

export type Mode = "jelly" | "mutations"

--- What a click on a bee means: "free" can be selected, "done" needs nothing, "keep" must not be touched.
export type Status = "free" | "done" | "keep"

const SETTINGS: { [Mode]: string } = {
	jelly = "hive_rj_slots",
	mutations = "hive_mutations_slots",
}

const function Selected(mode: Mode): { [string]: boolean? }
	const value = Config.Values[SETTINGS[mode]]
	return if type(value) == "table" then value :: any else {}
end

const function Check(mode: Mode, bee: Core.Bee): (Status, string?)
	if mode == "mutations" then
		return if Core.HasMutation(bee, StateConfig.hive_mutation_types :: any) then "done" else "free", nil
	end

	const rarity = Hive.Rarity(bee.Type)
	const action = Core.Jelly(
		bee,
		rarity,
		StateConfig.hive_rj_bee,
		StateConfig.hive_rj_gifted,
		StateConfig.hive_rj_mythic,
		StateConfig.hive_rj_replace_gifted,
		false
	)
	if action == "roll" then
		return "free", nil
	elseif action == "done" then
		return "done", nil
	end
	return "keep", Core.KeepReason(bee, rarity, StateConfig.hive_rj_replace_gifted)
end

const function Toggle(mode: Mode, key: string)
	const value = table.clone(Selected(mode))
	value[key] = not value[key] or nil
	Config.Set(SETTINGS[mode], value :: Types.ConfigValue)
end

const function Clear(mode: Mode)
	Config.Set(SETTINGS[mode], {} :: Types.ConfigValue)
end

--- The selected bees as they are in the hive now, for the text in the menu and the question before it starts.
const function Names(mode: Mode): { string }
	const names = {}
	for _, slot in Core.Slots(Selected(mode)) do
		const bee = Hive.Bee(slot)
		if bee then
			table.insert(names, Core.Title(bee))
		end
	end
	return names
end

const function Confirm(mode: Mode): string
	const names = Names(mode)
	if #names == 0 then
		return "No bees are selected. Use Select Bees first."
	end

	const list = Core.Count(names)
	if mode == "jelly" then
		return `This replaces for good: {list}. Click again to start.`
	end
	return `This feeds berries to: {list}. Click again to start.`
end

return {
	Settings = SETTINGS,
	Selected = Selected,
	Check = Check,
	Toggle = Toggle,
	Clear = Clear,
	Names = Names,
	Confirm = Confirm,
}
