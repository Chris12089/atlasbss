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

	-- Keep the original scan order without building bucket arrays per field.
	const ignore_prio = context.IgnorePrio
	const loot = context.LootOnly
	const treats = context.LootTreats or StateConfig.honey_tokens
	const extras = ignore_prio or context.IgnorePrioBuff or context.IgnoreTokenLink
	const count = if extras then 6 elseif treats then 2 else 1

	for index = 1, count do
		local bucket: Types.TokenBucket?
		if index == 1 then
			bucket = if loot then field.ItemToken else field.Token
		elseif index == 2 and treats then
			bucket = field.TreatToken
		elseif index == 3 and ignore_prio and not loot then
			bucket = field.PriorityToken
		elseif index == 4 and ignore_prio then
			bucket = field.Sticker
		elseif index == 5 and not loot and (ignore_prio or context.IgnorePrioBuff) then
			bucket = field.BuffToken
		elseif index == 6 and not loot and (ignore_prio or context.IgnoreTokenLink) then
			bucket = field.TokenLink
		end

		if not bucket then
			continue
		end

		const check_overlap = index <= 2 and not skip_overlap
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

			if not check_overlap or CheckOverlap(pos) then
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
	end

	return if nearest and id then FarmParticle(nearest, 4, id_bucket, id, true) else true
end)

Manager.EnabledTasks.token = true
return nil
