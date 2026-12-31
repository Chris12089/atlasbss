const Manager = require("@s/core/manager")
const State = require("@s/state")

const StateConfig = require("@s/core/config").State
const GetField = require("@s/listeners/get_item_field")

const Items = require("@s/listeners/state").Items
const Balloons = Items.Balloon
const Marks = Items.Mark

type Zone = {
	x: number,
	z: number,
	radius_sq: number,
	mark: boolean,
}

type ZoneData = {
	x: { number },
	z: { number },
	r: { number },
	counts: { number },
	count: number,
	balloons: number,
}

const BALLOON_RADIUS = 10
const CHECK_INTERVAL = 0.25

local active_zones: { Zone }?
local next_check = 0

const function get_min_dist_sq(origin: Vector3, group: { Zone }): number
	local min_dist = math.huge
	const ox = origin.X
	const oz = origin.Z

	for _, zone in group do
		const dx = zone.x - ox
		const dz = zone.z - oz
		const distance = dx * dx + dz * dz

		if distance < min_dist then
			min_dist = distance
		end
	end

	return min_dist
end

const function add_zone(zone_data: ZoneData, pos: Vector3, radius: number)
	const index = zone_data.count + 1
	zone_data.count = index
	zone_data.x[index] = pos.X
	zone_data.z[index] = pos.Z
	zone_data.r[index] = radius
	zone_data.counts[index] = 1
end

const function collect_zones(field: string): ZoneData
	const zone_data = {
		x = {},
		z = {},
		r = {},
		counts = {},
		count = 0,
		balloons = 0,
	}

	if StateConfig.balloons then
		for i, data in Balloons do
			const pos = data.Body.Position
			if GetField(pos, data, Balloons, i) == field then
				add_zone(zone_data, pos, BALLOON_RADIUS)
			end
		end
	end

	zone_data.balloons = zone_data.count
	if StateConfig.marks then
		for i, data in Marks do
			const pos = data.Position
			if GetField(pos, data, Marks, i) == field then
				add_zone(zone_data, pos, data.Radius)
			end
		end
	end

	return zone_data
end

const function build_group(zone_data: ZoneData, center_index: number, expected_count: number): { Zone }
	const x, z, r = zone_data.x, zone_data.z, zone_data.r
	const center_x = x[center_index]
	const center_z = z[center_index]
	const center_radius = r[center_index]

	const group = {
		{
			x = center_x,
			z = center_z,
			radius_sq = center_radius * center_radius,
			mark = center_index > zone_data.balloons,
		},
	}

	if expected_count <= 1 then
		return group
	end

	local size = 1
	for i = 1, zone_data.count do
		if i == center_index then
			continue
		end

		const dx = center_x - x[i]
		const dz = center_z - z[i]
		const distance = dx * dx + dz * dz

		const radius = r[i]
		const radius_sum = center_radius + radius

		if distance < radius_sum * radius_sum then
			size += 1
			group[size] = { x = x[i], z = z[i], radius_sq = radius * radius, mark = i > zone_data.balloons }
		end
	end

	return group
end

const function find_best_overlap(zone_data: ZoneData): { Zone }?
	const total_zones = zone_data.count
	if total_zones == 0 then
		return nil
	end

	const x = zone_data.x
	const z = zone_data.z
	const r = zone_data.r
	const counts = zone_data.counts

	if total_zones == 1 then
		return build_group(zone_data, 1, 1)
	end

	local max_count = 0
	local best_index = 1
	local tie_count = 0

	for i = 1, total_zones do
		const current_x = x[i]
		const current_z = z[i]
		const current_radius = r[i]
		local overlap_count = counts[i]

		for j = i + 1, total_zones do
			const dx = current_x - x[j]
			const dz = current_z - z[j]
			const distance = dx * dx + dz * dz
			const radius_sum = current_radius + r[j]

			if distance < radius_sum * radius_sum then
				overlap_count += 1
				counts[j] += 1
			end
		end

		counts[i] = overlap_count

		if overlap_count > max_count then
			max_count = overlap_count
			best_index = i
			tie_count = 1
		elseif overlap_count == max_count then
			tie_count += 1
		end
	end

	if tie_count == 1 then
		return build_group(zone_data, best_index, max_count)
	end

	const start_pos = State.Root.Position
	local best_dist = math.huge
	local best_group

	for i = 1, total_zones do
		if counts[i] ~= max_count then
			continue
		end

		const group = build_group(zone_data, i, max_count)
		const dist = get_min_dist_sq(start_pos, group)

		if not best_group or dist < best_dist then
			best_dist = dist
			best_group = group
		end
	end

	return best_group
end

-- Preserve zone eligibility and rank only stacked marks. Balloons still qualify as fallback targets.
const function CheckOverlap(pos: Vector3): (boolean, number, boolean)
	if not active_zones then
		return true, 0, true
	end

	local inside = false
	local hits, marks = 0, 0
	for _, zone in active_zones do
		if zone.mark then
			marks += 1
		end

		const dx = pos.X - zone.x
		const dz = pos.Z - zone.z
		if dx * dx + dz * dz < zone.radius_sq then
			inside = true
			if zone.mark then
				hits += 1
			end
		end
	end

	return inside, hits, hits == marks
end

Manager.Add("overlap", function(): boolean
	const now = os.clock()
	if now < next_check then
		return true
	end

	next_check = now + CHECK_INTERVAL
	const field = State.FieldName

	if not field then
		return false
	end

	active_zones = find_best_overlap(collect_zones(field))
	return true
end, { "NoFarm" })

return CheckOverlap
