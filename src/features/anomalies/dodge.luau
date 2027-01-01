const Types = require("@s/types")

export type FieldBounds = {
	Center: Vector3,
	HalfX: number,
	HalfZ: number,
}

const CLEARANCE = 2
const ROUTE_ANGLES = 12
const RETREAT_ANGLES = 16
const RETREAT_STEP = 4
const RETREAT_RANGE = 60
const TAU = math.pi * 2

const function center_of(zone: Vector3 | BasePart): Vector3
	return if typeof(zone) == "Instance" then zone.Position else zone :: Vector3
end

const function flat_distance(a: Vector3, b: Vector3): number
	const dx, dz = b.X - a.X, b.Z - a.Z
	return math.sqrt(dx * dx + dz * dz)
end

const function Inside(zones: Types.AvoidMap, pos: Vector3): boolean
	for zone, radius in zones do
		if flat_distance(center_of(zone), pos) < radius then
			return true
		end
	end

	return false
end

const function Clear(zones: Types.AvoidMap, from: Vector3, to: Vector3): boolean
	const dx, dz = to.X - from.X, to.Z - from.Z
	const length_sq = dx * dx + dz * dz

	for zone, radius in zones do
		const center = center_of(zone)
		if flat_distance(center, to) < radius then
			return false
		end

		if flat_distance(center, from) < radius or length_sq == 0 then
			continue
		end

		const along = ((center.X - from.X) * dx + (center.Z - from.Z) * dz) / length_sq
		if along > 0 and along < 1 then
			const x, z = from.X + dx * along, from.Z + dz * along
			if flat_distance(center, Vector3.new(x, 0, z)) < radius then
				return false
			end
		end
	end

	return true
end

const function Route(zones: Types.AvoidMap, from: Vector3, goal: Vector3): Vector3?
	if Clear(zones, from, goal) then
		return goal
	elseif Inside(zones, goal) then
		return nil
	end

	const points: { Vector3 } = {}
	for zone, radius in zones do
		const center = center_of(zone)
		const reach = (radius + CLEARANCE) / math.cos(math.pi / ROUTE_ANGLES)

		for i = 0, ROUTE_ANGLES - 1 do
			const angle = i * TAU / ROUTE_ANGLES
			const point = Vector3.new(center.X + math.cos(angle) * reach, goal.Y, center.Z + math.sin(angle) * reach)

			if not Inside(zones, point) then
				table.insert(points, point)
			end
		end
	end

	const cost: { number } = {}
	const done: { boolean } = {}

	for i, point in points do
		cost[i] = if Clear(zones, point, goal) then flat_distance(point, goal) else math.huge
		done[i] = false
	end

	local best: Vector3?
	local best_cost = math.huge

	while true do
		local current: number?
		local current_cost = math.huge

		for i, value in cost do
			if not done[i] and value < current_cost then
				current, current_cost = i, value
			end
		end

		if not current or current_cost >= best_cost then
			return best
		end

		done[current] = true
		const point = points[current]

		const total = current_cost + flat_distance(from, point)
		if total < best_cost and flat_distance(from, point) > 1 and Clear(zones, from, point) then
			best, best_cost = point, total
		end

		for i, other in points do
			const through = current_cost + flat_distance(point, other)
			if not done[i] and through < cost[i] and Clear(zones, other, point) then
				cost[i] = through
			end
		end
	end
end

const function Retreat(zones: Types.AvoidMap, from: Vector3, field: FieldBounds, goal: Vector3?): Vector3?
	local best: Vector3?
	local best_cost = math.huge
	local blocked: Vector3?
	local blocked_cost = math.huge

	for range = RETREAT_STEP, RETREAT_RANGE, RETREAT_STEP do
		if range >= best_cost then
			break
		end

		for i = 0, RETREAT_ANGLES - 1 do
			const angle = i * TAU / RETREAT_ANGLES
			const spot = Vector3.new(from.X + math.cos(angle) * range, from.Y, from.Z + math.sin(angle) * range)

			if
				math.abs(spot.X - field.Center.X) > field.HalfX
				or math.abs(spot.Z - field.Center.Z) > field.HalfZ
				or Inside(zones, spot)
			then
				continue
			end

			const cost = range + if goal then flat_distance(spot, goal) * 0.25 else 0
			if cost < best_cost and Clear(zones, from, spot) then
				best, best_cost = spot, cost
			elseif cost < blocked_cost then
				blocked, blocked_cost = spot, cost
			end
		end
	end

	return best or blocked
end

const function FindSafe(zones: Types.AvoidMap, center: Vector3, range: number, from: Vector3): Vector3?
	if flat_distance(center, from) <= range and not Inside(zones, from) then
		return from
	end

	local best: Vector3?
	local best_dist = math.huge

	for ring = 0, 2 do
		for i = 0, if ring == 0 then 0 else RETREAT_ANGLES - 1 do
			const angle = i * TAU / RETREAT_ANGLES
			const reach = range * ring / 2
			const spot = Vector3.new(center.X + math.cos(angle) * reach, center.Y, center.Z + math.sin(angle) * reach)
			const dist = flat_distance(spot, from)

			if dist < best_dist and not Inside(zones, spot) then
				best, best_dist = spot, dist
			end
		end
	end

	return best
end

return {
	FindSafe = FindSafe,
	Inside = Inside,
	Clear = Clear,
	Route = Route,
	Retreat = Retreat,
}
