const Manager = require("@s/core/manager")
const State = require("@s/state")

const StateConfig = require("@s/core/config").State
const Items = require("@s/listeners/state").Items
const GetBuffInfo = require("@s/remotes").GetBuffInfo

Manager.Add("interrupt", function(context)
	const farming_field = State.FarmingField
	const root = State.Root

	if not farming_field or (root.Position - farming_field.Position).Magnitude > 200 then
		return true
	end

	if
		StateConfig.scorching and (Items.Scorching and Items.Scorching >= 26 or GetBuffInfo("Scorching Star Aura"))
		or StateConfig.pop_star and GetBuffInfo("Pop Star Aura")
		or StateConfig.gummy_star and GetBuffInfo("Gummy Star Aura")
	then
		context.Passive = true
		return true
	end

	return true
end)

Manager.EnabledTasks.interrupt = StateConfig.scorching or StateConfig.pop_star or StateConfig.gummy_star or nil
return nil
