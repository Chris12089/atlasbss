const Types = require("@s/types")
const State = require("@s/state")
const Remotes = require("@s/remotes")

const RunService = require("@s/services").RunService
const PreRender = RunService.PreRender
const PreSimulation = RunService.PreSimulation
const ShiftLock = require("@s/movement/face").ShiftLock

const Walk = require("@s/movement/walk")
const DistanceSq = Walk.HorizontalDistanceSquared

const function stopped(humanoid: Humanoid, root: BasePart): boolean
	return Walk.Stopped(humanoid)
		or State.Humanoid ~= humanoid
		or State.Root ~= root
		or State.Character.Parent == nil
		or humanoid.Parent ~= State.Character
		or root.Parent ~= State.Character
end

type PlayerStats = {
	WalkSpeed: number,
	JumpSpeed: number,
	Gravity: number,
	RootHeight: number,
}

type Flight = {
	Time: number,
	OpenTime: number,
	CoastDistance: number,
	CloseHeight: number,
}

type GroundPoint = {
	Position: Vector3,
	Usable: boolean,
	PathIndex: number?,
	WalkTime: number,
}

type Candidate = {
	Landing: number,
	TotalTime: number,
	Flight: Flight,
}

const GLIDE_SPEED = 70
const GLIDE_FALL_SPEED = 24

--game blocks opening until 0.2s after falling
const MIN_OPEN_TIME = 0.24
const TAKEOFF_TIMEOUT = 0.65
const PRESS_INTERVAL = 1 / 60

--game waits 0.1s before moving you
const HOVER_TIME = 0.11

--deceleration after closing the glider, measured in game
const COAST_DECELERATION = 145

--smaller drops count as slopes or steps
const LEDGE_HEIGHT = 3

const params = RaycastParams.new()
params.RespectCanCollide = true

-- Keep deployment failures separate from missed landings after a confirmed open.
const RETRY_DELAYS = { 2, 5, 10, 20, 30 }
local failures = 0
local disabled_until = 0
local landing_failures = 0
local landing_disabled_until = 0
local retry_character = State.Character

const function refresh_retries()
	if retry_character ~= State.Character then
		retry_character = State.Character
		failures, disabled_until = 0, 0
		landing_failures, landing_disabled_until = 0, 0
	end
end

const function record_landing(success: boolean)
	if success then
		landing_failures, landing_disabled_until = 0, 0
	else
		-- Allow a single miss before suppressing optional shortcuts.
		landing_failures = math.min(landing_failures + 1, #RETRY_DELAYS + 1)
		if landing_failures > 1 then
			landing_disabled_until = os.clock() + RETRY_DELAYS[landing_failures - 1]
		end
	end
end

const function horizontal_distance(from: Vector3, to: Vector3): number
	return math.sqrt(DistanceSq(from, to))
end

const function get_player_stats(): PlayerStats?
	if Remotes.Cache().EquippedParachute ~= "Glider" then
		return nil
	end

	const humanoid = State.Humanoid
	const gravity = workspace.Gravity

	return {
		WalkSpeed = humanoid.WalkSpeed,
		JumpSpeed = if humanoid.UseJumpPower then humanoid.JumpPower else math.sqrt(2 * gravity * humanoid.JumpHeight),
		Gravity = gravity,
		RootHeight = humanoid.HipHeight + State.Root.Size.Y / 2,
	}
end

const function update_raycast_params()
	params.ExcludeInstances = { State.Character }
	params.CollisionGroup = State.Root.CollisionGroup
end

const function coast_distance(player: PlayerStats, time: number): number
	const slowing = math.min(time, math.max(GLIDE_SPEED - player.WalkSpeed, 0) / COAST_DECELERATION)
	return GLIDE_SPEED * slowing - COAST_DECELERATION / 2 * slowing * slowing + player.WalkSpeed * (time - slowing)
end

const function fall_time(player: PlayerStats, height: number): number
	const sink, gravity = GLIDE_FALL_SPEED, player.Gravity
	return (math.sqrt(sink * sink + 2 * gravity * math.max(height, 0)) - sink) / gravity
end

const function calculate_flight(player: PlayerStats, distance: number, rise: number): Flight?
	const walk_speed, jump_speed, gravity = player.WalkSpeed, player.JumpSpeed, player.Gravity

	const peak_time = jump_speed / gravity
	const slope = GLIDE_FALL_SPEED / GLIDE_SPEED
	const slowing = (GLIDE_SPEED - walk_speed) / COAST_DECELERATION

	local open = MIN_OPEN_TIME
	while true do
		const remaining = distance - walk_speed * open
		if remaining <= 0 then
			return nil
		end

		const height = jump_speed * open - gravity / 2 * open * open - rise
		const height_left = height - remaining * slope - 3

		if height_left >= 0 then
			local fall = math.sqrt(height_left / (gravity / 2 + slope * COAST_DECELERATION / 2))

			if fall > slowing then
				const lost = GLIDE_FALL_SPEED - slope * walk_speed
				const slowed = coast_distance(player, slowing) - walk_speed * slowing

				const left = height_left + slope * slowed
				fall = (math.sqrt(lost * lost + 2 * gravity * left) - lost) / gravity
			end

			const coast = coast_distance(player, fall)
			if coast < remaining then
				const glide = remaining - coast

				return {
					Time = open + HOVER_TIME + glide / GLIDE_SPEED + fall,
					OpenTime = open,
					CoastDistance = coast,
					CloseHeight = height - glide * slope,
				}
			end

			return nil
		end

		if open >= peak_time then
			return nil
		end

		open = math.min(open + 0.04, peak_time)
	end
end

const function find_ground(position: Vector3, depth: number, root_height: number): Vector3?
	const hit = workspace:Raycast(position + Vector3.new(0, 3, 0), Vector3.new(0, -depth - root_height - 3, 0), params)
	return if hit then Vector3.new(position.X, hit.Position.Y + root_height, position.Z) else nil
end

const function is_flight_clear(from: Vector3, to: Vector3, flight: Flight, player: PlayerStats): boolean
	const direction = Vector3.new(to.X - from.X, 0, to.Z - from.Z).Unit

	if not find_ground(to + direction * 6, LEDGE_HEIGHT, player.RootHeight) then
		return false
	end

	const function jump_position(time: number): Vector3
		const height = player.JumpSpeed * time - player.Gravity / 2 * time * time
		return from + direction * player.WalkSpeed * time + Vector3.new(0, height, 0)
	end

	const points = {
		jump_position(flight.OpenTime / 2),
		jump_position(flight.OpenTime),
		to - direction * flight.CoastDistance + Vector3.new(0, flight.CloseHeight, 0),
		to + Vector3.yAxis,
	}

	const rotation = CFrame.lookAlong(Vector3.zero, direction)
	local last = from

	for _, point in points do
		const offset = point - last

		if
			workspace:Raycast(last, offset, params)
			or workspace:Blockcast(rotation + last, Vector3.new(3, 4, 3), offset, params)
		then
			return false
		end

		last = point
	end

	return true
end

const function find_ledge(high: Vector3, low: Vector3, player: PlayerStats): Vector3
	const depth = high.Y - low.Y + LEDGE_HEIGHT
	const low_point = Vector3.new(low.X, high.Y, low.Z)
	local safe, unsafe = 0, 1

	for _ = 1, 4 do
		const middle = (safe + unsafe) / 2
		const ground = find_ground(high:Lerp(low_point, middle), depth, player.RootHeight)

		if ground and high.Y - ground.Y < LEDGE_HEIGHT then
			safe = middle
		else
			unsafe = middle
		end
	end

	return high:Lerp(low_point, safe)
end

const function add_ground_point(
	ground_points: { GroundPoint },
	position: Vector3,
	usable: boolean,
	index: number?,
	player: PlayerStats
)
	const last = ground_points[#ground_points]
	if last then
		const from = last.Position
		const falling = from.Y - position.Y > LEDGE_HEIGHT
		const distance = if falling then horizontal_distance(from, position) else (position - from).Magnitude
		last.WalkTime = distance / player.WalkSpeed
	end

	table.insert(ground_points, {
		Position = position,
		Usable = usable,
		PathIndex = index,
		WalkTime = 0,
	})
end

const function add_ground_between(ground_points: { GroundPoint }, from: Vector3, to: Vector3, player: PlayerStats)
	const highest_y = math.max(from.Y, to.Y)
	const depth = math.abs(from.Y - to.Y) + LEDGE_HEIGHT

	const step_count = math.ceil(horizontal_distance(from, to) / 5)
	local last = from

	for i = 1, step_count do
		const flat = from:Lerp(to, i / step_count)
		const above = Vector3.new(flat.X, highest_y, flat.Z)
		const ground = if i == step_count then to else find_ground(above, depth, player.RootHeight)

		if ground and last.Y - ground.Y > LEDGE_HEIGHT then
			const edge = find_ledge(last, ground, player)

			if horizontal_distance(last, edge) > 1 then
				add_ground_point(ground_points, edge, true, nil, player)
			end
		end

		if i < step_count then
			add_ground_point(ground_points, ground or flat, ground ~= nil, nil, player)
			last = ground or last
		end
	end
end

const function find_fastest_flights(ground_points: { GroundPoint }, player: PlayerStats): { [number]: number? }
	const count = #ground_points
	const flights: { [number]: number? } = {}

	const best: { [number]: number } = {
		[count] = 0,
	}

	const candidates: { Candidate } = {}
	for i = count - 1, 1, -1 do
		const ground_point = ground_points[i]
		const from = ground_point.Position
		local best_time = ground_point.WalkTime + best[i + 1]

		if ground_point.Usable then
			table.clear(candidates)
			local travelled = 0

			for j = i + 1, count do
				travelled += ground_points[j - 1].WalkTime * player.WalkSpeed
				if travelled > 400 then
					break
				end

				if not ground_points[j].Usable then
					continue
				end

				const to = ground_points[j].Position
				const distance = horizontal_distance(from, to)
				const after = best[j] + 0.15

				if distance / GLIDE_SPEED + MIN_OPEN_TIME + HOVER_TIME + after >= best_time then
					continue
				end

				const flight = calculate_flight(player, distance, to.Y - from.Y)
				if flight and flight.Time + after < best_time then
					table.insert(candidates, { Landing = j, TotalTime = flight.Time + after, Flight = flight })
				end
			end

			table.sort(candidates, function(a: Candidate, b: Candidate): boolean
				return a.TotalTime < b.TotalTime
			end)

			for k = 1, math.min(#candidates, 12) do
				const candidate = candidates[k]

				if is_flight_clear(from, ground_points[candidate.Landing].Position, candidate.Flight, player) then
					best_time = candidate.TotalTime
					flights[i] = candidate.Landing
					break
				end
			end
		end

		best[i] = best_time
	end

	return flights
end

const function add_route_section(
	result: Types.Path,
	path: Types.Path,
	ground_points: { GroundPoint },
	player: PlayerStats
)
	const flights = find_fastest_flights(ground_points, player)
	local i = 1

	while i <= #ground_points do
		const landing = flights[i]

		if landing then
			table.insert(result, { Position = ground_points[i].Position, Label = "" })
			table.insert(result, { Position = ground_points[landing].Position, Label = "Glide" })
			i = landing
		else
			i += 1
			const ground_point = ground_points[i]

			if ground_point and ground_point.PathIndex then
				table.insert(result, path[ground_point.PathIndex])
			end
		end
	end
end

const function GetRoute(start: Vector3, path: Types.Path): Types.Path
	refresh_retries()
	if os.clock() < math.max(disabled_until, landing_disabled_until) then
		return path
	end
	const player = get_player_stats()
	if not player or player.WalkSpeed <= 0 or GLIDE_SPEED <= player.WalkSpeed then
		return path
	end

	update_raycast_params()
	const result: Types.Path = {}
	local ground_points: { GroundPoint } = {}

	const function add_path_point(position: Vector3, index: number?, previous: Vector3?): Vector3
		const ground = find_ground(position, LEDGE_HEIGHT, player.RootHeight)
		const point = ground or position

		if previous then
			add_ground_between(ground_points, previous, point, player)
		end

		add_ground_point(ground_points, point, ground ~= nil, index, player)
		return point
	end

	local last = add_path_point(start)

	for i, point in path do
		const label = point.Label

		if label == "" then
			last = add_path_point(point.Position, i, last)
		elseif label == "Jump" or label == "Jump1" then
			last = add_path_point(point.Position, i)
		else
			add_route_section(result, path, ground_points, player)
			table.insert(result, point)

			ground_points = {}
			last = add_path_point(point.Position)
		end
	end

	add_route_section(result, path, ground_points, player)
	return result
end

const function wait_until_can_jump(humanoid: Humanoid, root: BasePart, timeout: number): boolean
	const end_time = os.clock() + timeout

	while not stopped(humanoid, root) and os.clock() < end_time do
		if humanoid:GetState() == Enum.HumanoidStateType.Running then
			return true
		end
		PreRender:Wait()
	end

	return false
end

const function press(humanoid: Humanoid)
	humanoid.Jump = false
	humanoid.Jump = true
end

const function walk_to_takeoff(humanoid: Humanoid, root: BasePart, target: Vector3, player: PlayerStats): Flight?
	const start = root.Position
	const end_time = os.clock() + 1

	while not stopped(humanoid, root) and os.clock() < end_time and DistanceSq(start, root.Position) < 36 do
		if humanoid:GetState() ~= Enum.HumanoidStateType.Running or humanoid.FloorMaterial == Enum.Material.Air then
			break
		end
		const position = root.Position
		const flight = calculate_flight(player, horizontal_distance(position, target), target.Y - position.Y)

		if flight and is_flight_clear(position, target, flight, player) then
			return flight
		end

		const offset = Vector3.new(target.X - position.X, 0, target.Z - position.Z)
		if offset.Magnitude < 4 then
			break
		end

		humanoid:Move(offset.Unit, false)
		PreRender:Wait()
		if stopped(humanoid, root) then
			return nil
		end
		const current = get_player_stats()
		if not current or current.Gravity ~= player.Gravity or current.RootHeight ~= player.RootHeight then
			break
		end
		player.WalkSpeed = current.WalkSpeed
		player.JumpSpeed = current.JumpSpeed
	end

	if not stopped(humanoid, root) then
		humanoid:Move(Vector3.zero, false)
	end
	return nil
end

-- Estimate an optimistic range only once descending. Allow for hover travel,
-- landing tolerance and momentum from speed buffs before ruling out a late open.
const function missed_window(root: BasePart, height: number, distance: number, forward: number): boolean
	const velocity = root.AssemblyLinearVelocity
	if velocity.Y >= 0 then
		return false
	end
	if height <= -LEDGE_HEIGHT or forward <= 0 then
		return true
	end
	const speed = math.max(GLIDE_SPEED, Vector3.new(velocity.X, 0, velocity.Z).Magnitude)
	const remaining = HOVER_TIME + (height + LEDGE_HEIGHT) / GLIDE_FALL_SPEED
	return distance > speed * remaining + 4
end

const function do_glide(
	humanoid: Humanoid,
	root: BasePart,
	target: Vector3,
	player: PlayerStats,
	flight: Flight,
	required: boolean?
): boolean
	refresh_retries()
	const started = os.clock()
	const end_time = started + flight.Time + 2

	const start = root.Position
	const direction = Vector3.new(target.X - start.X, 0, target.Z - start.Z).Unit

	local airborne, primed, attempted = false, false, false
	local opened, closing, interrupted = false, false, false
	local next_press = 0
	local missed = false

	-- Capture even a short-lived deployment between simulation updates.
	const added = root.ChildAdded:Connect(function(child)
		if child.Name == "SteeringVelocity" then
			opened = true
		end
	end)

	const removed = root.ChildRemoved:Connect(function(child)
		if child.Name == "SteeringVelocity" and opened and not closing then
			interrupted = true
		end
	end)

	-- The takeoff jump suppresses JumpRequest. Prime once on entry to freefall
	-- so a slow frame does not consume the entire window for the second press.
	const function prime()
		if primed or attempted or opened or stopped(humanoid, root) then
			return
		end
		if os.clock() - started < MIN_OPEN_TIME and not root:FindFirstChild("SteeringVelocity") then
			primed = true
			press(humanoid)
		end
	end
	const changed = humanoid.StateChanged:Connect(function(_, state)
		if state == Enum.HumanoidStateType.Freefall and humanoid:GetState() == state then
			prime()
		end
	end)

	const function fly()
		Walk.Jump()
		local previous, previous_time = start, 0
		while os.clock() < end_time and not stopped(humanoid, root) do
			const elapsed = os.clock() - started
			const position = root.Position
			const offset = Vector3.new(target.X - position.X, 0, target.Z - position.Z)
			const distance = offset.Magnitude
			const move_direction = if distance > 0 then offset.Unit else Vector3.zero
			const deployed = root:FindFirstChild("SteeringVelocity") ~= nil
			opened = opened or deployed

			if opened and not deployed and not closing then
				interrupted = true
			end
			if humanoid.FloorMaterial ~= Enum.Material.Air then
				if airborne or opened or elapsed >= TAKEOFF_TIMEOUT then
					break
				end
			else
				airborne = true
				humanoid.Jump = false
				if deployed then
					if not closing then
						const fall = fall_time(player, position.Y - target.Y)
						-- Allow up to half a slow frame of forward travel, capped for sudden stalls.
						const dt = elapsed - previous_time
						local lead = 0
						if dt > 1 / 30 then
							const travel = (position - previous):Dot(direction)
							lead = math.clamp(travel * 0.5 * (1 - 1 / (30 * dt)), 0, 3)
						end
						closing = offset:Dot(direction) <= coast_distance(player, fall) + lead
					end
					if closing and elapsed >= next_press then
						press(humanoid)
						next_press = elapsed + PRESS_INTERVAL
					end
				elseif not opened and elapsed < MIN_OPEN_TIME then
					prime()
				elseif not opened and not missed and elapsed >= flight.OpenTime and elapsed >= next_press then
					missed = missed_window(root, position.Y - target.Y, distance, offset:Dot(direction))
					if not missed and root.CFrame.LookVector:Dot(move_direction) > 0.97 then
						attempted = true
						press(humanoid)
						next_press = elapsed + PRESS_INTERVAL
					end
				end
			end
			humanoid:Move(if distance > 1 then move_direction else Vector3.zero, false)
			previous, previous_time = position, elapsed
			PreSimulation:Wait()
		end
	end

	const ok, reason = pcall(fly)
	changed:Disconnect()
	added:Disconnect()
	removed:Disconnect()
	if not stopped(humanoid, root) then
		humanoid:Move(Vector3.zero, false)
	end
	humanoid.Jump = false
	if not ok then
		error(reason)
	end
	if stopped(humanoid, root) then
		return false
	end

	if opened then
		failures = 0
		disabled_until = 0
	elseif attempted then
		failures = math.min(failures + 1, #RETRY_DELAYS)
		disabled_until = os.clock() + RETRY_DELAYS[failures]
	end

	local landed = wait_until_can_jump(humanoid, root, 2)
	if stopped(humanoid, root) then
		return false
	end

	local success = false
	if landed and math.abs(root.Position.Y - target.Y) < LEDGE_HEIGHT then
		if not opened or interrupted then
			success = DistanceSq(root.Position, target) < 16
		else
			-- WalkTo only checks horizontal distance. Verify elevation after correction too.
			success = Walk.WalkTo(humanoid, root, target, 4, false)
				and math.abs(root.Position.Y - target.Y) < LEDGE_HEIGHT
		end
	end

	if stopped(humanoid, root) then
		return false
	end
	if opened and not required then
		record_landing(success)
	end
	return success
end

const function Glide(target: Vector3): boolean
	const humanoid, root = State.Humanoid, State.Root

	if not wait_until_can_jump(humanoid, root, 2) then
		return false
	end

	const player = get_player_stats()
	update_raycast_params()
	const flight = if player then walk_to_takeoff(humanoid, root, target, player) else nil

	if not player or not flight or stopped(humanoid, root) then
		return false
	end

	return do_glide(humanoid, root, target, player, flight)
end

const function GlideOnly(target: Vector3): boolean
	const humanoid, root = State.Humanoid, State.Root

	if Remotes.Cache().EquippedParachute ~= "Glider" then
		return false
	end
	if not ShiftLock(false) or not wait_until_can_jump(humanoid, root, 2) then
		return false
	end

	const player = get_player_stats()
	if not player then
		return false
	end
	update_raycast_params()
	const landing = find_ground(target, LEDGE_HEIGHT, player.RootHeight)
	const flight = if landing then walk_to_takeoff(humanoid, root, landing, player) else nil

	if not landing or not flight or stopped(humanoid, root) then
		return false
	end

	return do_glide(humanoid, root, landing, player, flight, true)
end

return {
	GetRoute = GetRoute,
	Glide = Glide,
	GlideOnly = GlideOnly,
}
