const Manager = require("@s/core/manager")
const State = require("@s/state")
const Config = require("@s/core/config").State

const FarmParticle = require("@s/movement").FarmParticle
const CheckRange = require("@s/tasks/farm/check_range")
const Hit = require("@s/utils/hit")
const Priority = require("@s/features/token_priority")
const GetBuffTile = require("@s/remotes").GetBuffTile

const Items = require("@s/listeners/state").Items
const Bucket = Items.Field
const TokensIdMap = Items.TokensIdMap

Manager.Add("prioritytoken", function(context, loot: boolean?)
	loot = loot == true or context.Loot == true
	const field = State.FieldName
	const bucket = if field then Bucket[field] else nil

	if not bucket then
		return false
	end

	const root = State.Root
	const start_pos = root.Position

	const speed = State.Humanoid.WalkSpeed
	const now = os.clock()

	local id_bucket
	local id, nearest, nearestd

	const bucket_loot = bucket.PriorityTokenLoot
	for i, pos in bucket_loot do
		if not loot then
			continue
		end
		const token = TokensIdMap[i]
		if Config.ignore_honey_tokens and token and token.Honey then
			continue
		end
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

		if not Priority.Reachable(token, distance, speed, now) then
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
			const token = TokensIdMap[i]
			if Config.ignore_honey_tokens and token and token.Honey then
				continue
			end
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

			if not Priority.Reachable(token, distance, speed, now) then
				continue
			end

			id_bucket = bucket_token
			id = i
			nearest = pos
			nearestd = distance
		end

		const bucket_buff = bucket.BuffToken
		local nearest_time, buff_dist

		const server_time = workspace:GetServerTimeNow()
		const prio_dist = nearestd

		for i, data in bucket_buff do
			const pos = data.Pos
			if not context.IgnoreHeight and math.abs(pos.Y - start_pos.Y) > 6 then
				continue
			end

			const dx = pos.X - start_pos.X
			const dz = pos.Z - start_pos.Z
			const distance = dx * dx + dz * dz

			if prio_dist and distance >= prio_dist then
				continue
			end

			const tile = GetBuffTile(data.Name)
			const time_left = if tile
					and type(tile.TimerDur) == "number"
					and type(tile.TimerStart) == "number"
				then (tile.TimerDur - (server_time - tile.TimerStart))
				else 0
			const time_left_p = if tile
					and type(tile.TimerDur) == "number"
					and tile.TimerDur > 0
				then (time_left / tile.TimerDur)
				else 0

			if
				time_left > 4
				or nearest_time and time_left_p > nearest_time
				or nearest_time and time_left_p == nearest_time and buff_dist and distance >= buff_dist
				or not CheckRange(pos, context.Origin, context.Range)
				or context.Avoid and Hit(context.Avoid, start_pos, pos)
			then
				continue
			end

			const token = TokensIdMap[i]
			if not Priority.Reachable(token, distance, speed, now) then
				continue
			end

			nearest_time = time_left_p
			buff_dist = distance

			id_bucket = bucket_buff
			id = i
			nearest = pos
			nearestd = distance
		end
	end

	return if nearest and id then FarmParticle(nearest, 2, id_bucket, id, false, false, false, false, true) else true
end, true, { "IgnorePrio" })

Manager.EnabledTasks.prioritytoken = true
return nil
