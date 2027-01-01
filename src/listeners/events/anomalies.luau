const Types = require("@s/types")
const Listeners = require("@s/core/listeners")
const Manager = require("@s/core/manager")
const Config = require("@s/core/config")

const Items = require("@s/listeners/state").Items
const Events = require("@s/remotes").Events

const TASKS: { read [string]: Types.TaskName? } = {
	SunflowerBeamsAnomaly = "sunflower_beams",
	BrambleAnomaly = "brambles",
	BambooMinigame = "bamboo_shoots",
}

const function added(instance: Instance)
	const task_name = TASKS[instance.Name]
	if not task_name then
		return
	end

	Items.Anomaly[instance.Name :: Types.AnomalyName] = instance

	if Config.Values[task_name] then
		Manager.EnabledTasks[task_name] = true

		if not Items.SproutLooting and not Items.PuffshroomLooting then
			Manager.CancelTask1(task_name)
		end
	end
end

const function removed(instance: Instance)
	const name = instance.Name :: Types.AnomalyName
	const task_name = TASKS[name]

	if not task_name or Items.Anomaly[name] ~= instance then
		return
	end

	Items.Anomaly[name] = nil
	Manager.EnabledTasks[task_name] = nil
	Listeners.Disconnect(`{task_name}_zones`)

	if name == "BrambleAnomaly" then
		table.clear(Items.BrambleWave)
		table.clear(Items.BramblePulse)
	elseif name == "BambooMinigame" then
		Items.Bamboo = nil
	end
end

const function number_or(value: unknown, default: number): number
	return if type(value) == "number" then value else default
end

const function on_bramble(data: any)
	if type(data) ~= "table" then
		return
	end

	const start = data.Start

	if data.Action == "Wave" then
		if
			type(data.ID) == "number"
			and typeof(data.From) == "Vector3"
			and typeof(data.Dir) == "Vector3"
			and type(data.Dist) == "number"
			and type(data.Speed) == "number"
			and type(start) == "number"
		then
			Items.BrambleWave[data.ID] = {
				From = data.From,
				Dir = data.Dir,
				Dist = data.Dist,
				Speed = data.Speed,
				Start = start,
				Bramble = if type(data.Bramble) == "number" then data.Bramble else nil,
			}
		end
	elseif data.Action == "ThornPulse" and type(data.Bramble) == "number" and type(start) == "number" then
		Items.BramblePulse[data.Bramble] = start
			+ number_or(data.Warn, 0.5)
			+ number_or(data.Out, 0.1)
			+ number_or(data.Hold, 0.2)
			+ number_or(data.Back, 0.1)
	end
end

const function on_bamboo(data: any)
	if type(data) ~= "table" then
		return
	end

	if data.Action == "Start" then
		const spring = data.Spring
		local token_pos: Vector3?

		if typeof(data.TokenPos) == "Vector3" then
			token_pos = data.TokenPos
		elseif typeof(data.Centre) == "Vector3" then
			token_pos = data.Centre + Vector3.new(0, 31, 0)
		end

		Items.Bamboo = {
			TokenPos = token_pos,
			TokenUp = data.TokenUp ~= false,
			Status = if type(data.Status) == "string" then data.Status else "Locked",
			SpringHeight = if type(spring) == "table" then number_or(spring.Height, 40) else nil,
		}
	elseif data.Action == "State" then
		const state: Types.BambooState = Items.Bamboo or { TokenUp = true, Status = "Locked", SpringHeight = 40 }
		Items.Bamboo = state

		if type(data.Status) == "string" then
			state.Status = data.Status
		end

		if data.TokenUp == true then
			state.TokenUp = true
		end
	elseif data.Action == "End" then
		Items.Bamboo = nil
	end
end

const function listen(name: string, event_name: string, fn: (data: any) -> ())
	const event = Events:FindFirstChild(event_name)
	if event and event:IsA("RemoteEvent") then
		Listeners.Add(name, event.OnClientEvent:Connect(fn))
	end
end

listen("bramble_events", "BrambleAnomalyEvent", on_bramble)
listen("bamboo_events", "BambooMinigameEvent", on_bamboo)

const happenings = workspace:FindFirstChild("Happenings")
if happenings then
	Listeners.Add("anomalies1", happenings.ChildAdded:Connect(added))
	Listeners.Add("anomalies2", happenings.ChildRemoved:Connect(removed))

	for _, instance in happenings:GetChildren() do
		added(instance)
	end
end
return nil
