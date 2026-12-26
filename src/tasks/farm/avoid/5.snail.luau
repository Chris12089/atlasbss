const Manager = require("@s/core/manager")
const State = require("@s/state")
const StateConfig = require("@s/core/config").State
const Items = require("@s/listeners/state").Items
const Player = require("@s/services").LocalPlayer

const Materials = require("@s/features/materials").Run
const AvoidContext = require("@s/tasks/farm/avoid/settings")

local snail_body: BasePart?

Manager.Add("avoidsnail", function(context)
	const snail = Items.StumpSnail

	if not snail then
		Manager.EnabledTasks.avoidsnail = nil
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

	local Stingers = if StateConfig.stingers then StateConfig.stingers_wl["Stump Snail"] else nil
	local StarSaw = if StateConfig.starsaw then StateConfig.starsaw_wl["Stump Snail"] else nil

	if Stingers or StarSaw then
		Materials(context, {
			Skip = true,
			Stingers = Stingers,
			StarSaw = StarSaw,
		})
	end

	const avoid = AvoidContext(context)
	avoid[snail_body] = 25

	context.Range = nil
	return true
end, true, { "IgnoreField" })
return nil
