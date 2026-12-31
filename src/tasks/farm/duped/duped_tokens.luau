const Manager = require("@s/core/manager")

const QuestTasks = require("@s/features/quests").State.Tasks
const Bucket = require("@s/listeners/state").Items.DupedTokens

const StateConfig = require("@s/core/config").State

const FarmDuped = require("@s/tasks/farm/duped/farm")

Manager.Add("duped_tokens", function(context)
	if not next(Bucket) then
		Manager.EnabledTasks.duped_tokens = nil
		return true
	end

	if not StateConfig.duped_tokens and not QuestTasks.DupedTokens then
		return true
	end

	return FarmDuped(context, Bucket, function(_, data)
		-- A quest or allowlist change can make a live token eligible again.
		if QuestTasks.DupedTokens then
			return false
		end

		const name = data.Name
		return not name or not StateConfig.duped_tokens_wl[name]
	end)
end, { "NoFarm" })
return nil
