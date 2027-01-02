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

const ROOM_MIN = Vector3.new(480, 0, 122)
const ROOM_MAX = Vector3.new(559, 0, 200)
const ROOM_RANGE = 62
const AVOID_RANGE = 14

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

const function run_away(from: Vector3)
	const pos = State.Root.Position
	local best, best_distance = Vector3.zero, 0

	for i = 0, 7 do
		const angle = i * math.pi / 4
		const dir = Vector3.new(math.cos(angle), 0, math.sin(angle))
		const point = (pos + dir * 12):Max(ROOM_MIN):Min(ROOM_MAX)

		const offset = Vector3.new(point.X - pos.X, 0, point.Z - pos.Z)
		const distance = Vector3.new(point.X - from.X, 0, point.Z - from.Z).Magnitude

		if offset.Magnitude > 1 and distance > best_distance then
			best, best_distance = offset.Unit, distance
		end
	end

	State.Humanoid:Move(best, false)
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
	if not Move(LEDGE, NAME) then
		return false, false
	end

	WaitWhile(function()
		return chick.Model.Parent ~= nil and not Context.Cancelled
	end, 8)

	const gone = chick.Model.Parent == nil
	return not Context.Cancelled and Move(CENTER, NAME), gone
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

		const options = get_options(chick)
		const offset = chick.Root.Position - State.Root.Position

		if Vector3.new(offset.X, 0, offset.Z).Magnitude < AVOID_RANGE then
			run_away(chick.Root.Position)
			continue
		end

		if not hiding then
			UseMaterials(options, NAME)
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

	if not Move(CENTER, NAME) then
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
