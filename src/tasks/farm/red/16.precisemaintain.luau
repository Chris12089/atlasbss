const Manager = require("@s/core/manager")
const State = require("@s/state")

const StateConfig = require("@s/core/config").State
const GetBuffInfo = require("@s/remotes").GetBuffInfo
const PreciseBuffs = require("@s/tasks/farm/red/precise_buffs")

Manager.Add("precisemaintain", function(context)
	if not context.Precise then
		return true
	end

	const field = State.FieldName
	const now = workspace:GetServerTimeNow()
	const need_focus = field ~= nil
		and StateConfig.precise
		and StateConfig.precise_focus
		and PreciseBuffs.NeedsSpawn(field, "Focus", os.clock(), now)

	const started, combo = GetBuffInfo("Precision")
	if not need_focus and started and combo and combo >= 10 and now - started <= 40 then
		return true
	end

	for _, entry in Manager.Fallback do
		if entry.Name == "precise" then
			State.Task2 = entry
			return entry.FN(context)
		end
	end

	return true
end, true, { "NoFarm" })
return nil
