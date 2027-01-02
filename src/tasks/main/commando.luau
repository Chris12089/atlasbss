const Types = require("@s/types")
const Manager = require("@s/core/manager")

const Config = require("@s/core/config")
const StateConfig = Config.State

const State = require("@s/state")
const Context = State.Context

const Services = require("@s/services")
const Heartbeat = Services.RunService.Heartbeat
const PreRender = Services.RunService.PreRender
const WaitWhile = Services.WaitWhile

const Items = require("@s/listeners/state").Items
const Remotes = require("@s/remotes")
const Move = require("@s/movement").Move
const Farm = require("@s/tasks").Farm

const CheckRange = require("@s/tasks/farm/utils/check_range")
const IsChasing = require("@s/tasks/farm/avoid/avoid_mobs").IsChasing
const UseMaterials = require("@s/tasks/farm/avoid/mob_materials")

const NAME = "Commando Chick"
const CENTER = Vector3.new(520, 46.5, 161)
const LEDGE = Vector3.new(470, 52.4, 166)
const EDGE = Vector3.new(475.4, 52.4, 166)
const LEDGE_HEIGHT = 50

const ROOM_MIN = Vector3.new(480, 0, 122)
const ROOM_MAX = Vector3.new(559, 0, 200)
const ROOM_RANGE = 62
const AVOID_RANGE = 14
const KEEP_RANGE = 30

local next_try = 0

type Chick = { Model: Model, Root: BasePart, Humanoid: Humanoid }

const function find_chick(): Chick?
	for model in Items.Commando do
		const root = model:FindFirstChild("HumanoidRootPart")
		const humanoid = model:FindFirstChildOfClass("Humanoid")

		if model:IsA("Model") and root and root:IsA("BasePart") and humanoid and IsChasing(model) then
			return { Model = model, Root = root, Humanoid = humanoid }
		end
	end

	return nil
end

const function wait_for_chick(): Chick?
	local chick = find_chick()
	WaitWhile(function()
		chick = find_chick()
		return not chick and not Context.Cancelled and State.Humanoid.Health > 0
	end, 8)
	return chick
end

const function is_hiding(chick: Chick): boolean
	const emote = chick.Model:FindFirstChild("Emote")
	return emote ~= nil and emote:IsA("StringValue") and emote.Value == "Hide"
end

const function flatten(pos: Vector3): Vector3
	return Vector3.new(pos.X, 0, pos.Z)
end

const function pick_direction(reach: number, current: number, score: (point: Vector3) -> number): Vector3
	const pos = flatten(State.Root.Position)
	local best, best_score = Vector3.zero, current

	for i = 0, 15 do
		const angle = i * math.pi / 8
		const dir = Vector3.new(math.cos(angle), 0, math.sin(angle))
		const point = (pos + dir * reach):Max(ROOM_MIN):Min(ROOM_MAX)
		const point_score = score(point)

		if (point - pos).Magnitude > 1 and point_score > best_score + 0.01 then
			best, best_score = dir, point_score
		end
	end

	return best
end

const function dodge(chick: Chick)
	const pos = flatten(State.Root.Position)
	const chick_pos = flatten(chick.Root.Position)
	const velocity = flatten(chick.Root.AssemblyLinearVelocity)
	const speed = velocity.Magnitude

	if speed > 10 then
		const dir = velocity.Unit
		const ahead = (pos - chick_pos):Dot(dir)

		const function get_gap(point: Vector3): number
			return math.min((point - chick_pos):Cross(dir).Magnitude, AVOID_RANGE)
		end

		const gap = get_gap(pos)
		if ahead > -6 and gap < AVOID_RANGE then
			const time = math.clamp(ahead / speed, 0.15, 1)
			State.Humanoid:Move(pick_direction(State.Humanoid.WalkSpeed * time, gap, get_gap), false)
			return
		end
	end

	const distance = (pos - chick_pos).Magnitude
	const dir = if distance < KEEP_RANGE
		then pick_direction(12, distance, function(point)
			return (point - chick_pos).Magnitude
		end)
		else Vector3.zero

	State.Humanoid:Move(dir, false)
end

const function step_toward(target: Vector3): number
	const offset = flatten(target - State.Root.Position)
	const distance = offset.Magnitude
	State.Humanoid:Move(if distance > 0.3 then offset.Unit * math.min(distance / 4, 1) else Vector3.zero, false)
	return distance
end

const function step_to(target: Vector3): boolean
	local distance = math.huge
	WaitWhile(function()
		PreRender:Wait()
		distance = step_toward(target)
		return distance > 0.5 and not Context.Cancelled and State.Humanoid.Health > 0
	end, 3)
	return distance <= 0.5 and not Context.Cancelled
end

const function is_on_ledge(): boolean
	return State.Root.Position.Y > LEDGE_HEIGHT
end

const function enter(): boolean
	if StateConfig.commando_edge then
		return Move(LEDGE, NAME) and step_to(EDGE)
	end
	return Move(CENTER, NAME)
end

const function get_options(chick: Chick?): Types.Context
	return {
		NoFarm = true,
		NoField = true,
		LootOnly = chick == nil,
		LootTreats = chick == nil,

		Origin = CENTER,
		Range = ROOM_RANGE,
		Avoid = if chick then { [chick.Root] = AVOID_RANGE } else nil,
		AvoidMobs = chick ~= nil,

		IgnorePrio = true,
		IgnoreTokenLink = true,
		IgnoreHeight = true,

		SkipFlower = true,
		SkipMask = true,
		SkipMats = true,
		SkipConvert = true,
		SkipSprinklers = true,
		SkipStatus = true,
	}
end

const function respawn(chick: Chick): (boolean, boolean)
	if not Move(LEDGE, NAME) or not step_to(LEDGE) then
		return false, false
	end

	WaitWhile(function()
		return chick.Model.Parent ~= nil and not Context.Cancelled
	end, 8)

	const gone = chick.Model.Parent == nil
	return not Context.Cancelled and enter(), gone
end

const function fight(chick: Chick): boolean
	const console = assert(State.Console)
	console.Status(nil, "Killing", chick.Model.Name)

	local can_respawn = true
	local lowest = math.huge
	local last_hit = os.clock()

	while PreRender:Wait() and not Context.Cancelled and State.Humanoid.Health > 0 do
		if not chick.Model.Parent then
			return true
		end

		const health = chick.Humanoid.Health
		if health < lowest then
			lowest = health
			last_hit = os.clock()
		elseif os.clock() - last_hit > 90 then
			console.Warn("Bees are not hurting", NAME)
			next_try = os.clock() + 1800
			return false
		end

		const hiding = is_hiding(chick)
		if hiding and can_respawn and StateConfig.commando_shell then
			const back, gone = respawn(chick)
			can_respawn = gone

			if not back then
				return false
			end

			const found = wait_for_chick()
			if not found then
				return false
			end

			chick = found
			lowest = math.huge
			last_hit = os.clock()
			continue
		end

		const edge = StateConfig.commando_edge == true
		if is_on_ledge() ~= edge then
			if not enter() then
				return false
			end
			continue
		end

		const options = get_options(chick)
		if not hiding then
			UseMaterials(options, NAME)
		end

		if edge then
			step_toward(EDGE)
			continue
		elseif not hiding then
			dodge(chick)
			continue
		end

		Farm(options)
		State.Humanoid:Move(Vector3.zero, false)
	end

	return false
end

const function has_loot(): boolean
	const bucket = assert(Items.Field.None)
	for _, list in { bucket.ItemToken, bucket.TreatToken, bucket.Sticker } do
		for _, pos in list do
			if CheckRange(pos, CENTER, ROOM_RANGE) then
				return true
			end
		end
	end

	return false
end

const function loot()
	const max_time = os.clock() + 30
	local end_time = os.clock() + 4

	while not Context.Cancelled and State.Humanoid.Health > 0 and os.clock() < math.min(end_time, max_time) do
		if has_loot() then
			end_time = os.clock() + 2
		end

		Farm(get_options())
		Heartbeat:Wait()
	end
end

Manager.Add("commando", function()
	if
		os.clock() < next_try
		or not Remotes.IsMobReady(NAME)
		or not Remotes.IsGateOpen("Vines", Remotes.Cache())
	then
		return true
	end

	const console = assert(State.Console)
	console.Status(nil, "Going to", NAME)
	next_try = os.clock() + 300

	if not enter() then
		return false
	end

	const chick = wait_for_chick()
	if not chick then
		return false
	end

	const start = os.clock()
	const gone = fight(chick)
	const killed = gone and WaitWhile(function()
		return Remotes.IsMobReady(NAME)
	end, 5)

	if State.Humanoid.Health <= 0 then
		console.Warn("Died to", NAME)
		next_try = os.clock() + 900
	elseif killed then
		console.Log("Killed", NAME, "in", math.round(os.clock() - start), "seconds")
		loot()
	elseif Context.Cancelled then
		next_try = 0
	end

	return false
end, { "Passive" })

const function refresh()
	next_try = 0
	Manager.Cancel("commando", StateConfig.commando, State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("commando", refresh)
return nil
