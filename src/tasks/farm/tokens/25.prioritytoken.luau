const Manager = require("@s/core/manager")
const State = require("@s/state")

const FarmParticle = require("@s/movement").FarmParticle
const CheckRange = require("@s/tasks/farm/check_range")
const SpeedTimeline = require("@s/utils/speed_timeline")
const Hit = require("@s/utils/hit")

const Items = require("@s/listeners/state").Items
const Bucket = Items.Field
const TokensIdMap = Items.TokensIdMap
const GetBuffTile = require("@s/remotes").GetBuffTile

Manager.Add("prioritytoken", function(context, loot: boolean?)
	const field = State.FieldName
	const bucket = if field then Bucket[field] else nil

	if not bucket then
		return false
	end

	const root = State.Root
	const start_pos = root.Position
	const timeline = SpeedTimeline.Build()
	const now = os.clock()

	local id_bucket
	local id, nearest, nearestd

	const bucket_loot = bucket.PriorityTokenLoot
	for i, pos in bucket_loot do
		if not context.IgnoreHeight and math.abs(pos.Y - start_pos.Y) > 6 then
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

		const token = TokensIdMap[i]
		if token and not timeline.CanReachSq(distance, 4, token.End - now) then
			continue
		end

		id_bucket = bucket_loot
		id = i
		nearest = pos
		nearestd = distance
	end

	if not loot then
		const bucket_token = bucket.PriorityToken
		for i, pos in bucket_token do
			if not context.IgnoreHeight and math.abs(pos.Y - start_pos.Y) > 6 then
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

			const token = TokensIdMap[i]
			if token and not timeline.CanReachSq(distance, 4, token.End - now) then
				continue
			end

			id_bucket = bucket_token
			id = i
			nearest = pos
			nearestd = distance
		end

		const bucket_buff = bucket.BuffToken
		local nearest_time

		for i, data in bucket_buff do
			const pos = data.Pos
			if not context.IgnoreHeight and math.abs(pos.Y - start_pos.Y) > 6 then
				continue
			end

			const dx = pos.X - start_pos.X
			const dz = pos.Z - start_pos.Z
			const distance = dx * dx + dz * dz

			if nearestd and distance >= nearestd then
				continue
			end

			const token = TokensIdMap[i]
			if token and not timeline.CanReachSq(distance, 4, token.End - now) then
				continue
			end

			const tile = GetBuffTile(data.Name)
			local time_left = if tile then (tile.TimerDur - (os.time() - tile.TimerStart)) else 0
			local time_left_p = if tile then (time_left / tile.TimerDur) else 0

			if
				time_left > 4
				or nearest_time and time_left_p >= nearest_time
				or not CheckRange(pos, context.Origin, context.Range)
				or context.Avoid and Hit(context.Avoid, start_pos, pos)
			then
				continue
			end

			nearest_time = time_left_p
			id_bucket = bucket_buff
			id = i
			nearest = pos
			nearestd = distance
		end
	end

	return if nearest and id then FarmParticle(nearest, 4, id_bucket, id, true) else true
end, true, { "IgnorePrio" })

Manager.EnabledTasks.prioritytoken = true
return nil
