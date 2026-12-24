const Manager = require("@s/core/manager")
const Equip = require("@s/features/equipment").Equip

const State = require("@s/state")
const StateConfig = require("@s/core/config").State

Manager.Add("mask", function(context)
	const mask = StateConfig.convert_default_mask
	const char = State.Character

	const cancelled = not char:FindFirstChild(mask) and not Equip(mask)
	return not cancelled
end, true, { "ComboField", "IgnoreMask" })
return nil
