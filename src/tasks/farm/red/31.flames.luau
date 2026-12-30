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
const GRID_STEP = 3

const flames_x: { number } = {}
const flames_z: { number } = {}
const flame_comp: { number } = {}

const marks_x: { number } = {}
const marks_z: { number } = {}
const marks_r: { number } = {}
const marks_r_sq: { number } = {}
const marks_safe_sq: { number } = {}
const mark_parent: { number } = {}
const comp_flames: { number } = {}

const function find_root(i: number): number
	local root = i
	while mark_parent[root] ~= root do
		root = mark_parent[root]
	end

	local current = i
	while mark_parent[current] ~= root do
		const parent = mark_parent[current]
		mark_parent[current] = root
		current = parent
	end

	return root
end

const function collect_flames(field: string, need_scorching: boolean, origin: Vector3?, range: number?): number
	local count = 0

	for pos, data in Bucket do
		-- stylua: ignore
		if GetField(pos, data, Bucket, pos) ~= field
			or need_scorching and not CheckRange(pos, origin, range)
		then
			continue
		end

		count += 1
		flames_x[count] = pos.X
		flames_z[count] = pos.Z
	end

	return count
end

const function collect_marks(field: string, flame_count: number): number
	local count = 0

	for id, data in Marks do
		const pos = data.Position
		if GetField(pos, data, Marks, id) ~= field then
			continue
		end

		const radius = data.Radius
		const safe_r = math.max(radius - STOP_RANGE, 2.5)

		count += 1
		marks_x[count] = pos.X
		marks_z[count] = pos.Z
		marks_r[count] = radius
		marks_r_sq[count] = radius * radius
		marks_safe_sq[count] = safe_r * safe_r
		mark_parent[count] = count
		comp_flames[count] = 0
	end

	if count == 0 then
		return 0
	end

	for i = 1, count do
		const ix, iz, ir = marks_x[i], marks_z[i], marks_r[i]

		for j = i + 1, count do
			const dx = ix - marks_x[j]
			const dz = iz - marks_z[j]
			const r_sum = ir + marks_r[j]

			if dx * dx + dz * dz <= r_sum * r_sum then
				const ri, rj = find_root(i), find_root(j)
				if ri ~= rj then
					mark_parent[rj] = ri
				end
			end
		end
	end

	for i = 1, count do
		mark_parent[i] = find_root(i)
	end

	for f = 1, flame_count do
		const fx, fz = flames_x[f], flames_z[f]
		local comp = 0

		for m = 1, count do
			const dx = fx - marks_x[m]
			const dz = fz - marks_z[m]

			if dx * dx + dz * dz <= marks_r_sq[m] then
				comp = mark_parent[m]
				comp_flames[comp] += 1
				break
			end
		end

		flame_comp[f] = comp
	end

	return count
end

const function count_at(
	x: number,
	z: number,
	mark_count: number,
	flame_count: number,
	radii_sq: { number }
): (number, number, number)
	local comp = 0

	for m = 1, mark_count do
		const dx = x - marks_x[m]
		const dz = z - marks_z[m]

		if dx * dx + dz * dz <= radii_sq[m] then
			comp = mark_parent[m]
			break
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

	return count, dist, comp
end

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

	const flame_count = collect_flames(field, need_scorching, origin, range)
	if flame_count == 0 then
		return true
	end

	-- Linked marks share Flame Heat from flames inside the player's mark chain,
	-- while Scorching Star still needs physical proximity to flames.
	const mark_count = if need_scorching then 0 else collect_marks(field, flame_count)

	const start_pos = State.Root.Position
	const start_x, start_y, start_z = start_pos.X, start_pos.Y, start_pos.Z

	local start_count, start_comp = 0, 0
	if mark_count > 0 then
		start_count, _, start_comp = count_at(start_x, start_z, mark_count, flame_count, marks_r_sq)

		if start_comp ~= 0 and start_count == flame_count and CheckRange(start_pos, origin, range) then
			return true
		end
	end

	const half_x, half_z = field_size.X * 0.5, field_size.Z * 0.5
	local min_x, max_x = math.huge, -math.huge
	local min_z, max_z = math.huge, -math.huge

	for f = 1, flame_count do
		const fx, fz = flames_x[f], flames_z[f]
		if fx - RANGE < min_x then
			min_x = fx - RANGE
		end
		if fx + RANGE > max_x then
			max_x = fx + RANGE
		end
		if fz - RANGE < min_z then
			min_z = fz - RANGE
		end
		if fz + RANGE > max_z then
			max_z = fz + RANGE
		end
	end

	for m = 1, mark_count do
		if comp_flames[mark_parent[m]] == 0 then
			continue
		end

		const mx, mz, mr = marks_x[m], marks_z[m], marks_r[m]
		if mx - mr < min_x then
			min_x = mx - mr
		end
		if mx + mr > max_x then
			max_x = mx + mr
		end
		if mz - mr < min_z then
			min_z = mz - mr
		end
		if mz + mr > max_z then
			max_z = mz + mr
		end
	end

	min_x = math.max(min_x, field_pos.X - half_x)
	max_x = math.min(max_x, field_pos.X + half_x)
	min_z = math.max(min_z, field_pos.Z - half_z)
	max_z = math.min(max_z, field_pos.Z + half_z)

	if origin and range then
		min_x = math.max(min_x, origin.X - range)
		max_x = math.min(max_x, origin.X + range)
		min_z = math.max(min_z, origin.Z - range)
		max_z = math.min(max_z, origin.Z + range)
	end

	local best_count = 0
	local best_in_mark = false
	local best_x: number?, best_z: number?, best_dist: number?

	if min_x <= max_x and min_z <= max_z then
		for x = min_x, max_x, GRID_STEP do
			for z = min_z, max_z, GRID_STEP do
				if origin and range_sq then
					const ox = x - origin.X
					const oz = z - origin.Z

					if ox * ox + oz * oz > range_sq then
						continue
					end
				end

				const count, raw_dist, comp = count_at(x, z, mark_count, flame_count, marks_safe_sq)
				if count == 0 then
					continue
				end

				const in_mark = comp ~= 0
				const dist = if in_mark
					then (x - start_x) * (x - start_x) + (z - start_z) * (z - start_z)
					else raw_dist

				const same_tier = count == best_count and in_mark == best_in_mark
				const better = count > best_count
					or count == best_count and in_mark and not best_in_mark
					or same_tier and best_dist ~= nil and dist < best_dist

				if better and not (context.Avoid and Hit(context.Avoid, start_pos, Vector3.new(x, start_y, z))) then
					best_count = count
					best_in_mark = in_mark
					best_x = x
					best_z = z
					best_dist = dist
				end
			end
		end
	end

	if start_comp ~= 0 and start_count > 0 and start_count >= best_count and CheckRange(start_pos, origin, range) then
		return true
	end

	return if best_x and best_z then FarmParticle(Vector3.new(best_x, 0, best_z), STOP_RANGE) else true
end, true, { "NoFarm" })
return nil
