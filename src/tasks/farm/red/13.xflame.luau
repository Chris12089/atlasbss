const Types = require("@s/types")
const Manager = require("@s/core/manager")
const State = require("@s/state")

const Items = require("@s/listeners/state").Items
const Bucket = Items.Flame
const TokensIdMap = Items.TokensIdMap

const GetField = require("@s/tasks/farm/get_field")
const CheckRange = require("@s/tasks/farm/check_range")
const PreciseBuffs = require("@s/tasks/farm/red/precise_buffs")
const Hit = require("@s/utils/hit")

const StateConfig = require("@s/core/config").State
const Remotes = require("@s/remotes")
const GetBuffInfo = Remotes.GetBuffInfo
const GetBuffTile = Remotes.GetBuffTile
const FarmParticle = require("@s/movement").FarmParticle

const RANGE = 15
const RANGE_SQ = RANGE * RANGE

Manager.Add("xflame", function(context)
	const field = State.FieldName
	const field_pos = State.FieldPosition
	const field_size = State.FieldSize

	if not field or not field_pos or not field_size then
		return false
	end

	const _, scorching = GetBuffInfo("Scorching Star Aura")
	if not scorching or StateConfig.scorching_score ~= 0 and scorching > StateConfig.scorching_score then
		return true
	end

	const now = os.clock()
	const server_time = workspace:GetServerTimeNow()
	const speed = State.Humanoid.WalkSpeed
	const start_pos = State.Root.Position

	if StateConfig.precise and (StateConfig.precise_focus or StateConfig.precise_red_boost) then
		const field_bucket = Items.Field[field]
		if field_bucket then
			const bucket_buff = field_bucket.BuffToken
			local id
			local nearest, nearestd, nearest_time

			for i, data in bucket_buff do
				const is_focus = StateConfig.precise_focus and data.Name == "Focus"
				const is_red = StateConfig.precise_red_boost and data.Name == "Red Boost"
				if not is_focus and not is_red then
					continue
				end

				const pos = data.Pos
				if not context.IgnoreHeight and math.abs(pos.Y - start_pos.Y) > 6 then
					continue
				end

				const tile = GetBuffTile(data.Name)
				const time_left = if tile then tile.TimerDur - (server_time - tile.TimerStart) else 0
				if time_left > 5 then
					continue
				end

				const dx = pos.X - start_pos.X
				const dz = pos.Z - start_pos.Z
				const distance = dx * dx + dz * dz

				const token = TokensIdMap[i]
				if token and token.End - now - 0.5 < math.sqrt(distance) / speed then
					continue
				end

				if
					nearest_time and time_left > nearest_time
					or nearest_time and time_left == nearest_time and nearestd and distance >= nearestd
					or context.Avoid and Hit(context.Avoid, start_pos, pos)
				then
					continue
				end

				id = i
				nearest = pos
				nearestd = distance
				nearest_time = time_left
			end

			if nearest and id then
				FarmParticle(nearest, 4, bucket_buff, id, true)
				return false
			end
		end
	end

	const need_focus, need_red = PreciseBuffs.GetUrgentBuffs(field, now, server_time)
	const preserve_red = need_red and not PreciseBuffs.IsPrecisionCritical(server_time)
	local flame_avoid: Types.AvoidMap? = context.Avoid

	if preserve_red and Manager.EnabledTasks.precise and next(Items.Precise) then
		const bucket = Items.Precise
		const collected = Items.PreciseCollected
		const groups = Items.PreciseGroup

		const avoid: Types.AvoidMap = {}
		if context.Avoid then
			for target, radius in context.Avoid do
				avoid[target] = radius
			end
		end
		flame_avoid = avoid

		const group_total: { [number]: number } = {}
		const group_touched: { [number]: number } = {}
		local focus_id, focus_pos, focus_d

		for i, instance in bucket do
			if instance.Field ~= field then
				continue
			end

			const group = groups[i]
			if group then
				group_total[group] = (group_total[group] or 0) + 1
				if instance.Touched or collected[i] then
					group_touched[group] = (group_touched[group] or 0) + 1
				end
			end
		end

		if need_focus then
			for i, instance in bucket do
				if instance.Touched or instance.Field ~= field or collected[i] then
					continue
				end

				const group = groups[i]
				if not group or (group_touched[group] or 0) > 0 or (group_total[group] or 0) < 2 then
					continue
				end

				const pos = instance.Position
				const dx = pos.X - start_pos.X
				const dz = pos.Z - start_pos.Z
				const distance = dx * dx + dz * dz

				if instance.End - now - 0.5 < math.sqrt(distance) / speed then
					continue
				end

				if not focus_d or distance < focus_d then
					focus_id = i
					focus_pos = pos
					focus_d = distance
				end
			end
		end

		for i, instance in bucket do
			if instance.Touched or instance.Field ~= field or collected[i] or i == focus_id then
				continue
			end

			avoid[instance.Position] = 8
		end

		if focus_id and focus_pos then
			if not Hit(avoid, start_pos, focus_pos) then
				FarmParticle(focus_pos, 6, bucket, focus_id, nil, true)
				return false
			end

			avoid[focus_pos] = 8
		end
	end

	-- Maintain precision if <20s left
	const started, combo = GetBuffInfo("Precision")
	const maintain = StateConfig.precise
		and (need_focus or started ~= nil and combo == 10 and server_time - started > 40)

	if maintain then
		-- Farm Precise Targets
		if not preserve_red and Manager.EnabledTasks.precise then
			const bucket = Items.Precise
			const collected = Items.PreciseCollected

			if not next(bucket) then
				Manager.EnabledTasks.preciseavoid = nil
				Manager.EnabledTasks.precisemaintain = nil
				Manager.EnabledTasks.precise = nil
			else
				local id
				local nearest, nearestd

				for i, instance in bucket do
					if instance.Touched or instance.Field ~= field or collected[i] then
						continue
					end

					const pos = instance.Position
					const dx = pos.X - start_pos.X
					const dz = pos.Z - start_pos.Z
					const distance = dx * dx + dz * dz

					if instance.End - now - 0.5 < math.sqrt(distance) / speed then
						continue
					end

					if nearestd and distance >= nearestd or flame_avoid and Hit(flame_avoid, start_pos, pos) then
						continue
					end

					id = i
					nearest = pos
					nearestd = distance
				end

				if nearest then
					FarmParticle(nearest, 6, bucket, id, nil, true)
					return false
				end
			end
		end

		-- Farm Target Practice Tokens
		const bucket = Items.Field[field]
		if not bucket then
			return false
		end

		const bucket_buff = bucket.BuffToken

		local id
		local nearest, nearestd

		for i, data in bucket_buff do
			const pos = data.Pos
			if data.Name ~= "Precision" or not context.IgnoreHeight and math.abs(pos.Y - start_pos.Y) > 6 then
				continue
			end

			const dx = pos.X - start_pos.X
			const dz = pos.Z - start_pos.Z
			const distance = dx * dx + dz * dz

			if nearestd and distance >= nearestd or flame_avoid and Hit(flame_avoid, start_pos, pos) then
				continue
			end

			id = i
			nearest = pos
			nearestd = distance
		end

		if nearest and not FarmParticle(nearest, 4, bucket_buff, id, true) then
			return true
		end
	end

	const allowed = {}

	for pos, data in Bucket do
		-- stylua: ignore
		if GetField(pos, data, Bucket, pos) ~= field
			or not CheckRange(pos, context.Origin, context.Range)
		then
			continue
		end

		allowed[pos] = true
	end

	const start_pos_y = start_pos.Y

	const half_x = field_size.X * 0.5
	const half_z = field_size.Z * 0.5

	local best_count = 0
	local best_pos, best_dist

	for x = field_pos.X - half_x, field_pos.X + half_x, 3 do
		for z = field_pos.Z - half_z, field_pos.Z + half_z, 3 do
			local count = 0
			local dist = 0

			for pos in allowed do
				const dx = pos.X - x
				const dz = pos.Z - z
				const distance = dx * dx + dz * dz

				if distance <= RANGE_SQ then
					count += 1
					dist += distance
				end
			end

			if
				(count > best_count or best_dist and count == best_count and count > 0 and dist < best_dist)
				and not (flame_avoid and Hit(flame_avoid, start_pos, Vector3.new(x, start_pos_y, z)))
			then
				best_dist = dist
				best_count = count
				best_pos = Vector3.new(x, 0, z)
			end
		end
	end

	return if best_pos then FarmParticle(best_pos, 5) else true
end, true, { "NoFarm" })
return nil
