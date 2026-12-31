const Manager = require("@s/core/manager")
const State = require("@s/state")

const Items = require("@s/listeners/state").Items
const AvoidContext = require("@s/tasks/farm/avoid/context")

const function get_windy_root(): BasePart?
	for instance in Items.WindyMob do
		if not instance:IsA("Model") or not instance.Parent then
			continue
		end

		const root = instance:FindFirstChild("HumanoidRootPart")
		if root and root:IsA("BasePart") then
			return root
		end
	end

	return nil
end

Manager.Add("avoid_windy", function(context)
	if context.LootOnly then
		return true
	end

	const windy_root = get_windy_root()
	if not windy_root then
		Manager.EnabledTasks.avoid_windy = nil
		return true
	end

	const field_pos = State.FieldPosition
	if not field_pos or (windy_root.Position - field_pos).Magnitude > 120 then
		return true
	end

	const avoid = AvoidContext(context)
	for a, radius in Items.Avoid do
		avoid[a] = radius
	end

	const particles = workspace:FindFirstChild("Particles")
	if particles then
		for _, child in particles:GetChildren() do
			if string.find(child.Name, "Tornado", 1, true) then
				const part = if child:IsA("BasePart") then child else child:FindFirstChildWhichIsA("BasePart")
				if part and (part.Position - windy_root.Position).Magnitude < 60 then
					avoid[part] = 14
				end
			end
		end
	end

	context.Origin = windy_root.Position
	context.Range = 30
	return true
end, true, { "NoField" })

return nil
