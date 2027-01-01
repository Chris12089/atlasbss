const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const StateConfig = Config.State

const State = require("@s/state")
const Context = State.Context
const Items = require("@s/listeners/state").Items

const Services = require("@s/services")
const Player = Services.LocalPlayer
const WaitWhile = Services.WaitWhile

const Remotes = require("@s/remotes")
const Dodge = require("@s/features/dodge")
const Materials = require("@s/features/materials").Run
const Field = require("@s/movement/field")
const Movement = require("@s/movement")
const GetPath = require("@s/movement/pathfinding").GetPath

const NAME = "Ant Challenge"
const FIELD = "Ant Field"
const DISPENSER = "Ant Pass Dispenser"

const BEES_REQUIRED = 20
const RETRY_COOLDOWN = 60
const START_TIMEOUT = 10
const WANDER_TIME = 3
const WANDER_REACH = 6
const WALL_INSET = Vector3.new(0, 0, 5)
const TOKEN_HEIGHT = 6
const TOKEN_REACH = 3
const ANT_RANGE = 40
const HAZARD_RANGE = 60

const FIRE_RADIUS = 5
const FIRE_COST = 400
const LANE_HALF = 12
const LANE_COST = 150
const BLINK_TIME = 0.5
const MOWER_LENGTH = 24

const ANT_RADIUS: { read [string]: number? } = {
	Ant = 11,
	["Army Ant"] = 13,
	["Fire Ant"] = 11,
	["Flying Ant"] = 13,
	["Giant Ant"] = 18,
}

type Lane = {
	read Z: number,
	read X: number?,
	read Direction: number?,
}

const red_times: { [Instance]: number } = setmetatable({}, { __mode = "k" }) :: any
const mower_starts: { [Instance]: number } = setmetatable({}, { __mode = "k" }) :: any

local next_try = 0

const function get_toy(name: string): (Instance?, Vector3?)
	const toy = workspace.Toys:FindFirstChild(name)
	const platform = if toy then toy:FindFirstChild("Platform") else nil

	if toy and platform and platform:IsA("BasePart") then
		return toy, platform.Position
	end
	return nil, nil
end

const function is_busy(): boolean
	const toy = workspace.Toys:FindFirstChild(NAME)
	const busy = if toy then toy:FindFirstChild("Busy") else nil
	return busy ~= nil and busy:IsA("BoolValue") and busy.Value
end

const function in_arena(pos: Vector3): boolean
	const field = workspace.FlowerZones:FindFirstChild(FIELD)
	if not field or not field:IsA("BasePart") then
		return false
	end

	const offset, half = pos - field.Position, field.Size / 2
	return math.abs(offset.X) < half.X + 5 and math.abs(offset.Z) < half.Z + 5 and math.abs(offset.Y) < 30
end

const function in_challenge(): boolean
	return is_busy() and in_arena(State.Root.Position)
end

const function running(): boolean
	return not Context.Cancelled and State.Active and StateConfig.autofarm and State.Humanoid.Health > 0
end

const function use_toy(name: string): boolean
	const toy, pos = get_toy(name)
	if not toy or not pos then
		return false
	end

	const text, color = Remotes.Button("Toys", true, Player, toy)
	if not text or color == "Red" or not Movement.GummyLeave() then
		return false
	end

	if not GetPath(State.Root.Position, pos, StateConfig.cannon, StateConfig.jump_shortcuts) then
		assert(State.Console).Error(`No path to the {name}`)
		return false
	end

	if not Movement.Move(pos, name) or name == NAME and is_busy() then
		return false
	end

	Remotes.Button("Toys", false, Player, toy)
	return true
end

const function get_passes(): number
	return Remotes.Cache().Eggs.AntPass or 0
end

const function buy_pass(): boolean
	const dispenser = get_toy(DISPENSER)
	const cost = if dispenser then dispenser:FindFirstChild("CostAmount") else nil

	if not cost or not cost:IsA("IntValue") or (Remotes.Cache().Eggs.Ticket or 0) < cost.Value then
		return false
	end

	return use_toy(DISPENSER)
		and WaitWhile(function()
			return not Context.Cancelled and get_passes() == 0
		end, 5)
		and get_passes() > 0
end

const function flat(vector: Vector3): Vector3
	return Vector3.new(vector.X, 0, vector.Z)
end

const function get_targets(): (Dodge.Targets, boolean)
	const targets: Dodge.Targets = {}
	const start_pos = State.Root.Position
	local has_ants = false

	for mob in Items.Mob do
		const radius = ANT_RADIUS[string.match(mob.Name, "^(.-) %(Lvl") or mob.Name]
		const root = if radius then mob:FindFirstChild("HumanoidRootPart") else nil

		if radius and root and root:IsA("BasePart") and in_arena(root.Position) then
			has_ants = true
			if flat(root.Position - start_pos).Magnitude < HAZARD_RANGE then
				targets[root] = radius
			end
		end
	end

	return targets, has_ants
end

const function get_fires(): { Vector3 }
	const fires: { Vector3 } = {}
	const start_pos = State.Root.Position

	for fire in Items.AntFire do
		const emitter = fire:FindFirstChild("FireParticles")
		if emitter and emitter:IsA("ParticleEmitter") and not emitter.Enabled then
			continue
		end

		const pos = if fire:IsA("BasePart")
			then fire.Position
			elseif fire:IsA("Attachment") then fire.WorldPosition
			else nil

		if pos and fire.Parent and flat(pos - start_pos).Magnitude < HAZARD_RANGE then
			table.insert(fires, flat(pos))
		end
	end

	return fires
end

const function is_red(color: Color3): boolean
	return color.R - math.max(color.G, color.B) > 0.2
end

const function get_lanes(): { Lane }
	const lanes: { Lane } = {}
	const toy = workspace.Toys:FindFirstChild(NAME)
	const walls = if toy then toy:FindFirstChild("Walls") else nil
	const obstacles = if toy then toy:FindFirstChild("Obstacles") else nil

	if not walls or not obstacles then
		return lanes
	end

	for _, door in walls:GetDescendants() do
		if door:IsA("BasePart") and door.Name:find("^Door%d$") then
			if is_red(door.Color) then
				red_times[door] = os.clock()
			end

			if os.clock() - (red_times[door] or -math.huge) < BLINK_TIME then
				table.insert(lanes, { Z = door.Position.Z })
			end
		end
	end

	for _, obstacle in obstacles:GetChildren() do
		if obstacle:IsA("PVInstance") then
			const pos = obstacle:GetPivot().Position
			const start = mower_starts[obstacle] or pos.X
			mower_starts[obstacle] = start
			table.insert(lanes, { Z = pos.Z, X = pos.X, Direction = math.sign(pos.X - start) })
		end
	end

	return lanes
end

const function get_path_cost(): Dodge.PathCost
	const fires, lanes = get_fires(), get_lanes()

	return function(from: Vector3, to: Vector3): number
		const start_pos, path = flat(from), flat(to - from)
		const length = path.Magnitude
		const direction = if length > 0 then path / length else Vector3.zero
		local cost = 0

		for _, fire in fires do
			const offset = fire - start_pos
			const along = math.clamp(offset:Dot(direction), 0, length)
			const closest = (offset - direction * along).Magnitude

			if closest < FIRE_RADIUS then
				const inside = offset.Magnitude < FIRE_RADIUS
				const distance = if inside then (offset - path).Magnitude else closest
				cost += math.max(FIRE_RADIUS - distance, 0) / FIRE_RADIUS * FIRE_COST
			end
		end

		for _, lane in lanes do
			const passed = lane.X and lane.Direction and (to.X - lane.X) * lane.Direction < -MOWER_LENGTH
			if not passed then
				const side = to.Z - lane.Z
				const crossing = lane.X and side * (from.Z - lane.Z) < 0
				cost += (if crossing then LANE_HALF else math.max(LANE_HALF - math.abs(side), 0)) * LANE_COST
			end
		end

		return cost
	end
end

const function get_token(): Vector3?
	const start_pos = State.Root.Position
	local nearest: Vector3?
	local nearestd = math.huge

	const function check(pos: Vector3)
		const offset = pos - start_pos
		const distance = math.sqrt(offset.X * offset.X + offset.Z * offset.Z)

		if
			distance > TOKEN_REACH
			and distance < nearestd
			and math.abs(offset.Y) <= TOKEN_HEIGHT
			and flat(pos - Dodge.Clamp(pos)).Magnitude < TOKEN_REACH
		then
			nearest, nearestd = pos, distance
		end
	end

	const field = Items.Field.None
	if not field then
		return nil
	end

	for _, bucket in { field.Token, field.TreatToken, field.PriorityToken, field.TokenLink } do
		for _, pos in bucket do
			check(pos)
		end
	end

	for _, token in field.BuffToken do
		check(token.Pos)
	end

	return nearest
end

const function get_wander(): Vector3
	const center, size = State.FieldPosition or State.Root.Position, State.FieldSize or Vector3.zero
	return center + Vector3.new((math.random() - 0.5) * size.X, 0, (math.random() - 0.5) * size.Z)
end

const function fight()
	assert(State.Console).Status(true, "Doing", NAME)
	Field.Set(FIELD)
	State.FieldSize = assert(State.FieldSize) - WALL_INSET

	const stingers = StateConfig.stingers and StateConfig.stingers_wl[NAME]
	const star_saw = StateConfig.starsaw and StateConfig.starsaw_wl[NAME]
	local wander, wander_end = get_wander(), os.clock() + WANDER_TIME

	while running() and in_challenge() do
		const targets, has_ants = get_targets()
		const path_cost = get_path_cost()

		if has_ants and (stingers or star_saw) then
			Materials(Context, { Skip = true, Stingers = stingers, StarSaw = star_saw })
		end

		if os.clock() >= wander_end or flat(wander - State.Root.Position).Magnitude < WANDER_REACH then
			wander, wander_end = get_wander(), os.clock() + WANDER_TIME
		end

		Dodge.Step(targets, ANT_RANGE, true, get_token() or wander, path_cost)
	end

	State.Humanoid:Move(Vector3.zero, false)
end

Manager.Add("ant_challenge", function(): boolean
	if in_challenge() then
		fight()
		return false
	end

	if os.clock() < next_try or State.Bees < BEES_REQUIRED or is_busy() then
		return true
	end

	next_try = os.clock() + RETRY_COOLDOWN

	if get_passes() == 0 and not (StateConfig.ant_buy_pass and buy_pass()) then
		return not Context.Cancelled
	end

	if not use_toy(NAME) then
		return not Context.Cancelled
	end

	const started = WaitWhile(function()
		return not Context.Cancelled and not in_challenge()
	end, START_TIMEOUT)

	if started and in_challenge() then
		next_try = 0
		fight()
	elseif not Context.Cancelled then
		assert(State.Console).Error("The Ant Challenge didn't start")
	end

	return false
end, { "Passive" })

const FlowersToggle = require("@s/listeners/events/flowers")

const function refresh()
	next_try = 0
	FlowersToggle()
	Manager.Cancel("ant_challenge", StateConfig.ant, State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("ant", refresh)
Config.OnChange("ant_buy_pass", refresh)

return nil
