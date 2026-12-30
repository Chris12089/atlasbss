const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const StateConfig = Config.State

const State = require("@s/state")
const Context = State.Context

const Services = require("@s/services")
const RunService = Services.RunService
const Player = Services.LocalPlayer
const WaitWhile = Services.WaitWhile

const Items = require("@s/listeners/state").Items
const Remotes = require("@s/remotes")
const Reach = require("@s/features/reach")
const Farm = require("@s/tasks").Farm
const Lift = require("@s/features/lift")
const Core = require("@s/features/bosses_core")
const AnswerAmulet = require("@s/features/amulets")

const CHECK_SECONDS = 15
const SHOW_SECONDS = 20
const FIGHT_SECONDS = 300
const KILL_SECONDS = 6
--our stats show a new amulet a moment later
const AMULET_SECONDS = 4
const LOOT_SECONDS = 60
--done when no loot was left for this long
const LOOT_QUIET = 4
const RETRY_SECONDS = 1800
const MIN_BEES = 25

type Boss = {
	Name: string,
	Setting: string,
	Spawner: string,
	Key: string,
	--- How far from the boss its loot can lie.
	LootRange: number,
	--- Where the walk there ends.
	Enter: Vector3,
	--- The rest of the way, for a place that cannot be walked to.
	Inside: (() -> boolean)?,
	--- Where to walk now, or nil to stand still.
	Target: (me: Vector3, boss: Vector3) -> Core.Point?,
}

const function interrupted(): boolean
	return Context.Cancelled == true or not State.Active or not StateConfig.autofarm
end

const function stopped(): boolean
	return State.Humanoid.Health <= 0 or interrupted()
end

--the only way in is the chimney of the Instant Converter above the tunnel
const CHIMNEY = Vector3.new(284, 92, -45.5)
const TUNNEL_X, TUNNEL_Z = 420, -46
const function drop_into_tunnel(): boolean
	const root = State.Root
	if not Lift(Vector3.new(root.Position.X, CHIMNEY.Y, root.Position.Z), stopped) or not Lift(CHIMNEY, stopped) then
		return false
	end
	WaitWhile(function()
		return root.Position.Y > 10 and not stopped()
	end, 6)
	--the bear drops from the ceiling at X = 345 a second after we pass and kills everyone within 25 studs
	return root.Position.Y <= 10 and Lift(Vector3.new(TUNNEL_X, root.Position.Y, TUNNEL_Z), stopped)
end

local way = 1
const CAVE: Core.Oval = { X = 182, Z = 192, RadiusX = 45, RadiusZ = 30 }

const BOSSES: { Boss } = {
	{
		Name = "King Beetle",
		Setting = "king_beetle",
		Spawner = "King Beetle Cave",
		Key = "KingBeetle",
		LootRange = 45,
		Enter = Vector3.new(182, 4, 180),
		Target = function(me, boss)
			const next_point, next_way = Core.Orbit(me, boss, CAVE, way, State.Humanoid.WalkSpeed, 20)
			way = next_way
			return next_point
		end,
	},
	{
		Name = "Tunnel Bear",
		Setting = "tunnel_bear",
		Spawner = "TunnelBear",
		Key = "TunnelBear",
		--its loot drops in a long line down the tunnel
		LootRange = 300,
		Enter = Vector3.new(284, 68, -72),
		Inside = drop_into_tunnel,
		--one hit kills, but it is slow: stay well away and let the bees do it
		Target = function(me, boss)
			const x = Core.Back(me.X, boss.X, 45, 300, 1000)
			return if x then { X = x, Z = TUNNEL_Z } else nil
		end,
	},
}

const blocked_until: { [string]: number? } = {}
local next_check = 0

const function next_boss(): Boss?
	if (State.Bees or 0) < MIN_BEES then
		return nil
	end
	for _, boss in BOSSES do
		if
			(StateConfig :: any)[boss.Setting]
			and os.clock() >= (blocked_until[boss.Name] or 0)
			and Remotes.IsMobReady(boss.Spawner)
		then
			return boss
		end
	end
	return nil
end

const function died(boss: Boss): boolean
	if State.Humanoid.Health > 0 then
		return false
	end
	assert(State.Console).Warn("Died to", boss.Name, "- next try in 30 minutes")
	blocked_until[boss.Name] = os.clock() + RETRY_SECONDS
	Player.CharacterAdded:Wait()
	task.wait(1)
	return true
end

const function fight(boss: Boss): Vector3?
	const start = os.clock()
	local last = State.Root.Position

	--the game sets its own move direction every frame, so ours has to come right before rendering
	while os.clock() - start < FIGHT_SECONDS and RunService.PreRender:Wait() do
		if stopped() then
			return nil
		end

		const model: Model? = (Items :: any)[boss.Key]
		if not model or not model.Parent then
			return last
		end

		const body = model:FindFirstChild("HumanoidRootPart")
		if not body or not body:IsA("BasePart") then
			continue
		end
		last = body.Position

		const me = State.Root.Position
		const target = boss.Target(me, last)
		const direction = if target then Vector3.new(target.X - me.X, 0, target.Z - me.Z) else Vector3.zero
		State.Humanoid:Move(if direction.Magnitude > 1 then direction.Unit else Vector3.zero, false)
	end
	return nil
end

const function loot_left(origin: Vector3, range: number): boolean
	const buckets = {}
	for _, field in Items.Field :: any do
		table.insert(buckets, field.ItemToken)
		table.insert(buckets, field.TreatToken)
	end
	return Core.LootLeft(buckets, function(id)
		const token = Items.TokensIdMap[id]
		return if token then token.End else nil
	end, os.clock(), origin, range)
end

const function loot(origin: Vector3, range: number)
	const start = os.clock()
	local last_seen = start
	while os.clock() - start < LOOT_SECONDS and os.clock() - last_seen < LOOT_QUIET and not stopped() do
		if loot_left(origin, range) then
			last_seen = os.clock()
		end
		Farm({
			NoFarm = true,
			LootOnly = true,
			LootTreats = true,
			Origin = origin,
			Range = range,
			NoField = true,
			SkipFlower = true,
			IgnorePrioBuff = true,
			IgnoreHeight = true,
			SkipMask = true,
			SkipMats = true,
			SkipConvert = true,
			SkipSprinklers = true,
			SkipStatus = true,
		})
		RunService.Heartbeat:Wait()
	end
end

Manager.Add("bosses", function()
	if os.clock() < next_check then
		return true
	end
	next_check = os.clock() + CHECK_SECONDS

	const boss = next_boss()
	if not boss then
		return true
	end

	const console = assert(State.Console)
	console.Status(nil, "Going to", boss.Name)
	if not Reach(boss.Enter, boss.Name) or boss.Inside and not boss.Inside() then
		if not died(boss) and not Context.Cancelled then
			console.Warn("No way to", boss.Name, "- next try in 30 minutes")
			blocked_until[boss.Name] = os.clock() + RETRY_SECONDS
		end
		return false
	end

	WaitWhile(function()
		return (Items :: any)[boss.Key] == nil and not stopped()
	end, SHOW_SECONDS)

	console.Status(true, "Fighting", boss.Name)
	const start = os.clock()
	const place = fight(boss)
	if died(boss) then
		return false
	end

	--the kill time reaches our stats a moment later
	const killed = place ~= nil and WaitWhile(function()
		return Remotes.IsMobReady(boss.Spawner) and not stopped()
	end, KILL_SECONDS) and not Remotes.IsMobReady(boss.Spawner)

	if place and killed then
		console.Log("Killed", boss.Name, "in", math.round(os.clock() - start), "seconds")
		loot(place, boss.LootRange)

		if boss.Key == "KingBeetle" and (StateConfig.amulet_kb or StateConfig.amulet_kb_old) then
			task.wait(AMULET_SECONDS)
			AnswerAmulet("King Beetle", "BaseProductionRate", StateConfig.amulet_kb_old)
		end
	elseif not interrupted() then
		console.Warn(boss.Name, "did not come or got away, next try in 30 minutes")
		blocked_until[boss.Name] = os.clock() + RETRY_SECONDS
	end
	return false
end, nil, { "Passive" })

const function refresh()
	next_check = 0
	table.clear(blocked_until)
	Manager.Cancel("bosses", StateConfig.king_beetle or StateConfig.tunnel_bear, State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("king_beetle", refresh)
Config.OnChange("tunnel_bear", refresh)

return nil
