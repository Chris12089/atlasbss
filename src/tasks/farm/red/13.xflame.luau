const Manager = require("@s/core/manager")
const State = require("@s/state")

const Items = require("@s/listeners/state").Items
const Bucket = Items.Flame

const GetField = require("@s/tasks/farm/get_field")
const CheckRange = require("@s/tasks/farm/check_range")
const Hit = require("@s/utils/hit")
const Priority = require("@s/features/token_priority")

const StateConfig = require("@s/core/config").State
const GetBuffInfo = require("@s/remotes").GetBuffInfo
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

	-- Maintain precision if <20s left
	const started, combo = GetBuffInfo("Precision")
	const maintain = started and StateConfig.precise and combo == 10 and workspace:GetServerTimeNow() - started > 40

	if maintain then
		-- Farm Precise Targets
		if Manager.EnabledTasks.precise then
			const bucket = Items.Precise
			const collected = Items.PreciseCollected

			if not next(bucket) then
				Manager.EnabledTasks.preciseavoid = nil
				Manager.EnabledTasks.precisemaintain = nil
				Manager.EnabledTasks.precise = nil
			else
				const speed = State.Humanoid.WalkSpeed
				const start_pos = State.Root.Position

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

					if instance.End - os.clock() - 0.5 < math.sqrt(distance) / speed then
						continue
					end

					if nearestd and distance >= nearestd or context.Avoid and Hit(context.Avoid, start_pos, pos) then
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
		const start_pos = State.Root.Position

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

			if nearestd and distance >= nearestd or context.Avoid and Hit(context.Avoid, start_pos, pos) then
				continue
			end
			if not Priority.Reachable(Items.TokensIdMap[i], distance, State.Humanoid.WalkSpeed, os.clock()) then
				continue
			end

			id = i
			nearest = pos
			nearestd = distance
		end

		if nearest and not FarmParticle(nearest, 2, bucket_buff, id, false, false, false, false, true) then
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

	const start_pos = State.Root.Position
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
				and not (context.Avoid and Hit(context.Avoid, start_pos, Vector3.new(x, start_pos_y, z)))
			then
				best_dist = dist
				best_count = count
				best_pos = Vector3.new(x, 0, z)
			end
		end
	end

	return if best_pos then FarmParticle(best_pos, 5) else true
end, true, { "Loot" })
return nil
