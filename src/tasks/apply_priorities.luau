const Types = require("@s/types")
const Config = require("@s/core/config")
const Manager = require("@s/core/manager")

const State = require("@s/state")
const Parse = require("@s/utils/farm_priorities").Parse

const USES_OVERLAP: { [string]: boolean? } = {
	token = true,
	leaves = true,
	flower = true,
}

const function refresh(value: Types.ConfigValue?)
	if type(value) ~= "string" then
		return
	end

	const order: { string } = {}
	local applied_overlap = false

	for _, name in Parse(value) do
		if not applied_overlap and USES_OVERLAP[name] then
			table.insert(order, "overlap")
			applied_overlap = true
		end

		table.insert(order, name)
	end

	Manager.SetOrder(order)

	const t2 = State.Task2
	if t2 and table.find(order, t2.Name) then
		State.Context.Cancelled2 = true
	end
end

Config.OnChange("farm_priorities", refresh)
refresh(Config.State.farm_priorities)

return nil
