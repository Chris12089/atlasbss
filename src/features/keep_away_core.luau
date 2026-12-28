--where to go when a mob is too close, and when to give up on a walk that leads past it

const STEP = 8
const MARGIN = 4
const PASS_RANGE = 20

export type Point = { X: number, Z: number }

--smallest distance between `mob` and the straight way from `from` to `to`
const function Closest(from: Point, to: Point, mob: Point): number
	const dx, dz = to.X - from.X, to.Z - from.Z
	const mx, mz = mob.X - from.X, mob.Z - from.Z
	const length_sq = dx * dx + dz * dz
	const part = if length_sq > 0 then math.clamp((mx * dx + mz * dz) / length_sq, 0, 1) else 0
	const x, z = mx - dx * part, mz - dz * part
	return math.sqrt(x * x + z * z)
end

--[[
	The nearest point of the field that is `radius` away from the mob, on the way that stays furthest from it.
	Without such a point: the furthest one.
]]
const function Escape(me: Point, mob: Point, center: Point, size: Point, radius: number): Point
	const half_x, half_z = math.max(size.X / 2 - MARGIN, 0), math.max(size.Z / 2 - MARGIN, 0)
	local best: Point = { X = me.X, Z = me.Z }
	local best_away, best_way, best_length = -1, -1, math.huge

	for x = center.X - half_x, center.X + half_x, STEP do
		for z = center.Z - half_z, center.Z + half_z, STEP do
			const point = { X = x, Z = z }
			const away = math.min(Closest(point, point, mob), radius)
			--whole studs, so a slightly wider way does not cost a much longer walk
			const way = math.floor(Closest(me, point, mob))
			const length = Closest(me, me, point)

			local better = away > best_away
			if away == best_away then
				better = way > best_way or way == best_way and length < best_length
			end
			if better then
				best, best_away, best_way, best_length = point, away, way, length
			end
		end
	end
	return best
end

--a chosen way out stays good until the mob walks to its end or into the way
const function Good(me: Point, goal: Point, mob: Point, radius: number): boolean
	return Closest(goal, goal, mob) >= radius and Closest(me, me, goal) >= 2 and Closest(me, goal, mob) >= PASS_RANGE
end

return { Closest = Closest, Escape = Escape, Good = Good }
