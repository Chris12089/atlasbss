const State = require("@s/state")
const Snowballs = require("@s/listeners/state").Items.Snowball
const HasObstacle = require("@s/movement/pathfinding/find_nodes").HasObstacle
const PreRender = require("@s/services").RunService.PreRender

const DIRECTIONS = 16
const STEPS = { 8, 16, 32 }
const STEP_TIME = 0.1
const LOOK_AHEAD = { 0.25, 0.5, 0.75, 1 }
const BLAST_MARGIN = 4
const OBSTACLE_COST = 10000
const GOAL_COST = 0.3
const TURN_COST = 0.5
const GOAL_TURN_COST = 0.1

const offsets = { Vector3.zero }
for i = 1, DIRECTIONS do
	const angle = i / DIRECTIONS * math.pi * 2
	const direction = Vector3.new(math.cos(angle), 0, math.sin(angle))
	for _, step in STEPS do
		table.insert(offsets, direction * step)
	end
end

export type Targets = { [BasePart]: number }
export type PathCost = (from: Vector3, to: Vector3) -> number

local last_offset = Vector3.zero
local walk_speed = 16

const function flat_distance(a: Vector3, b: Vector3): number
	const dx, dz = a.X - b.X, a.Z - b.Z
	return math.sqrt(dx * dx + dz * dz)
end

const function Clamp(pos: Vector3, inset: number?): Vector3
	const center, size = State.FieldPosition, State.FieldSize
	if not center or not size then
		return pos
	end

	const half_x = math.max(size.X / 2 - (inset or 0), 0)
	const half_z = math.max(size.Z / 2 - (inset or 0), 0)

	return Vector3.new(
		math.clamp(pos.X, center.X - half_x, center.X + half_x),
		pos.Y,
		math.clamp(pos.Z, center.Z - half_z, center.Z + half_z)
	)
end

const function get_cost(
	start: Vector3,
	offset: Vector3,
	speed: number,
	targets: Targets,
	range: number,
	bounded: boolean,
	goal: Vector3?,
	path_cost: PathCost?
): number
	const length = offset.Magnitude

	const function at(time: number): Vector3
		const pos = start + (if length > 0 then offset * math.min(speed * time / length, 1) else offset)
		return if bounded then Clamp(pos) else pos
	end

	local cost = 0
	for _, time in LOOK_AHEAD do
		const pos = at(time)
		local nearest = math.huge

		for target, radius in targets do
			const on_top = flat_distance(start, target.Position) < radius / 2
			const velocity = if on_top then Vector3.zero else target.AssemblyLinearVelocity
			const distance = flat_distance(pos, target.Position + velocity * time)
			nearest = math.min(nearest, distance)
			cost += math.max(radius - distance, 0) ^ 2
		end

		if nearest < math.huge then
			cost += math.max(nearest - range, 0) ^ 2
		end
	end

	for landing, ball in Snowballs do
		if ball then
			for _, time in LOOK_AHEAD do
				const distance = flat_distance(at(time), landing)
				cost += math.max(ball.Radius + BLAST_MARGIN - distance, 0) ^ 2 * 4
			end
		end
	end

	const ahead = at(1)
	if goal then
		cost += flat_distance(ahead, goal) * GOAL_COST
	end

	if path_cost then
		cost += path_cost(start, ahead)
	end

	if (ahead - start).Magnitude > 1 and HasObstacle(start, ahead) then
		cost += OBSTACLE_COST
	end

	return cost
end

const function Step(targets: Targets, range: number, bounded: boolean, goal: Vector3?, path_cost: PathCost?)
	const root, humanoid = State.Root, State.Humanoid
	const start = root.Position
	const turn_cost = if goal then GOAL_TURN_COST else TURN_COST
	local best, best_cost = Vector3.zero, math.huge

	if humanoid.WalkSpeed > 0 then
		walk_speed = humanoid.WalkSpeed
	end

	const choices: { Vector3 } = table.clone(offsets)
	if goal and flat_distance(start, goal) < STEPS[#STEPS] then
		const to_goal: Vector3 = Vector3.new(goal.X - start.X, 0, goal.Z - start.Z)
		table.insert(choices, to_goal)
	end

	for _, offset in choices do
		const cost = get_cost(start, offset, walk_speed, targets, range, bounded, goal, path_cost)
			+ (offset - last_offset).Magnitude * turn_cost

		if cost < best_cost then
			best, best_cost = offset, cost
		end
	end

	const destination = if bounded then Clamp(start + best) else start + best
	last_offset = if goal then destination - start else best
	const end_time = os.clock() + STEP_TIME

	repeat
		const offset = destination - root.Position
		const flat = Vector3.new(offset.X, 0, offset.Z)
		humanoid:Move(if flat.Magnitude > 1 then flat.Unit else Vector3.zero, false)
		PreRender:Wait()
	until os.clock() >= end_time or humanoid.Health <= 0 or State.Context.Cancelled
end

return {
	Clamp = Clamp,
	Step = Step,
}
