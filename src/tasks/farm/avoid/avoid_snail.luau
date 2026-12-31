const Manager = require("@s/core/manager")
const State = require("@s/state")
const Items = require("@s/listeners/state").Items
const Player = require("@s/services").LocalPlayer

const AvoidContext = require("@s/tasks/farm/avoid/context")
const UseMaterials = require("@s/tasks/farm/utils/mob_materials")

local snail_body: BasePart?

Manager.Add("avoid_snail", function(context)
	const snail = Items.StumpSnail

	if not snail then
		Manager.EnabledTasks.avoid_snail = nil
		snail_body = nil
		return true
	end

	if State.FieldName ~= "Stump Field" then
		snail_body = nil
		return true
	end

	if snail_body and not snail_body.Parent then
		snail_body = nil
	end

	if not snail_body then
		const target = snail:FindFirstChild("Target")
		const body = snail:FindFirstChild("HumanoidRootPart")

		if body and body:IsA("BasePart") and target and target:IsA("ObjectValue") then
			const value = target.Value

			if value and value.Name == Player.Name then
				snail_body = body
			end
		end
	end

	if not snail_body then
		return true
	end

	UseMaterials(context, "Stump Snail")

	const avoid = AvoidContext(context)
	avoid[snail_body] = 25

	context.Range = nil
	return true
end, { "NoField" })
return nil
