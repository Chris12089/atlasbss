export type Shoot = {
	read ID: number,
	read Top: Vector3,
	read Radius: number,
	read Solid: boolean,
	read Grown: boolean,
	read Progress: number,
}

export type JumpLimits = {
	read Height: number,
	read GroundHeight: number,
	read Speed: number,
	read Gravity: number,
}

const STAND_MARGIN = 1.5
const STAND_MIN = 0.5
const STAND_MAX = 7

const ROOT_HEIGHT = 3
const HEIGHT_MARGIN = 2
const DISTANCE_SCALE = 0.7

const function flat_distance(a: Vector3, b: Vector3): number
	const dx, dz = b.X - a.X, b.Z - a.Z
	return math.sqrt(dx * dx + dz * dz)
end

const function Read(folder: Instance): { Shoot }
	const shoots: { Shoot } = {}

	for _, node in folder:GetChildren() do
		const id = node:GetAttribute("ShootID")
		const platform = node:FindFirstChild("Platform")

		if type(id) ~= "number" or not platform or not platform:IsA("BasePart") then
			continue
		end

		const size = platform.Size
		const grown = node:GetAttribute("Locked") == true
		const meter, need = node:GetAttribute("Meter"), node:GetAttribute("Need")
		local progress = if grown then 1 else 0

		if not grown and type(meter) == "number" and type(need) == "number" and need > 0 then
			progress = math.clamp(meter / need, 0, 1)
		end

		table.insert(shoots, {
			ID = id,
			Top = platform.Position + Vector3.new(0, size.X / 2, 0),
			Radius = size.Y / 2,
			Solid = node:GetAttribute("Solid") == true,
			Grown = grown,
			Progress = progress,
		})
	end

	return shoots
end

const function PickGrow(shoots: { Shoot }, pos: Vector3, current: number?): Shoot?
	local best: Shoot?

	for _, shoot in shoots do
		if shoot.Grown then
			continue
		elseif shoot.ID == current then
			return shoot
		end

		if
			not best
			or shoot.Progress > best.Progress
			or shoot.Progress == best.Progress and flat_distance(shoot.Top, pos) < flat_distance(best.Top, pos)
		then
			best = shoot
		end
	end

	return best
end

const function StandingOn(shoots: { Shoot }, pos: Vector3): Shoot?
	for _, shoot in shoots do
		const height = pos.Y - shoot.Top.Y

		if
			shoot.Solid
			and height > STAND_MIN
			and height < STAND_MAX
			and flat_distance(shoot.Top, pos) <= shoot.Radius + STAND_MARGIN
		then
			return shoot
		end
	end

	return nil
end

const function can_jump(rise: number, distance: number, height: number, jump: JumpLimits): boolean
	if rise > height - HEIGHT_MARGIN then
		return false
	end

	const speed = math.sqrt(2 * jump.Gravity * height)
	const time = (speed + math.sqrt(speed * speed - 2 * jump.Gravity * rise)) / jump.Gravity
	return distance <= jump.Speed * time * DISTANCE_SCALE
end

const function can_hop(from: Shoot, to: Shoot, jump: JumpLimits): boolean
	return to.Solid and can_jump(to.Top.Y - from.Top.Y, flat_distance(from.Top, to.Top) - to.Radius, jump.Height, jump)
end

const function can_grab(from: Shoot, token: Vector3, jump: JumpLimits): boolean
	return can_jump(token.Y - from.Top.Y - ROOT_HEIGHT, flat_distance(from.Top, token), jump.Height, jump)
end

const function count_hops(shoots: { Shoot }, goals: { Shoot }, jump: JumpLimits): { [number]: number? }
	const hops: { [number]: number? } = {}
	const queue: { Shoot } = {}

	for _, goal in goals do
		hops[goal.ID] = 0
		table.insert(queue, goal)
	end

	local index = 1
	while index <= #queue do
		const to = queue[index]
		const count = assert(hops[to.ID]) + 1
		index += 1

		for _, from in shoots do
			if from.Solid and not hops[from.ID] and can_hop(from, to, jump) then
				hops[from.ID] = count
				table.insert(queue, from)
			end
		end
	end

	return hops
end

const function find(shoots: { Shoot }, id: number?): Shoot?
	for _, shoot in shoots do
		if shoot.ID == id then
			return shoot
		end
	end

	return nil
end

const function best_neighbour(
	shoots: { Shoot },
	from: Shoot?,
	hops: { [number]: number? },
	jump: JumpLimits,
	ground_y: number,
	pos: Vector3?
): Shoot?
	const origin = if from then from.Top else pos
	local best: Shoot?
	local best_hops, best_dist = math.huge, math.huge

	for _, shoot in shoots do
		const count = hops[shoot.ID]
		if not count or not shoot.Solid or shoot == from then
			continue
		end

		const reachable = if from
			then can_hop(from, shoot, jump)
			else shoot.Top.Y - ground_y <= jump.GroundHeight - HEIGHT_MARGIN / 2

		const dist = if origin then flat_distance(origin, shoot.Top) else 0
		if reachable and (count < best_hops or count == best_hops and dist < best_dist) then
			best, best_hops, best_dist = shoot, count, dist
		end
	end

	return best
end

const function NextHop(
	shoots: { Shoot },
	from: number?,
	token: Vector3,
	jump: JumpLimits,
	ground_y: number,
	pos: Vector3?
): (Shoot | "token")?
	const goals: { Shoot } = {}
	for _, shoot in shoots do
		if shoot.Solid and can_grab(shoot, token, jump) then
			if shoot.ID == from then
				return "token"
			end
			table.insert(goals, shoot)
		end
	end

	const hops = count_hops(shoots, goals, jump)
	return best_neighbour(shoots, find(shoots, from), hops, jump, ground_y, pos)
end

const function NextUnvisited(shoots: { Shoot }, from: number, jump: JumpLimits, visited: { [number]: boolean? }): Shoot?
	const goals: { Shoot } = {}
	for _, shoot in shoots do
		if shoot.Solid and not visited[shoot.ID] then
			table.insert(goals, shoot)
		end
	end

	const start = find(shoots, from)
	return if start then best_neighbour(shoots, start, count_hops(shoots, goals, jump), jump, 0) else nil
end

const function Steer(pos: Vector3, target: Vector3, radius: number): Vector3
	const flat = Vector3.new(target.X - pos.X, 0, target.Z - pos.Z)
	const distance = flat.Magnitude

	if distance < 0.5 then
		return Vector3.zero
	elseif pos.Y - ROOT_HEIGHT < target.Y and distance < radius + 3 then
		return Vector3.zero
	end

	return flat.Unit
end

return {
	Read = Read,
	PickGrow = PickGrow,
	StandingOn = StandingOn,
	NextHop = NextHop,
	NextUnvisited = NextUnvisited,
	Steer = Steer,
}
