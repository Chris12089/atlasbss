const Manager = require("@s/core/manager")
const Equipment = require("@s/features/equipment")
const Equip = Equipment.Equip
const Cache = require("@s/remotes").Cache

const State = require("@s/state")
const Config = require("@s/core/config")
const StateConfig = Config.State

Manager.Add("mask", function(context)
	const mask = StateConfig.convert_default_mask
	const char = State.Character

	const cancelled = not char:FindFirstChild(mask) and not Equip(mask)
	return not cancelled
end, true, { "ComboField", "IgnoreMask" })

local previous_tool: string?

Manager.Add("tool", function(context)
	const equipped = Cache().EquippedCollector
	const tool = context.Tool or previous_tool

	if not tool then
		return true
	end

	if tool ~= equipped then
		if not Equipment.CanEquip(tool) then
			return true
		end

		if not Equip(tool) or Cache().EquippedCollector ~= tool then
			return false
		end

		previous_tool = previous_tool or equipped
	end

	if not context.Tool then
		previous_tool = nil
	end

	return true
end, true, { "ComboField", "IgnoreMask", "Loot" })

Manager.EnabledTasks.tool = true

const function refresh()
	const enabled = StateConfig.convert_honey_mask or StateConfig.convert_honey_mask_wreath
	Manager.Cancel("mask", enabled, State.Task2, "Cancelled2", true)
end

refresh()
Config.OnChange("convert_honey_mask", refresh)
Config.OnChange("convert_honey_mask_wreath", refresh)
return nil
