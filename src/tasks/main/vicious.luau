const Types = require("@s/types")
const Manager = require("@s/core/manager")

const Config = require("@s/core/config")
const StateConfig = Config.State

const State = require("@s/state")
const Context = State.Context

const Items = require("@s/listeners/state").Items

const Services = require("@s/services")
const RunService = Services.RunService
const Player = Services.LocalPlayer

const Remotes = require("@s/remotes")
const IsMobReady = Remotes.IsMobReady

const Field = require("@s/movement/field")
const FindField = Field.Find
const SetField = Field.Set

const Movement = require("@s/movement")
const Pathfind = require("@s/movement/pathfinding").Pathfind
const Walk = require("@s/movement/walk")
const Farm = require("@s/tasks").Farm

local daily_day = os.date("!*t").yday
local killed_today = false

const function log_dev(message: string)
	if _G.dev then
		warn(`[Vicious] {message}`)
	end
end

const function check_reset_daily()
	const today = os.date("!*t").yday
	if today ~= daily_day then
		daily_day = today
		killed_today = false
	end
end

const function is_field_blocked(field: string): boolean
	return field == "Stump Field" and IsMobReady("StumpSnail")
		or field == "Coconut Field" and IsMobReady("CoconutCrab")
		or field == "Mountain Top Field" and Items.Mondo ~= nil
end

const function get_vicious(): Types.ViciousData?
	if Items.Vicious and Items.Vicious.Instance.Parent and Items.Vicious.Root.Parent then
		return Items.Vicious
	end

	const monsters = workspace:FindFirstChild("Monsters")
	if not monsters then
		return nil
	end

	for _, instance in monsters:GetChildren() do
		if not instance:IsA("Model") or not string.find(instance.Name, "Vicious", 1, true) then
			continue
		end

		const root = instance:FindFirstChild("HumanoidRootPart")
		if not root or not root:IsA("BasePart") then
			continue
		end

		const field = FindField(root.Position)
		if not field then
			continue
		end

		const data: Types.ViciousData = {
			Instance = instance,
			Gifted = string.find(instance.Name, "Gifted Vicious", 1, true) ~= nil,
			Lvl = tonumber(string.match(instance.Name, "%d+")) or 1,
			Field = field,
			Root = root,
		}
		Items.Vicious = data
		return data
	end

	return nil
end

const function can_fight(vicious: Types.ViciousData): boolean
	check_reset_daily()

	if not StateConfig.vicious then
		return false
	end

	if vicious.Lvl < StateConfig.vicious_min or vicious.Lvl > StateConfig.vicious_max then
		return false
	end

	if StateConfig.vicious_gifted and not vicious.Gifted then
		return false
	end

	if StateConfig.vicious_daily and killed_today and not (StateConfig.vicious_ignore and vicious.Gifted) then
		return false
	end

	if is_field_blocked(vicious.Field) then
		return false
	end

	return true
end

const function collect_loot(field: string)
	const console = assert(State.Console)
	console.Status(true, "Collecting", "Vicious Bee loot in", field)
	SetField(field, true)

	const old_prio = Context.Priority
	Context.Priority = 0

	const options: Types.Context = {
		NoFarm = true,
		LootOnly = true,
		LootTreats = true,
		SkipMask = true,
		SkipMats = true,
		SkipConvert = true,
		SkipSprinklers = true,
		SkipStatus = true,
	}

	const start = os.clock()
	local last_farmed: number?

	while not Context.Cancelled and StateConfig.autofarm and os.clock() - start < 10 and RunService.Heartbeat:Wait() do
		if State.Humanoid.Health == 0 then
			Context.Cancelled = nil
			Player.CharacterAdded:Wait()
			task.wait(1)
			continue
		end

		if FindField(State.Root.Position) ~= field then
			if not Movement.GummyLeave() or not Pathfind(assert(State.FieldPosition), field) then
				break
			end
		end

		if Farm(options) then
			last_farmed = os.clock()
		end

		if last_farmed and os.clock() - last_farmed > 2 then
			break
		end
	end

	Context.Priority = old_prio
end

Manager.Add("vicious", function()
	const vicious = get_vicious()
	if not vicious or not can_fight(vicious) then
		Manager.EnabledTasks.vicious = nil
		return true
	end

	const mob = vicious.Instance
	const root = vicious.Root
	const field = vicious.Field
	const console = assert(State.Console)

	console.Status(true, "Fighting", `{if vicious.Gifted then "Gifted " else ""}Vicious Bee (Lvl {vicious.Lvl}) in {field}`)
	log_dev(`start name={mob.Name} lvl={vicious.Lvl} field={field} gifted={vicious.Gifted}`)
	SetField(field, true)

	if FindField(State.Root.Position) ~= field then
		if not Movement.GummyLeave() or not Pathfind(assert(State.FieldPosition), field) then
			log_dev(`pathfind failed field={field}`)
			return false
		end
	end

	while mob.Parent and root.Parent and not Context.Cancelled and StateConfig.autofarm and RunService.Heartbeat:Wait() do
		if State.Humanoid.Health == 0 then
			Context.Cancelled = nil
			Player.CharacterAdded:Wait()
			task.wait(1)
			continue
		end

		if FindField(State.Root.Position) ~= field then
			if not Movement.GummyLeave() or not Pathfind(assert(State.FieldPosition), field) then
				log_dev(`re-pathfind failed field={field}`)
				return false
			end
		end

		-- If still hiding as a WaitingThorn, walk straight to it to trigger the fight.
		const particles = workspace:FindFirstChild("Particles")
		const wts = if particles then particles:FindFirstChild("WTs") else nil
		const thorn = if wts then wts:FindFirstChild("WaitingThorn") else nil
		if thorn and thorn:IsA("BasePart") and (State.Root.Position - thorn.Position).Magnitude > 6 then
			Walk.WalkTo(State.Humanoid, State.Root, thorn.Position, 4, false)
			continue
		end

		Farm()
	end

	if Context.Cancelled or not StateConfig.autofarm then
		log_dev("cancelled")
		return false
	end

	killed_today = true
	log_dev(`finished field={field}`)
	collect_loot(field)
	Manager.EnabledTasks.vicious = nil
	return true
end)

const function refresh()
	const vicious = get_vicious()
	const active = vicious ~= nil and can_fight(vicious)
	if _G.dev and StateConfig.vicious and vicious then
		log_dev(`refresh active={active} name={vicious.Instance.Name} field={vicious.Field} gifted={vicious.Gifted}`)
	end
	Manager.Cancel("vicious", active, State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("vicious", refresh)
Config.OnChange("vicious_daily", refresh)
Config.OnChange("vicious_gifted", refresh)
Config.OnChange("vicious_ignore", refresh)
Config.OnChange("vicious_min", refresh)
Config.OnChange("vicious_max", refresh)
Config.Subscribe("autofarm", refresh)

return nil
