--where to go when mobs are too close, and when to give up on a walk that leads past one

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

--the same for the nearest of several mobs
const function Nearest(from: Point, to: Point, mobs: { Point }): number
	local nearest = math.huge
	for _, mob in mobs do
		nearest = math.min(nearest, Closest(from, to, mob))
	end
	return nearest
end

--[[
	The nearest point of the field that is `radius` away from every mob, on the way that stays furthest from them.
	Without such a point: the furthest one.
]]
const function Escape(me: Point, mobs: { Point }, center: Point, size: Point, radius: number): Point
	const half_x, half_z = math.max(size.X / 2 - MARGIN, 0), math.max(size.Z / 2 - MARGIN, 0)
	local best: Point = { X = me.X, Z = me.Z }
	local best_away, best_way, best_length = -1, -1, math.huge

	for x = center.X - half_x, center.X + half_x, STEP do
		for z = center.Z - half_z, center.Z + half_z, STEP do
			const point = { X = x, Z = z }
			const away = math.min(Nearest(point, point, mobs), radius)
			--whole studs, so a slightly wider way does not cost a much longer walk
			const way = math.floor(Nearest(me, point, mobs))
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

--a chosen way out stays good until a mob walks to its end or into the way
const function Good(me: Point, goal: Point, mobs: { Point }, radius: number): boolean
	return Nearest(goal, goal, mobs) >= radius
		and Closest(me, me, goal) >= 2
		and Nearest(me, goal, mobs) >= math.min(PASS_RANGE, radius / 2)
end

--true when the way comes within `range` of the mob; walking away from a mob that is already close is fine
const function LeadsInto(me: Point, goal: Point, mob: Point, range: number): boolean
	const way = Closest(me, goal, mob)
	return way < range and way < Closest(me, me, mob) - 0.1
end

return { Closest = Closest, Nearest = Nearest, Escape = Escape, Good = Good, LeadsInto = LeadsInto }
