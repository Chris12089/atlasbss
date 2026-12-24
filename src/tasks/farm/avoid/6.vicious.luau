const Manager = require("@s/core/manager")
const State = require("@s/state")

const Items = require("@s/listeners/state").Items
const AvoidContext = require("@s/tasks/farm/avoid/settings")

Manager.Add("avoidvicious", function(context)
	const vicious = Items.Vicious

	if not vicious then
		Manager.EnabledTasks.avoidvicious = nil
		return true
	end

	if vicious.Field ~= State.FieldName then
		return true
	end

	const avoid = AvoidContext(context)
	for a, radius in Items.Avoid do
		avoid[a] = radius
	end

	context.Origin = vicious.Root.Position
	context.Range = 30

	local thorn = workspace.Particles.WTs:FindFirstChild("WaitingThorn")
	if thorn and thorn:IsA("BasePart") then
		context.Loot = true
		context.Origin = thorn.Position + Vector3.new(0, 0, 5)
		context.Range = 6
	end

	return true
end, true, { "IgnoreField" })
return nil
