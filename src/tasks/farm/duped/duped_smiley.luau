const Manager = require("@s/core/manager")
const Config = require("@s/core/config")

const Items = require("@s/listeners/state").Items
const Bucket = Items.DupedSmiley

const Smiley = require("@s/utils/constants/smiley")
const BearMorphIcons = require("@s/utils/constants/bear_morph")

const GetBuffInfo = require("@s/remotes").GetBuffInfo

const FarmDuped = require("@s/tasks/farm/duped/farm")

const MAP = {
	scorching = "Scorching Star Aura",
	inspire = "Inspire",
	focus = "Focus",
	red = "Red Boost",
	blue = "Blue Boost",
}

Manager.Add("duped_smiley", function(context)
	if not next(Bucket) then
		Manager.EnabledTasks.duped_smiley = nil
		return false
	end

	local all_conditions_met = true
	if Config.State.smiley then
		for _, condition in Smiley do
			const value = condition.value
			if not Config.Values[`smiley_{value}`] then
				continue
			end

			if value == "morph" then
				for morph in BearMorphIcons do
					if GetBuffInfo(morph) then
						all_conditions_met = false
						break
					end
				end

				if not all_conditions_met then
					break
				end
			elseif value == "love" and not GetBuffInfo("Baby Love") then
				all_conditions_met = false
				break
			elseif MAP[value] then
				const min = Config.Values[`smiley_{value}_min`]
				if type(min) ~= "number" then
					continue
				end

				local _, combo = GetBuffInfo(MAP[value])
				if not combo or combo < min then
					all_conditions_met = false
					break
				end
			elseif value == "duped" then
				local count = 0

				for _ in Items.DupedIdMap do
					count += 1
				end

				if count < Config.State.smiley_duped_min then
					all_conditions_met = false
					break
				end
			elseif value == "marks" then
				local count = 0

				for _ in Items.Mark do
					count += 1
				end

				if count < Config.State.smiley_marks_min then
					all_conditions_met = false
					break
				end
			end
		end
	end

	const farmed = FarmDuped(context, Bucket, function(_, data)
		return not all_conditions_met and data.End - os.clock() > 6
	end)

	return farmed and not context.Cancelled and not context.Cancelled2
end, { "NoFarm" })
return nil
