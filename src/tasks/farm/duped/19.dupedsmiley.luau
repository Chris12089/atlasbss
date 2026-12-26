const Manager = require("@s/core/manager")
const State = require("@s/state")

const Items = require("@s/listeners/state").Items
const Bucket = Items.DupedSmiley

const Config = require("@s/core/config")
const Smiley = require("@s/utils/constants/smiley")
const BearMorphIcons = require("@s/utils/constants/bear_morph")

const FarmParticle = require("@s/movement").FarmParticle
const GetBuffInfo = require("@s/remotes").GetBuffInfo

const GetField = require("@s/tasks/farm/get_field")
const CheckRange = require("@s/tasks/farm/check_range")
const Hit = require("@s/utils/hit")

const Services = require("@s/services")
const RunService = Services.RunService
const WaitWhile = Services.WaitWhile

const MAP = {
	scorching = "Scorching Star Aura",
	inspire = "Inspire",
	focus = "Focus",
	red = "Red Boost",
	blue = "Blue Boost",
}

Manager.Add("dupedsmiley", function(context)
	if not next(Bucket) then
		Manager.EnabledTasks.dupedsmiley = nil
		return false
	end

	-- stylua: ignore start
	const field = State.FieldName
	if not field then return false end
	-- stylua: ignore end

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

				for _, bucket in { Items.DupedBear, Items.DupedSmiley, Items.DupedTokens } do
					for _ in pairs(bucket) do
						count += 1
					end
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

	const start_pos = State.Root.Position

	local id
	local nearest, nearestd

	for i, data in Bucket do
		if not all_conditions_met and data.End - os.clock() > 6 then
			continue
		end

		const pos = data.Position
		if GetField(pos, data, Bucket, i) ~= field then
			continue
		end

		const dx = pos.X - start_pos.X
		const dz = pos.Z - start_pos.Z
		const distance = dx * dx + dz * dz

		if
			nearestd and distance >= nearestd
			or context.XFlame and not CheckRange(pos, context.Origin, context.Range)
			or context.Avoid and Hit(context.Avoid, start_pos, pos)
		then
			continue
		end

		id = i
		nearest = data
		nearestd = distance
	end

	if not nearest then
		return true
	end

	if not FarmParticle(nearest.Position, 4, Bucket, id) then
		return false
	end

	WaitWhile(function()
		return not context.Cancelled
			and not context.Cancelled2
			and nearest ~= nil
			and not nearest.ChargeStart
			and id ~= nil
			and Bucket[id] ~= nil
	end, 1.5)

	while
		not context.Cancelled
		and not context.Cancelled2
		and nearest.ChargeStart
		and os.clock() - nearest.ChargeStart < 1
	do
		RunService.Heartbeat:Wait()
	end

	return not context.Cancelled and not context.Cancelled2
end, true, { "Loot" })
return nil
