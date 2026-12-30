const Manager = require("@s/core/manager")

const QuestTasks = require("@s/features/quests").State.Tasks
const Bucket = require("@s/listeners/state").Items.DupedTokens

const StateConfig = require("@s/core/config").State

const FarmDuped = require("@s/tasks/farm/duped/farm_duped")

Manager.Add("dupedtokens", function(context)
	if not next(Bucket) then
		Manager.EnabledTasks.dupedtokens = nil
		return true
	end

	if not StateConfig.duped_tokens and not QuestTasks.DupedTokens then
		return true
	end

	return FarmDuped(context, Bucket, function(id, data)
		const name = data.Name
		if QuestTasks.DupedTokens or name and StateConfig.duped_tokens_wl[name] then
			return true
		end

		Bucket[id] = nil
		return false
	end)
end, true, { "NoFarm" })
return nil
