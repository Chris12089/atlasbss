const Listeners = require("@s/core/listeners")
const StateConfig = require("@s/core/config").State
const PlayerName = require("@s/services").LocalPlayer.Name

const Items = require("@s/listeners/state").Items
const Balloons = Items.Balloon

const function added(instance: Instance)
	-- stylua: ignore start
	const name = instance:WaitForChild("PlayerName", 2)
	if not name or not name:IsA("StringValue") or name.Value ~= PlayerName or not instance.Parent or not Listeners.Get("balloons1") then return end

	const body = instance:WaitForChild("BalloonBody", 2)
	if not body or not body:IsA("Part") or not instance.Parent or not Listeners.Get("balloons1") then return end
	-- stylua: ignore end

	Balloons[instance] = {
		Body = body,
	}
end

const function removed(instance: Instance)
	Balloons[instance] = nil
end

return function()
	const enabled = StateConfig.balloons
		or StateConfig.face_balloons
		or StateConfig.face_gballoons
		or StateConfig.hide_balloons

	if enabled and not Listeners.Get("balloons1") then
		const balloons = workspace.Balloons:FindFirstChild("FieldBalloons")

		if balloons then
			Listeners.Add("balloons1", balloons.ChildAdded:Connect(added))
			Listeners.Add("balloons2", balloons.ChildRemoved:Connect(removed))

			for _, instance in balloons:GetChildren() do
				task.spawn(added, instance)
			end
		end
	elseif not enabled then
		Listeners.Disconnect("balloons1")
		Listeners.Disconnect("balloons2")
		table.clear(Balloons)
	end
end
