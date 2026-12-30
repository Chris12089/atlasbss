const Types = require("@s/types")
const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const State = require("@s/state")

const Items = require("@s/listeners/state").Items
const Bucket = Items.DupedSmiley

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

const BUFF_MAP: { read [string]: string? } = {
	scorching = "Scorching Star Aura",
	inspire = "Inspire",
	focus = "Focus",
	haste = "Haste",
	red = "Red Boost",
	blue = "Blue Boost",
	white = "White Boost",
}

const ACTIVE_BUFF: { read [string]: string? } = {
	love = "Baby Love",
	melody = "Melody",
}

const MARK_TYPE: { read [string]: Types.MarkType? } = {
	honey_marks = "Honey",
	pollen_marks = "Pollen",
	precise_marks = "Precise",
	festive_mark = "Festive",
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

			const active_buff = ACTIVE_BUFF[value]
			const stack_buff = BUFF_MAP[value]
			const mark_type = MARK_TYPE[value]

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
			elseif active_buff then
				if not GetBuffInfo(active_buff) then
					all_conditions_met = false
					break
				end
			elseif stack_buff then
				const min = Config.Values[`smiley_{value}_min`]
				if type(min) ~= "number" then
					continue
				end

				local _, combo = GetBuffInfo(stack_buff)
				if not combo or combo < min then
					all_conditions_met = false
					break
				end
			elseif mark_type then
				const min = if value == "festive_mark" then 1 else Config.Values[`smiley_{value}_min`]
				if type(min) ~= "number" then
					continue
				end

				local count = 0
				for i, data in Items.Mark do
					if data.Type == mark_type and GetField(data.Position, data, Items.Mark, i) == field then
						count += 1
						if count >= min then
							break
						end
					end
				end

				if count < min then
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
end, true, { "NoFarm" })
return nil
