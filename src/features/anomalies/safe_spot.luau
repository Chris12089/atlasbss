const Types = require("@s/types")
const State = require("@s/state")

const Zones = require("@s/features/anomalies/zones")
const GetClearance = Zones.GetClearance
const SAFE_DISTANCE = Zones.SafeDistance

--- Gaps between brambles are only 3 studs, so small steps matter
const SPOT_DISTANCES = { 1.2, 3, 8, 20, 40 }
const SPOT_ANGLES = 16

--- How far ahead a walk is checked, in seconds
const WALK_TIME = 2.1
const WALK_STEP = 0.15

const TARGET_WEIGHT = 0.01
--- Being hit is a lot worse than being close
const HIT_COST = 10
--- Other spots have to be this much better than the last one, so it doesn't go back and forth
const LAST_SPOT_COST = 0.8

--- The spot in the field with the safest walk to it, it can be the current position.
--- `last` is the spot it's already walking to
return function(hazards: Types.AnomalyHazards, pos: Vector3, target: Vector3?, range: number?, last: Vector3?): Vector3?
	const field_pos = State.FieldPosition
	const field_size = State.FieldSize

	if not field_pos or not field_size then
		return nil
	end

	const walk = hazards.GetWalk(WALK_TIME, WALK_STEP)
	const steps, static, chasers = walk.Steps, walk.Static, walk.Chasers
	const speed = State.Humanoid.WalkSpeed

	const goal = target or pos
	const goal_range = range or 0
	const goal_weight = if target then TARGET_WEIGHT else 0

	const min_x, max_x = field_pos.X - field_size.X / 2, field_pos.X + field_size.X / 2
	const min_z, max_z = field_pos.Z - field_size.Z / 2, field_pos.Z + field_size.Z / 2

	local best: Vector3?
	local best_cost = math.huge
	const chase_x: { number }, chase_z: { number } = {}, {}

	const function check_spot(spot_x: number, spot_z: number)
		const x, z = math.clamp(spot_x, min_x, max_x), math.clamp(spot_z, min_z, max_z)
		const dx, dz = x - pos.X, z - pos.Z
		const distance = math.sqrt(dx * dx + dz * dz)
		local cost = 0

		--doesn't change anymore after arriving
		local static_clearance = SAFE_DISTANCE
		local arrived = false

		for i, chaser in chasers do
			chase_x[i], chase_z[i] = chaser.X, chaser.Z
		end

		for step, zones in steps do
			const time = (step - 1) * WALK_STEP
			const alpha = if distance > 0 then math.min(speed * time / distance, 1) else 1
			const walk_x, walk_z = pos.X + dx * alpha, pos.Z + dz * alpha

			if not arrived then
				static_clearance = GetClearance(static, walk_x, walk_z, SAFE_DISTANCE)
				arrived = alpha >= 1
			end
			local clearance = GetClearance(zones, walk_x, walk_z, static_clearance)

			for i, chaser in chasers do
				const to_x, to_z = walk_x - chase_x[i], walk_z - chase_z[i]
				const gap = math.sqrt(to_x * to_x + to_z * to_z)
				const move = if step > 1 then math.min(chaser.Speed * WALK_STEP, gap) else 0

				if move > 0 then
					chase_x[i] += to_x / gap * move
					chase_z[i] += to_z / gap * move
				end
				clearance = math.min(clearance, gap - move - chaser.Radius)
			end

			if clearance < SAFE_DISTANCE then
				--later steps are less certain
				const danger = SAFE_DISTANCE - clearance + (if clearance < 0 then HIT_COST else 0)
				cost += danger / (1 + time)
			end

			const goal_x, goal_z = goal.X - walk_x, goal.Z - walk_z
			const outside = math.sqrt(goal_x * goal_x + goal_z * goal_z) - goal_range
			cost += math.max(outside, 0) * goal_weight

			if cost >= best_cost then
				return
			end
		end

		best = Vector3.new(x, pos.Y, z)
		best_cost = cost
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
