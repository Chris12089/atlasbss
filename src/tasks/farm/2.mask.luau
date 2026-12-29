const Manager = require("@s/core/manager")
const Equip = require("@s/features/equipment").Equip

const State = require("@s/state")
const Config = require("@s/core/config")
const StateConfig = Config.State

Manager.Add("mask", function(context)
	const mask = StateConfig.convert_default_mask
	const char = State.Character

	const cancelled = not char:FindFirstChild(mask) and not Equip(mask)
	return not cancelled
end, true, { "ComboField", "IgnoreMask" })

const function refresh()
	const enabled = StateConfig.convert_honey_mask or StateConfig.convert_honey_mask_wreath
	Manager.Cancel("mask", enabled, State.Task2, "Cancelled2", true)
end

refresh()
Config.OnChange("convert_honey_mask", refresh)
Config.OnChange("convert_honey_mask_wreath", refresh)
return nil
