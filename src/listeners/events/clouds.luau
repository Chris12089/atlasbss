const Manager = require("@s/core/manager")
const State = require("@s/state")
const Listeners = require("@s/core/listeners")
const StateConfig = require("@s/core/config").State
const FindField = require("@s/movement/field").Find

const Items = require("@s/listeners/state").Items
const Clouds = Items.Cloud

const function added(instance: Instance)
	-- stylua: ignore start
	local plane = instance:WaitForChild("Plane", 2)
	if not plane or not plane:IsA("Part") or not instance.Parent or not Listeners.Get("clouds1") then return end
	-- stylua: ignore end

	Clouds[instance] = {
		Plane = plane,
	}

	Manager.EnabledTasks.clouds = true
	if FindField(plane.Position) == State.FieldName then
		Manager.CancelTask2("clouds")
	end
end

const function removed(instance: Instance)
	Clouds[instance] = nil
end

return function()
	const enabled = StateConfig.clouds

	if enabled and not Listeners.Get("clouds1") then
		const clouds = workspace:FindFirstChild("Clouds")

		if clouds then
			Listeners.Add("clouds1", clouds.ChildAdded:Connect(added))
			Listeners.Add("clouds2", clouds.ChildRemoved:Connect(removed))

			for _, instance in clouds:GetChildren() do
				task.spawn(added, instance)
			end
		end
	elseif not enabled then
		Listeners.Disconnect("clouds1")
		Listeners.Disconnect("clouds2")

		table.clear(Clouds)
		Manager.EnabledTasks.clouds = nil
	end
end
