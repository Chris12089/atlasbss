const Types = require("@s/types")
const State = require("@s/state")

const Zones = require("@s/features/anomalies/zones")
const GetClearance = Zones.GetClearance
const SAFE_DISTANCE = Zones.SafeDistance

const SPOT_ANGLES = 16
const SPOT_DISTANCES = { 1.2, 3, 8, 20, 40 } --studs, the small ones fit between brambles

const WALK_TIME = 2.1 --seconds
const WALK_STEP = 0.15

const HIT_COST = 10
const TARGET_WEIGHT = 0.01
const LAST_SPOT_COST = 0.8 --so it doesn't go back and forth

type Chaser = {
	X: number,
	Z: number,
	Radius: number,
	Speed: number,
}

const function get_distance(from_x: number, from_z: number, to_x: number, to_z: number): number
	const dx, dz = to_x - from_x, to_z - from_z
	return math.sqrt(dx * dx + dz * dz)
end

const function copy_chasers(chasers: { Types.AnomalyChaser }): { Chaser }
	const copy = {}

	for i, chaser in chasers do
		copy[i] = {
			X = chaser.X,
			Z = chaser.Z,
			Radius = chaser.Radius,
			Speed = chaser.Speed,
		}
	end

	return copy
end

const function move_chasers(chasers: { Chaser }, x: number, z: number, seconds: number): number
	local clearance = math.huge

	for _, chaser in chasers do
		const distance = get_distance(chaser.X, chaser.Z, x, z)
		const moved = math.min(chaser.Speed * seconds, distance)

		if moved > 0 then
			chaser.X += (x - chaser.X) / distance * moved
			chaser.Z += (z - chaser.Z) / distance * moved
		end

		clearance = math.min(clearance, distance - moved - chaser.Radius)
	end

	return clearance
end

const function get_danger(clearance: number, seconds: number): number
	if clearance >= SAFE_DISTANCE then
		return 0
	end

	const hit_cost = if clearance < 0 then HIT_COST else 0
	return (SAFE_DISTANCE - clearance + hit_cost) / (1 + seconds) --later is less certain
end

return function(hazards: Types.AnomalyHazards, pos: Vector3, target: Vector3?, range: number?, last: Vector3?): Vector3?
	const field_pos = State.FieldPosition
	const field_size = State.FieldSize

	if not field_pos or not field_size then
		return nil
	end

	const walk = hazards.GetWalk(WALK_TIME, WALK_STEP)
	const steps, static = walk.Steps, walk.Static
	const speed = State.Humanoid.WalkSpeed

	const start_x, start_z = pos.X, pos.Z
	const goal_range = if target then range or 0 else math.huge
	const goal = target or pos

	const min_x, max_x = field_pos.X - field_size.X / 2, field_pos.X + field_size.X / 2
	const min_z, max_z = field_pos.Z - field_size.Z / 2, field_pos.Z + field_size.Z / 2

	local best: Vector3?
	local best_cost = math.huge

	const function get_cost(x: number, z: number): number
		const distance = get_distance(start_x, start_z, x, z)
		const chasers = copy_chasers(walk.Chasers)

		local cost = 0
		local arrived = false
		local static_clearance = SAFE_DISTANCE

		for step, zones in steps do
			const seconds = (step - 1) * WALK_STEP
			const progress = if distance > 0 then math.min(speed * seconds / distance, 1) else 1

			const walk_x = start_x + (x - start_x) * progress
			const walk_z = start_z + (z - start_z) * progress

			if not arrived then
				static_clearance = GetClearance(static, walk_x, walk_z, SAFE_DISTANCE)
				arrived = progress >= 1
			end

			const zone_clearance = GetClearance(zones, walk_x, walk_z, static_clearance)
			const chaser_clearance = move_chasers(chasers, walk_x, walk_z, if step > 1 then WALK_STEP else 0)
			cost += get_danger(math.min(zone_clearance, chaser_clearance), seconds)

			const outside = get_distance(walk_x, walk_z, goal.X, goal.Z) - goal_range
			cost += math.max(outside, 0) * TARGET_WEIGHT

			if cost >= best_cost then
				break
			end
		end

		return cost
	end

	const function check_spot(spot_x: number, spot_z: number)
		const x, z = math.clamp(spot_x, min_x, max_x), math.clamp(spot_z, min_z, max_z)
		const cost = get_cost(x, z)

		if cost < best_cost then
			best, best_cost = Vector3.new(x, pos.Y, z), cost
		end
	end

	if last then
		check_spot(last.X, last.Z)
		best_cost *= LAST_SPOT_COST
	end

	check_spot(pos.X, pos.Z)
	if target then
		check_spot(target.X, target.Z)
	end

	for i = 1, SPOT_ANGLES do
		const angle = 2 * math.pi * i / SPOT_ANGLES
		const x, z = math.cos(angle), math.sin(angle)

		for _, distance in SPOT_DISTANCES do
			check_spot(pos.X + x * distance, pos.Z + z * distance)
		end
	end

	return best
end
