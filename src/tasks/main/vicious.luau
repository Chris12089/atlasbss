const Combat = require("@s/features/combat")
const Items = require("@s/listeners/state").Items
const Manager = require("@s/core/manager")
const Config = require("@s/core/config").State
const Field = require("@s/movement/field")
const State = require("@s/state")
const Move = require("@s/movement").Move
const Route = require("@s/movement/bee_route")
const Walk = require("@s/movement/walk")
const Heartbeat = require("@s/services").RunService.Heartbeat
local nextScan = 0
local transitionUntil = 0

const function eligible(gifted: boolean, level: number?): boolean
	if level and (level < Config.vicious_min or level > Config.vicious_max) then
		return false
	end
	if Config.vicious_gifted and not gifted then
		return false
	end
	return not Config.vicious_daily or Combat.Kills("Vicious Bee") == 0 or (Config.vicious_ignore and gifted)
end

const function selectBee(): Model?
	const cached = Items.Vicious
	if cached then
		const mob = cached.Instance
		if not Combat.MatchesBee(mob, "vicious") or Combat.Body(mob) ~= cached.Root then
			Items.Vicious = nil
			Manager.EnabledTasks.avoid_vicious = nil
			if Combat.MatchesBee(mob, "windy") then
				Items.WindyMob[mob] = true
			end
			nextScan = 0
		end
	end
	-- Retry models whose root or position had not replicated when ChildAdded fired.
	if not Items.Vicious and os.clock() >= nextScan then
		nextScan = os.clock() + 0.25
		for _, mob in workspace.Monsters:GetChildren() do
			if not mob:IsA("Model") or not Combat.MatchesBee(mob, "vicious") or Combat.Dead(mob) then
				continue
			end
			const root = Combat.Body(mob)
			const field = if root then Field.Find(root.Position) else nil
			if root and field then
				Items.Vicious = {
					Instance = mob,
					Root = root,
					Field = field,
					Lvl = tonumber(string.match(mob.Name, "%d+")) or 1,
					Gifted = string.find(mob.Name, "Gifted", 1, true) ~= nil,
				}
				Manager.EnabledTasks.avoid_vicious = true
				break
			end
		end
	end
	const v = Items.Vicious
	if v and v.Instance.Parent and eligible(v.Gifted, v.Lvl) and not Combat.Dead(v.Instance) then
		return v.Instance
	end
	return nil
end

const function spike(): BasePart?
	if Items.Vicious then
		return nil
	end
	const particles = workspace:FindFirstChild("Particles")
	if not particles then
		return nil
	end
	const function find(container: Instance): BasePart?
		for _, part in container:GetChildren() do
			if not part:IsA("BasePart") then
				continue
			end
			const name = (string.gsub(part.Name, " %(Lvl %d+%)$", ""))
			if
				name ~= "WaitingThorn"
				and name ~= "Vicious"
				and name ~= "Vicious Bee"
				and name ~= "Gifted Vicious"
				and name ~= "Gifted Vicious Bee"
			then
				continue
			end
			const field = Field.Find(part.Position)
			if
				field
				and Field.FieldNames[field]
				and eligible(string.find(name, "Gifted", 1, true) ~= nil, tonumber(string.match(part.Name, "%d+")))
			then
				return part
			end
		end
		return nil
	end
	const thorns = particles:FindFirstChild("WTs")
	return (if thorns then find(thorns) else nil) or find(particles)
end

const function activate(): boolean
	const part = spike()
	if not part then
		return os.clock() < transitionUntil
	end
	const field = Field.Find(part.Position)
	if not field then
		return false
	end
	Field.Set(field)
	assert(State.Console).Status(nil, "Approaching Vicious Bee spike in", field)
	if Field.Find(State.Root.Position) ~= field then
		Move(assert(State.FieldPosition), field)
		if not Combat.Active() or Field.Find(State.Root.Position) ~= field then
			return true
		end
	end
	const deadline = os.clock() + 12
	while Combat.Active() and os.clock() < deadline and Field.Find(State.Root.Position) == field do
		if not part.Parent then
			transitionUntil = os.clock() + 3
			return true
		end
		if selectBee() then
			return true
		end
		if
			part.Parent
			and (
				Walk.HorizontalDistanceSquared(State.Root.Position, part.Position) > 16
				or not Route.Clear(State.Root.Position, part.Position)
			)
		then
			Route.Approach(part.Position, 0.12)
		end
		Heartbeat:Wait()
	end

	return true
end

Combat.FieldTask("vicious", "vicious", {
	Name = "Vicious Bee",
	Select = selectBee,
	Prepare = activate,
	Wake = function()
		return selectBee() ~= nil or spike() ~= nil
	end,
})
return nil
