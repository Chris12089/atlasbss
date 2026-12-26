const Types = require("@s/types")
const Manager = require("@s/core/manager")
const State = require("@s/state")

const Items = require("@s/listeners/state").Items
const Bucket = Items.Field
const TokensIdMap = Items.TokensIdMap
const StateConfig = require("@s/core/config").State

const CheckOverlap = require("@s/tasks/farm/avoid/31.overlap")
const CheckRange = require("@s/tasks/farm/check_range")

const FarmParticle = require("@s/movement").FarmParticle
const SpeedTimeline = require("@s/utils/speed_timeline")
const Hit = require("@s/utils/hit")

type Timeline = typeof(SpeedTimeline.Build())

const function get_token(
	context: Types.Context,
	field: Types.FieldBucket,
	nearestd: number?,
	start_pos: Vector3,
	timeline: Timeline,
	now: number
): (Types.TokenBucket?, number?, Vector3?, number?)
	local id_bucket: Types.TokenBucket?
	local id, nearest

	if context.Loot2 or not context.Loot and StateConfig.honey_tokens then
		const bucket = field.TreatToken
		for i, pos in bucket do
			if not context.IgnoreHeight and math.abs(pos.Y - start_pos.Y) > 6 then
				continue
			end

			const dx = pos.X - start_pos.X
			const dz = pos.Z - start_pos.Z
			const distance = dx * dx + dz * dz

			if
				nearestd and distance >= nearestd
				or not CheckRange(pos, context.Origin, context.Range)
				or context.Avoid and Hit(context.Avoid, start_pos, pos)
			then
				continue
			end

			if
				context.Loot
				or context.Avoid
				or not StateConfig.balloons and not StateConfig.marks
				or CheckOverlap(pos)
			then
				const token = TokensIdMap[i]
				if token and not timeline.CanReachSq(distance, 4, token.End - now) then
					continue
				end

				id_bucket = bucket
				id = i
				nearest = pos
				nearestd = distance
			end
		end
	end

	const bucket_buff = field.BuffToken
	for i, data in bucket_buff do
		const pos = data.Pos
		if not context.IgnoreHeight and math.abs(pos.Y - start_pos.Y) > 6 then
			continue
		end

		const dx = pos.X - start_pos.X
		const dz = pos.Z - start_pos.Z
		const distance = dx * dx + dz * dz

		if
			nearestd and distance >= nearestd
			or not CheckRange(pos, context.Origin, context.Range)
			or context.Avoid and Hit(context.Avoid, start_pos, pos)
		then
			continue
		end

		if context.Loot or context.Avoid or not StateConfig.balloons and not StateConfig.marks or CheckOverlap(pos) then
			const token = TokensIdMap[i]
			if token and not timeline.CanReachSq(distance, 4, token.End - now) then
				continue
			end

			id_bucket = bucket_buff
			id = i
			nearest = pos
			nearestd = distance
		end
	end

	const bucket_token = field.Token
	for i, pos in bucket_token do
		if not context.IgnoreHeight and math.abs(pos.Y - start_pos.Y) > 6 then
			continue
		end

		const dx = pos.X - start_pos.X
		const dz = pos.Z - start_pos.Z
		const distance = dx * dx + dz * dz

		if
			nearestd and distance >= nearestd
			or not CheckRange(pos, context.Origin, context.Range)
			or context.Avoid and Hit(context.Avoid, start_pos, pos)
		then
			continue
		end

		if context.Loot or context.Avoid or not StateConfig.balloons and not StateConfig.marks or CheckOverlap(pos) then
			const token = TokensIdMap[i]
			if token and not timeline.CanReachSq(distance, 4, token.End - now) then
				continue
			end

			id_bucket = bucket_token
			id = i
			nearest = pos
			nearestd = distance
		end
	end

	if context.IgnorePrio then
		for _, bucket in { field.PriorityToken, field.PriorityTokenLoot, field.TokenLink } do
			for i, pos in bucket do
				if not context.IgnoreHeight and math.abs(pos.Y - start_pos.Y) > 6 then
					continue
				end

				const dx = pos.X - start_pos.X
				const dz = pos.Z - start_pos.Z
				const distance = dx * dx + dz * dz

				if
					nearestd and distance >= nearestd
					or not CheckRange(pos, context.Origin, context.Range)
					or context.Avoid and Hit(context.Avoid, start_pos, pos)
				then
					continue
				end

				const token = TokensIdMap[i]
				if token and not timeline.CanReachSq(distance, 4, token.End - now) then
					continue
				end

				id_bucket = bucket
				id = i
				nearest = pos
				nearestd = distance
			end
		end
	end

	return id_bucket, id, nearest, nearestd
end

Manager.Add("token", function(context)
	const root = State.Root
	const start_pos = root.Position
	const timeline = SpeedTimeline.Build()
	const now = os.clock()

	local id_bucket
	local id, nearest, nearestd

	if context.IgnoreField then
		for _, field in Bucket do
			const id_bucket2, id2, nearest2, nearestd2 = get_token(context, field, nearestd, start_pos, timeline, now)

			if nearest2 then
				id_bucket, id, nearest, nearestd = id_bucket2, id2, nearest2, nearestd2
			end
		end
	else
		const field_name = State.FieldName
		const field = if field_name then Bucket[field_name] else nil

		if not field then
			return false
		end

		id_bucket, id, nearest, nearestd = get_token(context, field, nearestd, start_pos, timeline, now)
	end

	return if nearest and id then FarmParticle(nearest, 4, id_bucket, id, true) else true
end, true)

Manager.EnabledTasks.token = true
return nil
