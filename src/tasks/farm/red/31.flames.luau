const Manager = require("@s/core/manager")
const State = require("@s/state")
const StateConfig = require("@s/core/config").State

const Items = require("@s/listeners/state").Items
const Bucket = Items.Flame
const Marks = Items.Mark

const GetField = require("@s/tasks/farm/get_field")
const CheckRange = require("@s/tasks/farm/check_range")
const Hit = require("@s/utils/hit")

const GetBuffInfo = require("@s/remotes").GetBuffInfo
const FarmParticle = require("@s/movement").FarmParticle

const RANGE = 15
const RANGE_SQ = RANGE * RANGE

type MarkChains = {
	x: { number },
	z: { number },
	r_sq: { number },
	safe_r: { number },
	safe_sq: { number },
	comp: { number },
	comp_flames: { number },
	flame_comp: { number },
	count: number,
}

const function build_mark_chains(field: string, fx: { number }, fz: { number }, flame_count: number): MarkChains?
	const mx: { number }, mz: { number }, mr: { number }, mr_sq: { number } = {}, {}, {}, {}
	const comp: { number }, comp_flames: { number } = {}, {}
	local count = 0

	for id, data in Marks do
		const pos = data.Position
		if GetField(pos, data, Marks, id) ~= field then
			continue
		end

		const radius = data.Radius
		count += 1
		mx[count] = pos.X
		mz[count] = pos.Z
		mr[count] = radius
		mr_sq[count] = radius * radius
		comp[count] = count
		comp_flames[count] = 0
	end

	if count == 0 then
		return nil
	end

	for i = 1, count do
		const ix, iz, ir = mx[i], mz[i], mr[i]

		for j = i + 1, count do
			const dx = ix - mx[j]
			const dz = iz - mz[j]
			const r_sum = ir + mr[j]

			if dx * dx + dz * dz <= r_sum * r_sum and comp[i] ~= comp[j] then
				const from, to = comp[j], comp[i]
				for k = 1, count do
					if comp[k] == from then
						comp[k] = to
					end
				end
			end
		end
	end

	const flame_comp: { number } = {}
	local has_flames = false

	for f = 1, flame_count do
		const x, z = fx[f], fz[f]
		local c = 0

		for m = 1, count do
			const dx = x - mx[m]
			const dz = z - mz[m]

			if dx * dx + dz * dz <= mr_sq[m] then
				c = comp[m]
				comp_flames[c] += 1
				has_flames = true
				break
			end
		end

		flame_comp[f] = c
	end

	if not has_flames then
		return nil
	end

	const x: { number }, z: { number }, r_sq: { number } = {}, {}, {}
	const safe_r: { number }, safe_sq: { number }, out_comp: { number } = {}, {}, {}
	local out_count = 0

	for m = 1, count do
		const c = comp[m]
		if comp_flames[c] == 0 then
			continue
		end

		const sr = math.max(mr[m] - 3, 0)
		out_count += 1
		x[out_count] = mx[m]
		z[out_count] = mz[m]
		r_sq[out_count] = mr_sq[m]
		safe_r[out_count] = sr
		safe_sq[out_count] = sr * sr
		out_comp[out_count] = c
	end

	return {
		x = x,
		z = z,
		r_sq = r_sq,
		safe_r = safe_r,
		safe_sq = safe_sq,
		comp = out_comp,
		comp_flames = comp_flames,
		flame_comp = flame_comp,
		count = out_count,
	}
end

const function count_at(
	x: number,
	z: number,
	fx: { number },
	fz: { number },
	flame_count: number,
	chains: MarkChains?,
	use_safe: boolean
): (number, number, number)
	local count, dist, comp = 0, 0, 0

	if chains then
		const radii_sq = if use_safe then chains.safe_sq else chains.r_sq
		for m = 1, chains.count do
			const dx = x - chains.x[m]
			const dz = z - chains.z[m]

			if dx * dx + dz * dz <= radii_sq[m] then
				comp = chains.comp[m]
				count = chains.comp_flames[comp]
				break
			end
		end
	end

	for f = 1, flame_count do
		if comp ~= 0 and chains and chains.flame_comp[f] == comp then
			continue
		end

		const dx = fx[f] - x
		const dz = fz[f] - z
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

	const fx: { number }, fz: { number } = {}, {}
	local flame_count = 0

	for pos, data in Bucket do
		if GetField(pos, data, Bucket, pos) ~= field then
			continue
		end

		flame_count += 1
		fx[flame_count] = pos.X
		fz[flame_count] = pos.Z
	end

	if flame_count == 0 then
		return true
	end

	const origin, range = context.Origin, context.Range
	const range_sq = if origin and range then range * range else nil

	-- Scorching Star requires physical proximity to flames
	const chains = if need_scorching then nil else build_mark_chains(field, fx, fz, flame_count)

	const start_pos = State.Root.Position
	const start_x, start_y, start_z = start_pos.X, start_pos.Y, start_pos.Z

	local start_count, start_comp = 0, 0
	if chains then
		const sc, _, s_comp = count_at(start_x, start_z, fx, fz, flame_count, chains, false)
		start_count, start_comp = sc, s_comp

		if start_comp ~= 0 and start_count == flame_count and CheckRange(start_pos, origin, range) then
			return true
		end
	end

	local min_x, max_x = math.huge, -math.huge
	local min_z, max_z = math.huge, -math.huge

	for f = 1, flame_count do
		min_x = math.min(min_x, fx[f] - RANGE)
		max_x = math.max(max_x, fx[f] + RANGE)
		min_z = math.min(min_z, fz[f] - RANGE)
		max_z = math.max(max_z, fz[f] + RANGE)
	end

	if chains then
		for m = 1, chains.count do
			const sr = chains.safe_r[m]
			min_x = math.min(min_x, chains.x[m] - sr)
			max_x = math.max(max_x, chains.x[m] + sr)
			min_z = math.min(min_z, chains.z[m] - sr)
			max_z = math.max(max_z, chains.z[m] + sr)
		end
	end

	const half_x, half_z = field_size.X * 0.5, field_size.Z * 0.5
	const field_min_x, field_min_z = field_pos.X - half_x, field_pos.Z - half_z
	min_x = math.max(min_x, field_min_x)
	max_x = math.min(max_x, field_pos.X + half_x)
	min_z = math.max(min_z, field_min_z)
	max_z = math.min(max_z, field_pos.Z + half_z)

	if origin and range then
		min_x = math.max(min_x, origin.X - range)
		max_x = math.min(max_x, origin.X + range)
		min_z = math.max(min_z, origin.Z - range)
		max_z = math.min(max_z, origin.Z + range)
	end

	min_x = field_min_x + math.floor((min_x - field_min_x) / 3) * 3
	min_z = field_min_z + math.floor((min_z - field_min_z) / 3) * 3

	local best_count = 0
	local best_pure = false
	local best_x, best_z, best_dist

	for x = min_x, max_x, 3 do
		for z = min_z, max_z, 3 do
			if origin and range_sq then
				const ox, oz = x - origin.X, z - origin.Z
				if ox * ox + oz * oz > range_sq then
					continue
				end
			end

			const count, raw_dist, comp = count_at(x, z, fx, fz, flame_count, chains, true)
			if count == 0 then
				continue
			end

			const pure_mark = comp ~= 0 and chains ~= nil and count == chains.comp_flames[comp]
			const dist = if pure_mark
				then (x - start_x) * (x - start_x) + (z - start_z) * (z - start_z)
				else raw_dist

			if
				(
					count > best_count
					or count == best_count
						and (
							pure_mark and not best_pure
							or pure_mark == best_pure and best_dist and dist < best_dist
						)
				)
				and not (context.Avoid and Hit(context.Avoid, start_pos, Vector3.new(x, start_y, z)))
			then
				best_count = count
				best_pure = pure_mark
				best_x = x
				best_z = z
				best_dist = dist
			end
		end
	end

	if start_comp ~= 0 and start_count >= best_count and CheckRange(start_pos, origin, range) then
		return true
	end

	return if best_x and best_z then FarmParticle(Vector3.new(best_x, 0, best_z), 3) else true
end, true, { "NoFarm" })
return nil
