const Types = require("@s/types")
const Listeners = require("@s/core/listeners")
const Manager = require("@s/core/manager")
const Config = require("@s/core/config")

const State = require("@s/state")
const Context = State.Context

const Items = require("@s/listeners/state").Items
const Anomaly = Items.Anomaly
const Waves = Items.BrambleWave
const Pulses = Items.BramblePulse
const Bamboo = Items.Bamboo

const Events = require("@s/remotes").Events
const Heartbeat = require("@s/services").RunService.Heartbeat
const FindField = require("@s/movement/field").Find

const GetHazards = require("@s/features/anomalies/get_hazards")
const GetWaveRadius = require("@s/features/anomalies/brambles").GetWaveRadius
const IsSafe = require("@s/features/anomalies/zones").IsSafe

const TASKS: { read [string]: Types.TaskName? } = {
	SunflowerBeamsAnomaly = "sunflower_beams",
	BrambleAnomaly = "brambles",
	BambooMinigame = "bamboo_shoots",
}

--- Stops the current farm task when something is about to hit, avoid_anomaly then moves out of the way
const function check()
	const t2 = State.Task2
	const hazards = GetHazards()

	if not t2 or not hazards or t2.Name == "avoid_anomaly" then
		return
	end

	const pos = State.Root.Position
	const entering = t2.Name == "move_to_field"

	if entering then
		if FindField(pos) ~= State.FieldName then
			return
		end
	elseif State.Status ~= "farm" then
		return
	end

	if not IsSafe(hazards.GetZones(), pos) then
		--pathfinding only stops for Cancelled
		Context[if entering then "Cancelled" else "Cancelled2"] = true
	end
end

--- The check runs every frame, so it's only connected while there is something to dodge
const function toggle_check()
	if not Anomaly.SunflowerBeamsAnomaly and not Anomaly.BrambleAnomaly then
		Listeners.Disconnect("anomalies_check")
	elseif not Listeners.Get("anomalies_check") then
		Listeners.Add("anomalies_check", Heartbeat:Connect(check))
	end
end

const function added(instance: Instance)
	const task_name = TASKS[instance.Name]
	if not task_name then
		return
	end

	Anomaly[instance.Name :: Types.AnomalyName] = instance
	toggle_check()

	if Config.Values[task_name] then
		Manager.EnabledTasks[task_name] = true

		if not Items.SproutLooting and not Items.PuffshroomLooting then
			Manager.CancelTask1(task_name)
		end
	end
end

--- The task disables itself after it collected the loot
const function removed(instance: Instance)
	const name = instance.Name :: Types.AnomalyName
	if TASKS[name] and Anomaly[name] == instance then
		Anomaly[name] = nil
		toggle_check()
	end
end

const function on_bramble(data: any)
	const action, start = data.Action, data.Start

	if action == "Wave" then
		const flat_dir = Vector3.new(data.Dir.X, 0, data.Dir.Z)

		if flat_dir.Magnitude > 0.01 then
			Waves[data.ID] = {
				Start = start,
				From = data.From,
				Dir = flat_dir.Unit,
				Dist = data.Dist,
				Speed = math.max(data.Speed, 1),
				Radius = GetWaveRadius(data.Bramble, data.From),
			}
		end
	elseif action == "ThornPulse" then
		const hit = start + (data.Warn or 0.5)
		Pulses[data.Bramble] = {
			Hit = hit,
			End = hit + (data.Out or 0.1) + (data.Hold or 0.2) + (data.Back or 0.1),
		}
	elseif action == "Start" or action == "EndShow" or action == "End" then
		table.clear(Waves)
		table.clear(Pulses)
	end
end

const function on_bamboo(data: any)
	const action = data.Action

	if action == "Start" then
		Bamboo.Status = data.Status or "Locked"
		Bamboo.EndTime = data.EndTime
	elseif action == "State" then
		Bamboo.Status = data.Status or Bamboo.Status
	elseif action == "End" then
		--the shoots are still there for a few seconds
		Bamboo.Status = "Ended"
	end
end

Listeners.Add("anomalies_bramble", Events.BrambleAnomalyEvent.OnClientEvent:Connect(on_bramble))
Listeners.Add("anomalies_bamboo", Events.BambooMinigameEvent.OnClientEvent:Connect(on_bamboo))

const happenings = workspace:FindFirstChild("Happenings")
if happenings then
	Listeners.Add("anomalies_added", happenings.ChildAdded:Connect(added))
	Listeners.Add("anomalies_removed", happenings.ChildRemoved:Connect(removed))

	for _, instance in happenings:GetChildren() do
		added(instance)
	end
end
return nil
