const Types = require("@s/types")
const Manager = require("@s/core/manager")

const State = require("@s/state")
const Config = require("@s/core/config")
const Items = require("@s/listeners/state").Items

const SetField = require("@s/movement/field").Set
const FindField = require("@s/movement/field").Find
const CanPlay = require("@s/features/anomalies/can_play")
const Guard = require("@s/utils/guard")
const Shoots = require("@s/features/anomalies/shoots")

const Walk = require("@s/movement/walk")
const Stopped = Walk.Stopped

const Services = require("@s/services")
const UserInputService = Services.UserInputService
const PreRender = Services.RunService.PreRender

const FIELD = "Bamboo Field"
const GROW_RANGE = 14
const ROOT_HEIGHT = 3

const MAX_HOPS = 40
const MAX_MISSES = 4
const MAX_GRABS = 2
const HOP_TIMEOUT = 5
const PRESS_TIMEOUT = 1
const RETRY_COOLDOWN = 20

local growing: number?
local retry_at = 0
local retry_folder: Instance?
local spring: ConnectionGarbage?

const function get_state(): Types.BambooState
	const state: Types.BambooState = Items.Bamboo or { TokenUp = true, Status = "Locked", SpringHeight = 40 }
	Items.Bamboo = state

	if not state.TokenPos then
		const particles = workspace:FindFirstChild("Particles")
		const part = if particles
			then particles:FindFirstChild("BambooMinigameLock") or particles:FindFirstChild("BambooMinigameToken")
			else nil

		if part and part:IsA("BasePart") then
			state.TokenPos = part.Position
		end
	end

	return state
end

const function get_limits(state: Types.BambooState): Types.JumpLimits
	const humanoid = State.Humanoid
	const gravity = workspace.Gravity
	const power = humanoid.JumpPower
	const ground = if humanoid.UseJumpPower then power * power / (2 * gravity) else humanoid.JumpHeight

	return {
		Height = state.SpringHeight or ground,
		GroundHeight = ground,
		Speed = humanoid.WalkSpeed,
		Gravity = gravity,
	}
end

const function press_jump(on_shoot: boolean)
	if on_shoot then
		if not spring or not spring.Function then
			for _, conn in getconnections(UserInputService.JumpRequest) do
				const fn = conn.Function
				if fn and string.find(debug.info(fn, "s"), "BambooMinigameListener", 1, true) then
					spring = conn
					break
				end
			end
		end

		if spring then
			spring:Fire()
		end
	end

	Walk.Jump()
end

const function hop(folder: Instance, target: Vector3, radius: number, on_shoot: boolean, done: () -> boolean): boolean
	const humanoid = State.Humanoid
	const root = State.Root
	const start = os.clock()
	local launched = false

	while not Stopped(humanoid) and folder.Parent and os.clock() - start < HOP_TIMEOUT do
		const rising = root.AssemblyLinearVelocity.Y

		if not launched then
			launched = rising > 10

			if not launched then
				if os.clock() - start > PRESS_TIMEOUT then
					return false
				end
				press_jump(on_shoot)
			end
		elseif done() then
			return true
		elseif rising < 5 and humanoid.FloorMaterial ~= Enum.Material.Air then
			return false
		end

		humanoid:Move(if launched then Shoots.Steer(root.Position, target, radius) else Vector3.zero, false)
		PreRender:Wait()
	end

	return false
end

const function walk_next_to(shoot: Types.Shoot)
	const pos = State.Root.Position
	const flat = Vector3.new(pos.X - shoot.Top.X, 0, pos.Z - shoot.Top.Z)
	const distance = shoot.Radius + 4

	if flat.Magnitude > distance + 1 then
		const spot = shoot.Top + flat.Unit * distance
		Walk.WalkTo(State.Humanoid, State.Root, spot, 2)
	end
end

const function climb(folder: Instance, token: Vector3): boolean
	const humanoid = State.Humanoid
	const visited: { [number]: boolean? } = {}
	local misses, grabs = 0, 0

	const function claimed(): boolean
		const state = Items.Bamboo
		return state ~= nil and state.Status == "Claimed"
	end

	for _ = 1, MAX_HOPS do
		if claimed() then
			return true
		elseif Stopped(humanoid) or not folder.Parent or misses >= MAX_MISSES or grabs >= MAX_GRABS then
			return false
		end

		const state = get_state()
		const limits = get_limits(state)
		const shoots = Shoots.Read(folder)

		const pos = State.Root.Position
		const here = Shoots.StandingOn(shoots, pos)

		if here then
			visited[here.ID] = true
		elseif Walk.InAir(State.Character, humanoid) then
			if not Walk.WaitUntilLanded(State.Character, humanoid) then
				return false
			end
			continue
		end

		const id = if here then here.ID else nil
		local target = Shoots.NextHop(shoots, id, token, limits, pos.Y - ROOT_HEIGHT, pos)

		if target == "token" and here then
			const other = if state.Status == "Locked"
				then Shoots.NextUnvisited(shoots, here.ID, limits, visited)
				else nil

			if not other then
				grabs += 1
				hop(folder, token, 0, true, claimed)
				continue
			end

			target = other
		end

		if not target or target == "token" then
			return false
		end

		const shoot = target
		if not here then
			walk_next_to(shoot)
		end

		const landed = hop(folder, shoot.Top, shoot.Radius, here ~= nil, function()
			const root = State.Root
			const current = Shoots.StandingOn(Shoots.Read(folder), root.Position)
			return current ~= nil and current.ID == shoot.ID and root.AssemblyLinearVelocity.Y < 5
		end)

		if not landed then
			misses += 1
		end
	end

	return claimed()
end

const function get_obstacles(shoots: { Types.Shoot }, y: number): Types.AvoidMap
	const obstacles: Types.AvoidMap = {}

	for _, shoot in shoots do
		if shoot.Solid then
			obstacles[Vector3.new(shoot.Top.X, y, shoot.Top.Z)] = shoot.Radius + 1.5
		end
	end

	return obstacles
end

const function play(context: Types.Context): boolean | string
	const folder = Items.Anomaly.BambooMinigame
	if not folder or not CanPlay(FIELD) then
		return true
	end

	if folder ~= retry_folder then
		retry_folder = folder
		retry_at = 0
		growing = nil
	end

	const console = assert(State.Console)
	const shoots = Shoots.Read(folder)
	const state = get_state()
	const pos = State.Root.Position
	const token = state.TokenPos

	if
		token
		and state.TokenUp
		and state.Status ~= "Claimed"
		and os.clock() >= retry_at
		and FindField(pos) == FIELD
		and Shoots.NextHop(shoots, nil, token, get_limits(state), pos.Y - ROOT_HEIGHT, pos)
	then
		console.Status(nil, "Climbing Bamboo Shoots")
		SetField(FIELD, true)

		const claimed = climb(folder, token)
		State.Humanoid:Move(Vector3.zero, false)

		if claimed then
			console.Log("Claimed the bamboo token")
		else
			retry_at = os.clock() + RETRY_COOLDOWN
		end

		return false
	end

	const shoot = Shoots.PickGrow(shoots, pos, growing)
	growing = if shoot then shoot.ID else nil

	if not shoot and state.Status == "Claimed" then
		return true
	end

	console.Status(nil, "Growing Bamboo Shoots")
	SetField(FIELD, true)

	const y = assert(State.FieldPosition).Y + 1
	context.Avoid = get_obstacles(shoots, y)
	context.SkipAvoidMobs = true

	if shoot then
		context.Origin = Vector3.new(shoot.Top.X, y, shoot.Top.Z)
		context.Range = GROW_RANGE

		context.IgnorePrio = true
		context.IgnoreTokenLink = true
	end

	return "farm"
end

const function get_folder(): Instance?
	return Items.Anomaly.BambooMinigame
end

Manager.Add("bamboo_shoots", Guard("Auto Bamboo Shoots", get_folder, play))

const function refresh()
	const enabled = Config.State.bamboo_shoots and Items.Anomaly.BambooMinigame ~= nil
	Manager.Cancel("bamboo_shoots", enabled, State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("bamboo_shoots", refresh)
return nil
