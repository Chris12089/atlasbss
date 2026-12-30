const Manager = require("@s/core/manager")
const State = require("@s/state")

const Items = require("@s/listeners/state").Items
const Bucket = Items.Flame
const Marks = Items.Mark
const StateConfig = require("@s/core/config").State

const GetField = require("@s/tasks/farm/get_field")
const CheckRange = require("@s/tasks/farm/check_range")
const Hit = require("@s/utils/hit")

const GetBuffInfo = require("@s/remotes").GetBuffInfo
const FarmParticle = require("@s/movement").FarmParticle

const RANGE = 15
const RANGE_SQ = RANGE * RANGE
const STOP_RANGE = 5

Manager.Add("flames", function(context)
	if not next(Bucket) then
		Manager.EnabledTasks.flames = nil
		return true
	end

	const field = State.FieldName
	const field_pos = State.FieldPosition
	const field_size = State.FieldSize

	if not field or not field_pos or not field_size then
		return false
	end

	const flame = if StateConfig.flames then GetBuffInfo("Flame Heat") else nil
	local _, scorching

	if StateConfig.scorching then
		_, scorching = GetBuffInfo("Scorching Star Aura")
	end

	const need_scorching = scorching ~= nil
		and (StateConfig.scorching_score == 0 or scorching < StateConfig.scorching_score)

	if (not flame or workspace:GetServerTimeNow() - flame <= 4) and not need_scorching then
		return true
	end

	const origin = context.Origin
	const range = context.Range
	const range_sq = if origin and range then range * range else nil

	const flames_x: { number } = {}
	const flames_z: { number } = {}
	local flame_count = 0

	for pos, data in Bucket do
		-- stylua: ignore
		if GetField(pos, data, Bucket, pos) ~= field
			or need_scorching and not CheckRange(pos, origin, range)
		then
			continue
		end

		flame_count += 1
		flames_x[flame_count] = pos.X
		flames_z[flame_count] = pos.Z
	end

	if flame_count == 0 then
		return true
	end

	const marks_x: { number } = {}
	const marks_z: { number } = {}
	const marks_r: { number } = {}
	const marks_r_sq: { number } = {}
	const marks_safe_sq: { number } = {}
	const mark_comp: { number } = {}
	const comp_flames: { number } = {}
	const flame_comp: { number } = {}
	local mark_count = 0

	-- Linked marks share Flame Heat from flames inside any connected mark,
	-- while Scorching Star still needs physical proximity to flames.
	if not need_scorching then
		for id, data in Marks do
			const pos = data.Position
			if GetField(pos, data, Marks, id) ~= field then
				continue
			end

			const radius = data.Radius
			const safe_r = math.max(radius - STOP_RANGE, 2.5)

			mark_count += 1
			marks_x[mark_count] = pos.X
			marks_z[mark_count] = pos.Z
			marks_r[mark_count] = radius
			marks_r_sq[mark_count] = radius * radius
			marks_safe_sq[mark_count] = safe_r * safe_r
			mark_comp[mark_count] = 0
		end

		if mark_count > 0 then
			const queue: { number } = {}
			local next_comp = 0

			for i = 1, mark_count do
				if mark_comp[i] ~= 0 then
					continue
				end

				next_comp += 1
				mark_comp[i] = next_comp
				comp_flames[next_comp] = 0

				local head, tail = 1, 1
				queue[1] = i

				while head <= tail do
					const current = queue[head]
					head += 1

					const cx = marks_x[current]
					const cz = marks_z[current]
					const cr = marks_r[current]

					for j = 1, mark_count do
						if mark_comp[j] ~= 0 then
							continue
						end

						const dx = cx - marks_x[j]
						const dz = cz - marks_z[j]
						const r_sum = cr + marks_r[j]

						if dx * dx + dz * dz <= r_sum * r_sum then
							mark_comp[j] = next_comp
							tail += 1
							queue[tail] = j
						end
					end
				end
			end

			for f = 1, flame_count do
				const fx = flames_x[f]
				const fz = flames_z[f]
				local comp = 0

				for m = 1, mark_count do
					const dx = fx - marks_x[m]
					const dz = fz - marks_z[m]

					if dx * dx + dz * dz <= marks_r_sq[m] then
						comp = mark_comp[m]
						comp_flames[comp] += 1
						break
					end
				end

				flame_comp[f] = comp
			end
		end
	end

	const start_pos = State.Root.Position
	const start_x = start_pos.X
	const start_y = start_pos.Y
	const start_z = start_pos.Z

	local start_comp = 0
	local start_count = 0

	if mark_count > 0 then
		for m = 1, mark_count do
			const dx = start_x - marks_x[m]
			const dz = start_z - marks_z[m]

			if dx * dx + dz * dz <= marks_r_sq[m] then
				start_comp = mark_comp[m]
				break
			end
		end

		if start_comp ~= 0 then
			start_count = comp_flames[start_comp]

			for f = 1, flame_count do
				if flame_comp[f] ~= start_comp then
					const dx = flames_x[f] - start_x
					const dz = flames_z[f] - start_z

					if dx * dx + dz * dz <= RANGE_SQ then
						start_count += 1
					end
				end
			end
		end
	end

	const half_x = field_size.X * 0.5
	const half_z = field_size.Z * 0.5

	local best_count = 0
	local best_in_mark = false
	local best_pos, best_dist

	for x = field_pos.X - half_x, field_pos.X + half_x, 3 do
		for z = field_pos.Z - half_z, field_pos.Z + half_z, 3 do
			if not need_scorching and origin and range_sq then
				const ox = x - origin.X
				const oz = z - origin.Z

				if ox * ox + oz * oz > range_sq then
					continue
				end
			end

			local comp = 0
			if mark_count > 0 then
				for m = 1, mark_count do
					const dx = x - marks_x[m]
					const dz = z - marks_z[m]

					if dx * dx + dz * dz <= marks_safe_sq[m] then
						comp = mark_comp[m]
						break
					end
				end
			end

			local count = if comp ~= 0 then comp_flames[comp] else 0
			local dist = 0

			for f = 1, flame_count do
				if comp ~= 0 and flame_comp[f] == comp then
					continue
				end

				const dx = flames_x[f] - x
				const dz = flames_z[f] - z
				const distance = dx * dx + dz * dz

				if distance <= RANGE_SQ then
					count += 1
					dist += distance
				end
			end

			if count == 0 then
				continue
			end

			const in_mark = comp ~= 0
			if in_mark then
				const sx = x - start_x
				const sz = z - start_z
				dist = sx * sx + sz * sz
			end

			const same_tier = count == best_count and in_mark == best_in_mark
			const better = count > best_count
				or count == best_count and in_mark and not best_in_mark
				or same_tier and best_dist ~= nil and dist < best_dist

			if better and not (context.Avoid and Hit(context.Avoid, start_pos, Vector3.new(x, start_y, z))) then
				best_dist = dist
				best_count = count
				best_in_mark = in_mark
				best_pos = Vector3.new(x, 0, z)
			end
		end
	end

	if start_comp ~= 0 and start_count > 0 and start_count >= best_count and CheckRange(start_pos, origin, range) then
		return true
	end

	return if best_pos then FarmParticle(best_pos, STOP_RANGE) else true
end, true, { "NoFarm" })
return nil
