-- Shared scheduler and field encounter lifecycle. Modified for atlasbss e984f68.
const Types = require("@s/types")
const Config = require("@s/core/config")
const Manager = require("@s/core/manager")
const State = require("@s/state")
const Items = require("@s/listeners/state").Items
const Remotes = require("@s/remotes")
const Field = require("@s/movement/field")
const WindyMovement = require("@s/features/windy_movement")
const Materials = require("@s/features/materials")
const Move = require("@s/movement").Move
const Farm = require("@s/tasks").Farm
const Loot = require("@s/features/loot")
const Heartbeat = require("@s/services").RunService.Heartbeat
const Listeners = require("@s/core/listeners")

-- Keep event counts separate from model removals (streaming, retreat, phase changes).
local day = os.time() // 86400
-- Missing models may be temporarily streamed out during respawn or field travel.
type Pending = {
	model: Model,
	field: string?,
	nextSearch: number,
	missingSince: number?,
	hereSince: number?,
	observer: Humanoid?,
	fled: boolean?,
}
const pending: { [string]: Pending? } = {}
Listeners.Add(
	"combat_departures",
	Remotes.Events.ReceiveAlert.OnClientEvent:Connect(function(message: string)
		if type(message) ~= "string" then
			return
		end
		const text = string.lower(message)
		for _, id in { "windy", "vicious" } do
			local fight = pending[id]
			if
				fight
				and (
					string.find(text, id .. " bee is fleeing", 1, true)
					or string.find(text, id .. " bee has fled", 1, true)
				)
			then
				fight.fled = true
			end
		end
	end)
)

-- Check current model names as well as cached listener classifications.
const function matchesBee(model: Model, id: string): boolean
	if model.Parent ~= workspace.Monsters then
		return false
	end
	const windy = string.find(model.Name, "Windy Bee", 1, true) ~= nil
	if id == "windy" then
		return windy
	end
	return not windy and string.find(model.Name, "Vicious", 1, true) ~= nil
end

const function dead(model: Model): boolean
	const hp = model:FindFirstChild("Humanoid")
	return hp ~= nil and hp:IsA("Humanoid") and hp.Health ~= nil and hp.Health <= 0
end
const counts: { [string]: number } = {}
const function kills(name: string): number
	const today = os.time() // 86400
	if day ~= today then
		day = today
		table.clear(counts)
	end
	return counts[name] or 0
end

Listeners.Add(
	"combat_kills",
	Remotes.Events.ServerMonsterEvent.OnClientEvent:Connect(function(data: Types.MonsterEventData)
		if data.Action ~= "Kill" or type(data.MonsterType) ~= "string" then
			return
		end
		local name = data.MonsterType
		if string.find(name, "Vicious", 1, true) then
			name = "Vicious Bee"
			pending.vicious = nil
		elseif string.find(name, "Windy", 1, true) then
			name = "Windy Bee"
			pending.windy = nil
		elseif string.find(name, "Mondo Chick", 1, true) then
			name = "Mondo Chick"
			pending.mondo = nil
		end
		const total = kills(name)
		counts[name] = total + (data.Amount or 1)
	end)
)

const function active(): boolean
	return State.Active and Config.State.autofarm and State.Humanoid.Health > 0 and not State.Context.Cancelled
end

const function body(model: Model?): BasePart?
	if not model or not model.Parent then
		return nil
	end
	const part = model:FindFirstChild("HumanoidRootPart")
	return if part and part:IsA("BasePart") then part else model.PrimaryPart
end

const function stamp(spawner: string): number
	return math.max(Items.KillTime[spawner] or 0, Remotes.Cache().MonsterTimes[spawner] or 0)
end

-- nil yields to the next task. A number ends this pass and delays the next attempt.
const function register(
	id: Types.TaskName,
	setting: string,
	run: (boolean) -> number?,
	wake: (() -> boolean)?,
	spawner: string?
)
	local retry = 0
	-- Preserve the pre-death kill timestamp even if the boss model is unloaded.
	local resumeStamp: number? = nil
	local resumeUntil = 0
	const tracked = id == "windy" or id == "vicious" or id == "mondo"
	if wake then
		local check = 0
		Listeners.Add(
			"priority_" .. id,
			Heartbeat:Connect(function()
				local now = os.clock()
				local current = State.Task1
				if
					not current
					or not Manager.EnabledTasks[id]
					or now < check
					or (now < retry and id ~= "vicious" and id ~= "mondo")
					or not active()
				then
					return
				end
				check = now + (if id == "vicious" then 0.1 elseif id == "windy" or id == "mondo" then 0.25 else 2)
				if
					current.Priority > (Manager.Priorities[id] or math.huge)
					and (resumeStamp ~= nil or pending[id] or wake())
				then
					Manager.CancelTask1(id)
				end
			end)
		)
	end
	Manager.Add(id, function()
		if (id ~= "vicious" and os.clock() < retry and not (tracked and wake and wake())) or not active() then
			return pending[id] == nil and resumeStamp == nil
		end
		retry = os.clock() + (if id == "windy" or id == "vicious" or id == "mondo" then 0.1 else 3)
		const owner = State.Humanoid
		const root = State.Root
		const before = if spawner then stamp(spawner) else 0
		if spawner and resumeStamp ~= nil then
			const cooldown = Remotes.GetMobCooldown(spawner)
			if before > resumeStamp or (cooldown and cooldown > 0) then
				resumeStamp = nil
				retry = os.clock() + 5
				return true
			end
			if resumeUntil == 0 then
				resumeUntil = os.clock() + 60
			end
		end
		const started = os.clock()
		const delay = run(resumeStamp ~= nil)
		if spawner and delay ~= nil then
			if stamp(spawner) > before then
				resumeStamp = nil
				retry = os.clock() + 5
				return false
			end
			if Manager.EnabledTasks[id] and (owner.Health <= 0 or State.Humanoid ~= owner or State.Root ~= root) then
				resumeStamp = before
				resumeUntil = 0
				retry = 0
				return false
			end
			if resumeStamp ~= nil then
				if delay == 120 and (os.clock() >= resumeUntil or os.clock() - started >= 20) then
					resumeStamp = nil
					retry = os.clock() + 120
					return false
				end
				if os.clock() < resumeUntil then
					retry = os.clock() + (if delay > 0 then 1 else 0)
					return false
				end
				resumeStamp = nil
			end
		end
		if not delay then
			if resumeStamp ~= nil and os.clock() >= resumeUntil then
				resumeStamp = nil
			end
			return pending[id] == nil and resumeStamp == nil
		end
		retry = os.clock() + (if tracked then (if pending[id] then 0 else math.min(delay, 0.2)) else delay)
		return false
	end, if id == "vicious" then nil else { "Passive" })

	const function refresh()
		retry = 0
		if Config.Values[setting] ~= true then
			pending[id] = nil
			resumeStamp = nil
		end
		Manager.Cancel(id, Config.Values[setting] == true, State.Task1, "Cancelled", true)
		if tracked and Manager.EnabledTasks[id] then
			Manager.CancelTask1(id)
		end
	end
	Config.OnChange(setting, refresh)
	refresh()
end

export type Encounter = {
	Name: string,
	Spawner: string?,
	Field: string?,
	Select: () -> Model?,
	Range: number?,
	Limit: number?,
	OnArrival: (() -> ())?,
	Expired: (() -> boolean)?,
	Loot: (() -> boolean)?,
	Prepare: (() -> boolean)?,
	Wake: (() -> boolean)?,
}

const function fieldTask(id: Types.TaskName, setting: string, spec: Encounter)
	register(id, setting, function(resuming: boolean): number?
		const owner, rootBefore = State.Humanoid, State.Root
		const function running(): boolean
			return active() and State.Humanoid == owner and State.Root == rootBefore
		end
		const spawner = spec.Spawner
		const tracked = id == "windy" or id == "vicious" or id == "mondo"
		local model = spec.Select()
		if spec.Expired and spec.Expired() then
			pending[id] = nil
			if spec.Prepare and spec.Prepare() then
				return 0
			end
			return nil
		end
		const previous = pending[id]
		if
			previous
			and (
				dead(previous.model)
				or (
					(id == "vicious" or id == "windy")
					and previous.model.Parent == workspace.Monsters
					and not matchesBee(previous.model, id)
				)
			)
		then
			pending[id] = nil
		end
		if tracked and model and dead(model) then
			return nil
		end
		if not model and previous and pending[id] then
			-- Only time an absence while alive. Replacing the character restarts the search.
			const now = os.clock()
			if previous.observer ~= State.Humanoid then
				previous.observer = State.Humanoid
				previous.missingSince = nil
				previous.hereSince = nil
				previous.nextSearch = 0
			end
			if previous.model.Parent == workspace.Monsters and body(previous.model) then
				previous.missingSince = nil
				previous.hereSince = nil
			else
				previous.missingSince = previous.missingSince or now
				if previous.field and Field.Find(State.Root.Position) == previous.field then
					previous.hereSince = previous.hereSince or now
				else
					previous.hereSince = nil
				end
				-- Never treat departure as a kill or issue loot for it. Bound retries even
				-- when the old field is unreachable. A fresh activation marker still runs below.
				if
					previous.fled
					or (previous.hereSince and now - previous.hereSince >= 20)
					or now - previous.missingSince >= 60
				then
					pending[id] = nil
					assert(State.Console).Status(nil, spec.Name, "gone, resuming queue")
					return nil
				end
			end
			-- Return to the last known field so streamed-out monsters can replicate again.
			if os.clock() >= previous.nextSearch then
				previous.nextSearch = os.clock() + 1
				const field = previous.field
				assert(State.Console).Status(nil, "Rechecking", spec.Name, "after losing sight")
				if field and Field.FieldNames[field] and Field.Find(State.Root.Position) ~= field then
					Field.Set(field)
					Move(assert(State.FieldPosition), field)
					return 0
				end
			end
		end
		if spawner then
			if not resuming and not model and not (if spec.Wake then spec.Wake() else Remotes.IsMobReady(spawner)) then
				return nil
			end
		elseif not model then
			if not spec.Prepare or not spec.Prepare() then
				return nil
			end
			if not running() then
				return 0
			end
			model = spec.Select()
			if not model then
				return 0.5
			end
		end

		if tracked and model then
			if dead(model) then
				return nil
			end
			pending[id] = {
				model = model,
				field = if previous then previous.field else nil,
				nextSearch = 0,
				fled = if previous and previous.model == model then previous.fled else nil,
			}
		end
		const initial = if spawner then stamp(spawner) else kills(spec.Name)
		const function killed(): boolean
			if tracked and model and dead(model) then
				if pending[id] and pending[id].model == model then
					pending[id] = nil
				end
				return true
			end
			return (if spawner then stamp(spawner) else kills(spec.Name)) > initial
		end

		const start = os.clock()
		local lastSeen = start
		local lastProgress = start
		local current: string? = nil
		local origin: Vector3? = nil
		local arrived = false
		local missing: number? = nil
		local attempted = false
		local nextOil = 0

		while running() and os.clock() - start < (spec.Limit or 180) and not killed() do
			const target = spec.Select()
			if model and model ~= target then
				break
			end
			model = target
			const root = body(model)
			const pos = if root then root.Position else nil
			const field = spec.Field or (if pos then Field.Find(pos) else nil)

			if not field or not Field.FieldNames[field] then
				-- Windy can briefly cross open space between fields.
				if not attempted then
					return nil
				end
				if os.clock() - lastSeen > 5 then
					break
				end
				Heartbeat:Wait()
				continue
			end
			if current ~= field then
				current = field
				if pending[id] then
					pending[id].field = field
				end
				lastProgress = os.clock()
				arrived = false
				assert(State.Console).Status(nil, "Fighting", spec.Name, "in", field)
			end
			Field.Set(field)
			const inField = Field.Find(State.Root.Position) == field
			if inField then
				if not arrived and spec.OnArrival then
					spec.OnArrival()
				end
				arrived = true
				lastProgress = os.clock()
			elseif os.clock() - lastProgress > 45 then
				break
			end
			if pos then
				lastSeen = os.clock()
				origin = pos
				missing = nil
			elseif arrived then
				missing = missing or os.clock()
				if os.clock() - missing > (if resuming then 20 else 12) then
					break
				end
			end

			const options: Types.Context = {
				SkipConvert = true,
				SkipMats = true,
				SkipSprinklers = true,
				SkipAvoidMobs = true,
				SkipStatus = true,
			}
			if spec.Range and pos and inField then
				options.Origin = Vector3.new(pos.X, assert(State.FieldPosition).Y, pos.Z)
				options.Range = spec.Range
			end
			if id == "crab" and root then
				options.Avoid = { [root] = 27 }
				if inField and Config.State.crab_oil and os.clock() >= nextOil then
					nextOil = os.clock() + 5
					Materials.Run(options, { Skip = true, Oil = true })
					if not running() then
						return 0
					end
				end
			end
			attempted = true
			if (id == "vicious" or id == "mondo") and not inField then
				Move(assert(State.FieldPosition), field)
			elseif (id == "windy" or id == "vicious") and pos and inField then
				WindyMovement.Step(field, pos, pos, id == "vicious")
			else
				Farm(options)
			end
			Heartbeat:Wait()
		end

		if spec.Expired and spec.Expired() and not killed() then
			pending[id] = nil
			assert(State.Console).Status(nil, spec.Name, "fight time reached, resuming queue")
			return 0
		end
		if not running() then
			return 0
		end
		-- Allow the kill event or stat cache to arrive after ChildRemoved.
		const deadline = os.clock() + (if id == "windy" then 0.4 else 2)
		while running() and model and not model.Parent and not killed() and os.clock() < deadline do
			Heartbeat:Wait()
		end
		if not running() then
			return 0
		end
		if id == "windy" and current and origin and Field.Find(State.Root.Position) == current and killed() then
			WindyMovement.Collect(current, origin, active)
			return 0
		end
		if killed() then
			if current and Field.Find(State.Root.Position) == current and (not spec.Loot or spec.Loot()) then
				Loot(current, 2, 12, { origin or State.Root.Position })
			end
			return if spawner then 5 else 0.25
		end
		if spawner then
			return if spec.Select() then 0 else 120
		end
		if tracked then
			return 0
		end
		return if model and model.Parent and spec.Select() == model then 15 else 0
	end, spec.Wake, spec.Spawner)
end

return {
	Register = register,
	FieldTask = fieldTask,
	Active = active,
	Body = body,
	Dead = dead,
	MatchesBee = matchesBee,
	Stamp = stamp,
	Kills = kills,
}
