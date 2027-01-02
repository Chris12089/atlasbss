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
}

type ZoneData = {
	x: { number },
	z: { number },
	r: { number },
	counts: { number },
	distance: { number },
	nearest: { number },
	count: number,
}

const BALLOON_RADIUS = 10
const CHECK_INTERVAL = 0.25

local active_zones: { Zone }?
local cached_field: string?
local next_check = 0

-- Reuse scratch arrays. Only the winning group escapes the overlap check.
const scratch: ZoneData = {
	x = {},
	z = {},
	r = {},
	counts = {},
	distance = {},
	nearest = {},
	count = 0,
}

const function add_zone(zone_data: ZoneData, pos: Vector3, radius: number)
	const index = zone_data.count + 1
	zone_data.count = index
	zone_data.x[index] = pos.X
	zone_data.z[index] = pos.Z
	zone_data.r[index] = radius
	zone_data.counts[index] = 1
end

const function collect_zones(field: string): ZoneData
	const zone_data = scratch
	zone_data.count = 0

	if StateConfig.balloons then
		for i, data in Balloons do
			const pos = data.Body.Position
			if GetField(pos, data, Balloons, i) == field then
				add_zone(zone_data, pos, BALLOON_RADIUS)
			end
		end
	end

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
		{ x = center_x, z = center_z, radius_sq = center_radius * center_radius },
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
			group[size] = { x = x[i], z = z[i], radius_sq = radius * radius }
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
		const radius = r[1]
		return { { x = x[1], z = z[1], radius_sq = radius * radius } }
	end

	const origin = State.Root.Position
	const distances, nearest = zone_data.distance, zone_data.nearest
	for i = 1, total_zones do
		const dx = x[i] - origin.X
		const dz = z[i] - origin.Z
		distances[i] = dx * dx + dz * dz
		nearest[i] = distances[i]
	end

	local max_count = 0
	local best_index = 1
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
				-- Only direct neighbors belong to each group.
				nearest[i] = math.min(nearest[i], distances[j])
				nearest[j] = math.min(nearest[j], distances[i])
			end
		end

		if overlap_count > max_count or (overlap_count == max_count and nearest[i] < nearest[best_index]) then
			max_count = overlap_count
			best_index = i
		end
	end

	return build_group(zone_data, best_index, max_count)
end

const function CheckOverlap(pos: Vector3): boolean
	if not active_zones then
		return true
	end

	const px = pos.X
	const pz = pos.Z

	for _, zone in active_zones do
		const dx = px - zone.x
		const dz = pz - zone.z

		if dx * dx + dz * dz < zone.radius_sq then
			return true
		end
	end

	return false
end

Manager.Add("overlap", function(): boolean
	const field = State.FieldName
	if not field then
		cached_field = nil
		active_zones = nil
		return false
	end

	const now = os.clock()
	if cached_field == field and now < next_check then
		return true
	end

	active_zones = find_best_overlap(collect_zones(field))
	cached_field = field

	next_check = now + CHECK_INTERVAL
	return true
end, { "NoFarm" })

return CheckOverlap
