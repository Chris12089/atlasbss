const State = require("@s/state")
const Context = State.Context

const StateConfig = require("@s/core/config").State
const Listeners = require("@s/core/listeners")

const Manager = require("@s/core/manager")
const EnabledTasks = Manager.EnabledTasks

const Items = require("@s/listeners/state").Items

const Field = require("@s/movement/field")
const FieldSearch = Field.FieldSearch
const FindField = Field.Find

const Services = require("@s/services")
const RunService = Services.RunService
const Alerts = Services.LocalPlayer.PlayerGui.ScreenGui.Alerts

const SAMPLE_INTERVAL = 0.15
const MIN_MOVE_SQ = 4
const MIN_COS_SQ = 0.85

local windy_npc: Instance?
local last_pos: Vector3?
local elapsed = 0

const function get_instance_pos(instance: Instance): Vector3?
	if instance:IsA("BasePart") then
		return instance.Position
	end

	if not instance:IsA("Model") then
		return nil
	end

	const part = instance.PrimaryPart
		or instance:FindFirstChild("HumanoidRootPart")
		or instance:FindFirstChild("Torso")
		or instance:FindFirstChildWhichIsA("BasePart")

	return if part and part:IsA("BasePart") then part.Position else nil
end

const function is_windy_npc(instance: Instance): boolean
	return string.find(instance.Name, "Windy", 1, true) ~= nil
end

const function predict_field_from_flight(from_pos: Vector3, curr_pos: Vector3, exclude_field: string?): string?
	const vx = curr_pos.X - from_pos.X
	const vz = curr_pos.Z - from_pos.Z
	const v_sq = vx * vx + vz * vz

	if v_sq < MIN_MOVE_SQ then
		return nil
	end

	local best_field: string?
	local best_proj = 0
	local best_f_sq = 0

	for _, f in FieldSearch do
		if f.name == exclude_field then
			continue
		end

		const center = f.pos
		const fx = center.X - curr_pos.X
		const fz = center.Z - curr_pos.Z
		const proj = fx * vx + fz * vz

		if proj <= 0 then
			continue
		end

		const f_sq = fx * fx + fz * fz
		if f_sq == 0 or proj * proj < MIN_COS_SQ * f_sq * v_sq then
			continue
		end

		const better = not best_field
			or proj * proj * best_f_sq > best_proj * best_proj * f_sq
			or proj * proj * best_f_sq == best_proj * best_proj * f_sq and f_sq < best_f_sq

		if better then
			best_field = f.name
			best_proj = proj
			best_f_sq = f_sq
		end
	end

	return best_field
end

const function stop_flight_tracker()
	windy_npc = nil
	last_pos = nil
	elapsed = 0

	Listeners.Disconnect("windy_flight")
end

const function set_next_field(field: string)
	if Items.WindyNextField == field then
		return
	end

	Items.WindyNextField = field
	EnabledTasks.windy = true

	const t1 = State.Task1
	if not t1 then
		return
	end

	if t1.Name ~= "windy" then
		Manager.CancelTask1("windy")
	elseif not Items.WindyLooting and Items.WindyTargetField and Items.WindyTargetField ~= field then
		Context.Cancelled = true
	end
end

const function update_flight(dt: number)
	elapsed += dt
	if elapsed < SAMPLE_INTERVAL then
		return
	end

	elapsed = 0

	const npc = windy_npc
	if not npc or not npc.Parent then
		stop_flight_tracker()
		return
	end

	const pos = get_instance_pos(npc)
	if not pos then
		return
	end

	const prev_pos = last_pos
	last_pos = pos

	const in_field = FindField(pos)
	const predicted = if in_field and in_field ~= Items.WindyLastField
		then in_field
		elseif prev_pos then predict_field_from_flight(prev_pos, pos, Items.WindyLastField)
		else nil

	if predicted then
		set_next_field(predicted)
	end
end

const function on_npc_added(instance: Instance)
	if not is_windy_npc(instance) then
		return
	end

	windy_npc = instance
	last_pos = get_instance_pos(instance)
	elapsed = 0

	EnabledTasks.windy = true
	Manager.CancelTask1("windy")

	if not Listeners.Get("windy_flight") then
		Listeners.Add("windy_flight", RunService.Heartbeat:Connect(update_flight))
	end
end

const function on_npc_removed(instance: Instance)
	if instance == windy_npc then
		stop_flight_tracker()
	end
end

const function on_monster_added(instance: Instance)
	if not string.find(instance.Name, "Windy Bee", 1, true) then
		return
	end

	const root = instance:WaitForChild("HumanoidRootPart", 2)
	if not instance.Parent or not State.Active then
		return
	end

	const pos = if root and root:IsA("BasePart") then root.Position else get_instance_pos(instance)
	const field = if pos then FindField(pos) else nil

	if not field then
		return
	end

	Items.WindyFled = nil
	set_next_field(field)
end

const function on_alert_added(instance: Instance)
	if not instance:IsA("TextLabel") then
		return
	end

	task.defer(function()
		if not instance.Parent or not Listeners.Get("windy_alert") then
			return
		end

		const text = instance.Text
		if not string.find(text, "Windy Bee", 1, true) then
			return
		end

		if string.find(text, "degraded", 1, true) or string.find(text, "Degraded", 1, true) then
			Items.WindyDegraded = true
		end

		if
			string.find(text, "fled", 1, true)
			or string.find(text, "gone", 1, true)
			or string.find(text, "vanished", 1, true)
		then
			Items.WindyFled = true
			Items.WindyNextField = nil
		end
	end)
end

return function()
	const enabled = StateConfig.windy

	if enabled and not Listeners.Get("windy_npc1") then
		const npc_bees = workspace:FindFirstChild("NPCBees")
		if npc_bees then
			Listeners.Add("windy_npc1", npc_bees.ChildAdded:Connect(on_npc_added))
			Listeners.Add("windy_npc2", npc_bees.ChildRemoved:Connect(on_npc_removed))

			for _, instance in npc_bees:GetChildren() do
				task.spawn(on_npc_added, instance)
			end
		end

		const monsters = workspace.Monsters
		Listeners.Add("windy_mob", monsters.ChildAdded:Connect(on_monster_added))

		for _, instance in monsters:GetChildren() do
			task.spawn(on_monster_added, instance)
		end

		Listeners.Add("windy_alert", Alerts.ChildAdded:Connect(on_alert_added))

		if next(Items.WindyMob) then
			EnabledTasks.windy = true
		end
	elseif not enabled then
		Listeners.Disconnect("windy_npc1")
		Listeners.Disconnect("windy_npc2")
		Listeners.Disconnect("windy_mob")
		Listeners.Disconnect("windy_alert")

		stop_flight_tracker()

		Items.WindyTargetField = nil
		Items.WindyNextField = nil
		Items.WindyLastField = nil

		Items.WindyDegraded = nil
		Items.WindyFled = nil
		Items.WindyLooting = nil

		EnabledTasks.windy = nil
	end

	const t1 = State.Task1
	Manager.Cancel("windy", EnabledTasks.windy, t1, "Cancelled")

	if not enabled and t1 and t1.Name == "windy" then
		Context.Cancelled = true
	end
end
