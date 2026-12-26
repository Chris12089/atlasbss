const Manager = require("@s/core/manager")
const State = require("@s/state")

const StateConfig = require("@s/core/config").State
const Bucket = require("@s/listeners/state").Items.Coconut

const Route = require("@s/tasks/farm/falling/route")

const Services = require("@s/services")
const CoreStats = Services.LocalPlayer.CoreStats
const Capacity = CoreStats.Capacity
const Pollen = CoreStats.Pollen

Manager.Add("coconuts", function(context)
	if not next(Bucket) then
		Manager.EnabledTasks.coconuts = nil
		return false
	end

	-- stylua: ignore start
	const field = State.FieldName
	if not field then return false end
	-- stylua: ignore end

	const convert = StateConfig.convert_coconut_stand
		and Pollen.Value / Capacity.Value * 100 >= StateConfig.convert_coconut_stand_at

	if not convert and not StateConfig.coconuts then
		return true
	end

	return Route(
		context,
		Bucket,
		field,
		2.5,
		64,
		context.XFlame == true,
		nil,
		if convert then Manager.Priorities.preciseavoid else nil,
		0.55
	)
end, true, { "Loot", "NoWait" })
return nil
