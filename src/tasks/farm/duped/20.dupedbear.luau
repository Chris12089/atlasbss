const Manager = require("@s/core/manager")

const StateConfig = require("@s/core/config").State
const QuestTasks = require("@s/features/quests").State.Tasks

const Bucket = require("@s/listeners/state").Items.DupedBear
const BearMorphIcons = require("@s/utils/constants/bear_morph")

const GetBuffInfo = require("@s/remotes").GetBuffInfo

const FarmDuped = require("@s/tasks/farm/duped/farm_duped")

const icon_to_morph = {}
for morph, icon in BearMorphIcons do
	icon_to_morph[icon] = morph
end

Manager.Add("dupedbear", function(context)
	if not next(Bucket) then
		Manager.EnabledTasks.dupedbear = nil
		return false
	end

	if not StateConfig.duped_tokens and not QuestTasks.DupedTokens then
		return true
	end

	return FarmDuped(context, Bucket, function(_, data)
		return data.End - os.clock() <= 6 or not GetBuffInfo(icon_to_morph[data.Icon])
	end)
end, true, { "NoFarm" })
return nil
