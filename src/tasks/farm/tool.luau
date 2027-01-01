const Manager = require("@s/core/manager")
const Equipment = require("@s/features/equipment")
const Cache = require("@s/remotes").Cache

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

		if not Equipment.Equip(tool) or Cache().EquippedCollector ~= tool then
			return false
		end

		previous_tool = previous_tool or equipped
	end

	if not context.Tool then
		previous_tool = nil
	end

	return true
end, { "ComboField", "SkipMask", "NoFarm" })

Manager.EnabledTasks.tool = true

return nil
