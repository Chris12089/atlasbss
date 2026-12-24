const Types = require("@s/types")
const State = require("@s/state")
const StateConfig = require("@s/core/config").State

const Listeners = require("@s/core/listeners")
const PlayerName = require("@s/services").LocalPlayer.Name

const Items = require("@s/listeners/state").Items
const Balloons = Items.Balloon

const function added(instance: Instance)
	-- stylua: ignore start
	const name = instance:WaitForChild("PlayerName", 2)
	if not name or not name:IsA("StringValue") or name.Value ~= PlayerName or not State.Active then return end

	const body = instance:WaitForChild("BalloonBody", 2)
	if not body or not body:IsA("Part") or not State.Active then return end
	-- stylua: ignore end

	Balloons[instance] = {
		Body = body,
	}
end

const function removed(instance: Instance)
	Balloons[instance] = nil
end

return function(enabled: Types.ConfigValue?)
	if enabled and not Listeners.Get("balloons1") then
		const balloons = workspace.Balloons:FindFirstChild("FieldBalloons")

		if balloons then
			Listeners.Add("balloons1", balloons.ChildAdded:Connect(added))
			Listeners.Add("balloons2", balloons.ChildRemoved:Connect(removed))
		end
	elseif
		not enabled
		and not StateConfig.balloons
		and not StateConfig.face_balloons
		and not StateConfig.face_gballoons
		and not StateConfig.hide_balloons
	then
		Listeners.Disconnect("balloons1")
		Listeners.Disconnect("balloons2")
	end
end
