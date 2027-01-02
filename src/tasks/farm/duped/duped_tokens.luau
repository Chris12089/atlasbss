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
		if not QuestTasks.DupedTokens then
			const name = data.Name
			if not name or not StateConfig.duped_tokens_wl[name] then
				-- A quest or allowlist change can make this live token eligible again.
				return true
			end
		end

		return false
	end)
end, { "NoFarm" })
return nil
