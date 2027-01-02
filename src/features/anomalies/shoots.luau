const Types = require("@s/types")
const State = require("@s/state")

const Walk = require("@s/movement/walk")
const PreRender = require("@s/services").RunService.PreRender
const Bamboo = require("@s/listeners/state").Items.Bamboo

export type BambooShoot = {
	read ID: number,
	--- A cylinder on its side, so X is the height
	read Platform: BasePart,
	read Column: number,
	--- It can be jumped on
	read Solid: boolean,
	--- It doesn't need more pollen
	read Grown: boolean,
	--- From 0 to 1
	read Progress: number,
	--- The token is above this one
	read HasToken: boolean,
}

const TARGET_RANGE = 14
const OBSTACLE_MARGIN = 1.5

--- No new tries from the ground after this
const CLIMB_TIME = 20
const MAX_CLIMB_TIME = 45
--- How long it takes to walk to the first shoot, and to jump on each one
const WALK_TIME = 4
const JUMP_TIME = 1.4
const MAX_FALLS = 4
const MAX_ATTEMPTS = 3

--- Distance to the first shoot to jump from
const JUMP_DISTANCE = 9
--- The root is 3 studs above what it stands on
const MAX_STAND_HEIGHT = 4.5
const LAUNCH_SPEED = 40
--- Slows down close to the middle of a shoot, so it doesn't go past it
const STEER_RATE = 6

--- Jumps are 1.2 seconds long, the longer ones need a run-up to the edge of the shoot
const RUN_UP_JUMP = 0.9
const RUN_UP_DISTANCE = 3
const MAX_JUMP = 1.1
const JUMP_REACH = 4
--- Tries jumps that are probably too long when there is less time left than this
const LATE_TIME = 30

--- Walks sideways after not moving for this long, other shoots can be in the way
const STUCK_TIME = 0.25
const SIDESTEP_TIME = 0.4

--- Progress of the current anomaly
local last_folder: Instance?
local attempts = 0
--- Jumps longer than this failed before
local max_jump = math.huge
local target_id: number?

const function flat_distance(from: Vector3, to: Vector3): number
	const dx, dz = to.X - from.X, to.Z - from.Z
	return math.sqrt(dx * dx + dz * dz)
end

const function Read(folder: Instance): { Types.BambooShoot }
	if folder ~= last_folder then
		last_folder = folder
		attempts = 0
		max_jump = math.huge
		target_id = nil
	end

	const shoots: { Types.BambooShoot } = {}

	for _, model in folder:GetChildren() do
		const id, column = model:GetAttribute("ShootID"), model:GetAttribute("Column")
		const platform = model:FindFirstChild("Platform")

		if type(id) ~= "number" or type(column) ~= "number" or not platform or not platform:IsA("BasePart") then
			continue
		end

		const need, meter = model:GetAttribute("Need"), model:GetAttribute("Meter")

		table.insert(shoots, {
			ID = id,
			Platform = platform,
			Column = column,
			Solid = model:GetAttribute("Solid") == true,
			Grown = model:GetAttribute("Locked") == true,
			Progress = if type(need) == "number" and need > 0 and type(meter) == "number" then meter / need else 0,
			HasToken = model:GetAttribute("TokenShoot") == true,
		})
	end

	return shoots
end

--- The shoot that's the closest to being done, it finishes one before going to the next one
const function GetTarget(shoots: { Types.BambooShoot }): (Vector3?, number?)
	const start_pos = State.Root.Position
	local best: Types.BambooShoot?
	local best_distance = math.huge

	for _, shoot in shoots do
		if shoot.Grown then
			continue
		elseif shoot.ID == target_id then
			best = shoot
			break
		end

		const distance = flat_distance(start_pos, shoot.Platform.Position)

		if
			not best
			or shoot.Progress > best.Progress
			or shoot.Progress == best.Progress and distance < best_distance
		then
			best, best_distance = shoot, distance
		end
	end

	target_id = if best then best.ID else nil
	if best then
		return best.Platform.Position, TARGET_RANGE
	end
	return nil, nil
end

--- Solid shoots block the way, so farming has to walk around them
const function GetObstacles(shoots: { Types.BambooShoot }, y: number): Types.AvoidMap
	const obstacles: Types.AvoidMap = {}

	for _, shoot in shoots do
		if shoot.Solid then
			const pos = shoot.Platform.Position
			obstacles[Vector3.new(pos.X, y, pos.Z)] = shoot.Platform.Size.Y / 2 + OBSTACLE_MARGIN
		end
	end

	return obstacles
end

--- Platforms to jump on, one from each column. The last one has the token above it.
--- Also returns the distance of the longest jump. One long jump costs a lot more than a few short ones
const function get_route(shoots: { Types.BambooShoot }): ({ BasePart }?, number)
	const columns: { [number]: { BasePart } } = {}
	local token_shoot: Types.BambooShoot?

	for _, shoot in shoots do
		if not shoot.Solid then
			continue
		elseif shoot.HasToken then
			token_shoot = shoot
		else
			const column = columns[shoot.Column] or {}
			columns[shoot.Column] = column
			table.insert(column, shoot.Platform)
		end
	end

	const last = token_shoot
	if not last then
		return nil, 0
	end

	columns[last.Column] = { last.Platform }
	const costs: { [BasePart]: number } = {}
	const previous: { [BasePart]: BasePart } = {}

	for column = 2, last.Column do
		for _, platform in columns[column] or {} do
			local best_cost = math.huge

			for _, other in columns[column - 1] or {} do
				const cost = (costs[other] or 0) + flat_distance(other.Position, platform.Position) ^ 4
				if cost < best_cost then
					best_cost = cost
					previous[platform] = other
				end
			end
			costs[platform] = best_cost
		end
	end

	const route = { last.Platform }
	local longest = 0

	for _ = 2, last.Column do
		const platform = previous[route[1]]
		if not platform then
			return nil, 0
		end

		longest = math.max(longest, flat_distance(platform.Position, route[1].Position))
		table.insert(route, 1, platform)
	end

	return route, longest
end

const function is_unlocked(folder: Instance): boolean
	const status = Bamboo.Status
	if status == "Claimed" or status == "Ended" then
		return false
	end

	--there is no status if the anomaly started before the script
	const columns = folder:GetAttribute("Columns")
	return status == "Unlocked" or columns ~= nil and folder:GetAttribute("ColumnsDone") == columns
end

const function CanClimb(folder: Instance, shoots: { Types.BambooShoot }): boolean
	if attempts >= MAX_ATTEMPTS or not is_unlocked(folder) then
		return false
	end

	const route, longest = get_route(shoots)
	if not route then
		return false
	end

	const end_time = Bamboo.EndTime
	const time_left = if end_time then end_time - workspace:GetServerTimeNow() else LATE_TIME

	if time_left < WALK_TIME + #route * JUMP_TIME then
		return false
	elseif time_left <= LATE_TIME then
		return true
	end

	--more shoots make the jumps shorter
	return longest <= math.min(State.Humanoid.WalkSpeed * MAX_JUMP + JUMP_REACH, max_jump)
end

const function get_height(platform: BasePart, pos: Vector3): number
	return pos.Y - (platform.Position.Y + platform.Size.X / 2)
end

const function is_on(platform: BasePart, pos: Vector3): boolean
	const height = get_height(platform, pos)
	return height > 1
		and height < MAX_STAND_HEIGHT
		and flat_distance(platform.Position, pos) < platform.Size.Y / 2 + 1.5
end

--- Where to stand on a shoot to jump to the next one
const function get_launch_pos(from: BasePart, to: BasePart, pos: Vector3, speed: number): Vector3
	const start, jump = from.Position, to.Position - from.Position
	const distance = math.sqrt(jump.X * jump.X + jump.Z * jump.Z)

	if distance <= speed * RUN_UP_JUMP then
		return start
	end

	const moved = ((pos.X - start.X) * jump.X + (pos.Z - start.Z) * jump.Z) / distance
	return if moved < RUN_UP_DISTANCE then to.Position else pos
end

const function steer(humanoid: Humanoid, pos: Vector3, target: Vector3)
	const offset = Vector3.new(target.X - pos.X, 0, target.Z - pos.Z)
	const distance = offset.Magnitude

	if distance < 0.3 then
		humanoid:Move(Vector3.zero, false)
	else
		const speed = math.min(distance * STEER_RATE / humanoid.WalkSpeed, 1)
		humanoid:Move(offset.Unit * speed, false)
	end
end

--- Jumps up the shoots to the token, true if it was claimed.
--- Jumping on a shoot launches the player a lot higher than on the ground
const function Climb(folder: Instance): boolean
	attempts += 1

	local route, longest = get_route(Read(folder))
	if not route then
		return false
	end

	const root = State.Root
	const humanoid = State.Humanoid
	const start = os.clock()

	local index = 1
	local falls = 0
	local launching: BasePart?

	local last_move = start
	local sidestep_until = 0

	while
		Bamboo.Status ~= "Claimed"
		and Bamboo.Status ~= "Ended"
		and not Walk.Stopped(humanoid)
		and folder.Parent
		and falls < MAX_FALLS
	do
		const now = os.clock()
		if now - start > (if index > 1 then MAX_CLIMB_TIME else CLIMB_TIME) then
			break
		end

		const pos = root.Position
		const velocity = root.AssemblyLinearVelocity
		const grounded = humanoid.FloorMaterial ~= Enum.Material.Air and get_height(route[1], pos) < 1

		if launching then
			if velocity.Y > LAUNCH_SPEED or not is_on(launching, pos) then
				launching = nil
			else
				Walk.Jump()
			end
		elseif velocity.Y < LAUNCH_SPEED and is_on(route[index], pos) then
			launching = route[index]
			--it keeps jumping on the last one until the token is collected
			index = math.min(index + 1, #route)
			Walk.Jump()
		elseif grounded and index > 1 then
			index = 1
			falls += 1

			if longest > humanoid.WalkSpeed * RUN_UP_JUMP then
				max_jump = longest - 1
				break
			end

			--more shoots could be done now
			const new_route, new_longest = get_route(Read(folder))
			if new_route then
				route, longest = new_route, new_longest
			end
		elseif grounded then
			if flat_distance(pos, route[1].Position) < JUMP_DISTANCE then
				Walk.Jump()
			elseif velocity.X * velocity.X + velocity.Z * velocity.Z > 9 then
				last_move = now
			elseif now - last_move > STUCK_TIME then
				last_move = now + SIDESTEP_TIME
				sidestep_until = last_move
			end
		end

		local target = route[index].Position
		if launching then
			target = get_launch_pos(launching, route[index], pos, humanoid.WalkSpeed)
		elseif now < sidestep_until then
			target = pos + Vector3.new(target.Z - pos.Z, 0, pos.X - target.X)
		end

		steer(humanoid, pos, target)
		PreRender:Wait()
	end

	humanoid:Move(Vector3.zero, false)
	return Bamboo.Status == "Claimed"
end

return {
	Read = Read,
	GetTarget = GetTarget,
	GetObstacles = GetObstacles,

	CanClimb = CanClimb,
	Climb = Climb,
}
