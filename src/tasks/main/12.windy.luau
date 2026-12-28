const Types = require("@s/types")
const Manager = require("@s/core/manager")

const Config = require("@s/core/config")
const StateConfig = Config.State

const State = require("@s/state")
const Context = State.Context

const Items = require("@s/listeners/state").Items
const WindyToggle = require("@s/listeners/events/windy")

const Services = require("@s/services")
const RunService = Services.RunService
const Player = Services.LocalPlayer

const IsMobReady = require("@s/remotes").IsMobReady

const Field = require("@s/movement/field")
const FindField = Field.Find
const SetField = Field.Set

const Farm = require("@s/tasks").Farm

const LOOT_MAX_TIME = 10
const LOOT_IDLE_TIME = 1.5
const LOOT_EMPTY_TIME = 2.5

const ARRIVAL_WAIT_TIME = 12
const DAY_OFFSET = 18000

local daily_kills = 0
local kill_day = 0

const function get_day(): number
	return math.floor((workspace:GetServerTimeNow() - DAY_OFFSET) / 86400)
end

const function can_kill_more(): boolean
	const day = get_day()
	if day ~= kill_day then
		kill_day = day
		daily_kills = 0
	end

	return daily_kills < StateConfig.windy_max_kills
end

const function get_mob_pos(instance: Instance): Vector3?
	if instance:IsA("BasePart") then
		return instance.Position
	end

	if not instance:IsA("Model") then
		return nil
	end

	const part = instance.PrimaryPart
		or instance:FindFirstChild("HumanoidRootPart")
		or instance:FindFirstChildWhichIsA("BasePart")

	return if part and part:IsA("BasePart") then part.Position else nil
end

const function get_active_windy(): (Instance?, string?, number?)
	for instance in Items.WindyMob do
		if not instance.Parent then
			continue
		end

		const lvl = tonumber(string.match(instance.Name, "%d+")) or 1
		const pos = get_mob_pos(instance)
		const field = if pos then FindField(pos) else nil

		if field then
			return instance, field, lvl
		end
	end

	return nil, nil, nil
end

const function is_field_blocked(field: string): boolean
	return field == "Stump Field" and IsMobReady("StumpSnail")
		or field == "Coconut Field" and IsMobReady("CoconutCrab")
		or field == "Mountain Top Field" and Items.Mondo ~= nil
end

const function find_cloud_field(exclude_field: string?): string?
	const clouds = workspace:FindFirstChild("Clouds")
	if not clouds then
		return nil
	end

	for _, cloud in clouds:GetChildren() do
		const plane = cloud:FindFirstChild("Plane")
		if not plane or not plane:IsA("BasePart") then
			continue
		end

		const field = FindField(plane.Position)
		if field and field ~= exclude_field and not is_field_blocked(field) then
			return field
		end
	end

	return nil
end

const function collect_loot(field: string): boolean
	Items.WindyLooting = true
	SetField(field, true)

	const options: Types.Context = {
		Loot = true,
	}

	const start = os.clock()
	local last_farmed

	while not Context.Cancelled and os.clock() - start < LOOT_MAX_TIME and RunService.Heartbeat:Wait() do
		if State.Humanoid.Health == 0 then
			Context.Cancelled = nil
			Player.CharacterAdded:Wait()
			task.wait(1)
			continue
		end

		if Farm(options) then
			last_farmed = os.clock()
		end

		if last_farmed and os.clock() - last_farmed > LOOT_IDLE_TIME then
			break
		end

		if not last_farmed and os.clock() - start > LOOT_EMPTY_TIME then
			break
		end
	end

	Items.WindyLooting = nil
	return not Context.Cancelled
end

const function fight_windy(instance: Instance, field: string, lvl: number): boolean
	Items.WindyTargetField = field
	Items.WindyLastField = field
	Items.WindyNextField = nil

	SetField(field, true)

	const console = assert(State.Console)
	console.Status(true, `Fighting Lvl {lvl} Windy Bee in {field}`)

	while instance.Parent and RunService.Heartbeat:Wait() and not Context.Cancelled do
		Farm()
	end

	if Context.Cancelled then
		Items.WindyTargetField = nil
		return false
	end

	daily_kills += 1
	kill_day = get_day()

	const ok = collect_loot(field)
	Items.WindyTargetField = nil

	return ok
end

const function premove_to_field(field: string): boolean
	Items.WindyTargetField = field
	SetField(field, true)

	const console = assert(State.Console)
	console.Status(true, `Moving early to Windy Bee in {field}`)

	const end_time = os.clock() + ARRIVAL_WAIT_TIME

	while not Context.Cancelled and os.clock() < end_time and RunService.Heartbeat:Wait() do
		const mob, mob_field = get_active_windy()

		if mob and mob_field then
			if mob_field ~= field then
				Items.WindyNextField = mob_field
			end

			Items.WindyTargetField = nil
			return true
		end

		if Items.WindyFled then
			Items.WindyNextField = nil
			Items.WindyTargetField = nil
			return true
		end

		Farm()
	end

	Items.WindyNextField = nil
	Items.WindyTargetField = nil

	return not Context.Cancelled
end

Manager.Add("windy", function()
	if not StateConfig.windy or not can_kill_more() or StateConfig.windy_degrade and Items.WindyDegraded then
		Manager.EnabledTasks.windy = nil
		Items.WindyTargetField = nil
		return true
	end

	const mob, field, lvl = get_active_windy()
	if mob and field and lvl then
		if lvl < StateConfig.windy_min or lvl > StateConfig.windy_max or is_field_blocked(field) then
			return true
		end

		return fight_windy(mob, field, lvl)
	end

	const next_field = Items.WindyNextField
		or (if Items.WindyLastField then find_cloud_field(Items.WindyLastField) else nil)
	if next_field and not is_field_blocked(next_field) then
		return premove_to_field(next_field)
	end

	Manager.EnabledTasks.windy = nil
	Items.WindyLastField = nil
	Items.WindyDegraded = nil
	Items.WindyFled = nil

	return true
end)

Config.OnChange("windy", WindyToggle)
WindyToggle()
return nil
