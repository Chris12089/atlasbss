const Types = require("@s/types")
const Manager = require("@s/core/manager")
const State = require("@s/state")

const StateConfig = require("@s/core/config").State
const CheckOverlap = require("@s/tasks/farm/overlap")
const CheckRange = require("@s/tasks/farm/utils/check_range")
const FarmParticle = require("@s/movement").FarmParticle
const Hit = require("@s/tasks/farm/utils/hit")

const Items = require("@s/listeners/state").Items
const Bucket = Items.Field
const TokensIdMap = Items.TokensIdMap

const function get_token(
	context: Types.Context,
	field: Types.FieldBucket,
	nearestd: number?,
	start_pos: Vector3,
	speed: number,
	now: number
): (Types.TokenBucket?, number?, Vector3?, number?)
	local id_bucket: Types.TokenBucket?
	local id, nearest

	-- stylua: ignore
	const skip_overlap = context.NoFarm or context.Avoid
		or not StateConfig.balloons and not StateConfig.marks

	const buckets: { Types.TokenBucket } = {}
	if context.LootHoney then
		table.insert(buckets, field.Sticker)
		table.insert(buckets, field.HoneyToken)
		table.insert(buckets, field.TokenLink)
	end
	table.insert(buckets, if context.LootOnly then field.ItemToken else field.Token)

	if context.LootTreats or StateConfig.honey_tokens then
		table.insert(buckets, field.TreatToken)
	end

	for _, bucket in buckets do
		for i, entry in bucket do
			const pos = if typeof(entry) == "Vector3" then entry else entry.Pos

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

			if skip_overlap or CheckOverlap(pos) then
				const token = TokensIdMap[i]
				if token and token.End - now - 0.5 < math.sqrt(distance) / speed then
					continue
				end

				id_bucket = bucket
				id = i
				nearest = pos
				nearestd = distance
			end
		end

		if context.LootHoney and nearest and (bucket == field.Sticker or bucket == field.HoneyToken) then
			return id_bucket, id, nearest, nearestd
		end
	end

	if not context.LootHoney and (context.IgnorePrio or context.IgnorePrioBuff or context.IgnoreTokenLink) then
		--ignore overlap check
		const buckets2: { Types.TokenBucket } = {}

		if not context.LootOnly then
			if context.IgnorePrio then
				table.insert(buckets2, field.PriorityToken)
				table.insert(buckets2, field.Sticker)
			end

			if context.IgnorePrio or context.IgnorePrioBuff then
				table.insert(buckets2, field.BuffToken)
			end

			if context.IgnorePrio or context.IgnoreTokenLink then
				table.insert(buckets2, field.TokenLink)
			end
		elseif context.IgnorePrio then
			table.insert(buckets2, field.Sticker)
		end

		for _, bucket in buckets2 do
			for i, entry in bucket do
				const pos = if typeof(entry) == "Vector3" then entry else entry.Pos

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
				if token and token.End - now - 0.5 < math.sqrt(distance) / speed then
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

	const speed = State.Humanoid.WalkSpeed
	const now = os.clock()

	local id_bucket
	local id, nearest, nearestd

	if context.NoField then
		for _, field in Bucket do
			const id_bucket2, id2, nearest2, nearestd2 = get_token(context, field, nearestd, start_pos, speed, now)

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

		id_bucket, id, nearest, nearestd = get_token(context, field, nearestd, start_pos, speed, now)
		if context.LootHoney and nearest and id and id_bucket then
			const collected = FarmParticle(nearest, 4, id_bucket, id, true)
			-- Honey is also indexed alongside treats until the server confirms collection.
			if collected and id_bucket == field.HoneyToken then
				field.TreatToken[id] = nil
			end
			return collected
		end
	end

	return if nearest and id then FarmParticle(nearest, 4, id_bucket, id, true) else true
end)

Manager.EnabledTasks.token = true
return nil
