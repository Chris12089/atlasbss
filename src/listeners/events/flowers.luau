const StateConfig = require("@s/core/config").State
const Items = require("@s/listeners/state").Items
const Listeners = require("@s/core/listeners")
const Manager = require("@s/core/manager")
const CancelInField = require("@s/listeners/cancel_in_field")

const Leaves = Items.Leaves
const Sparkles = Items.Sparkles
const AntFire = Items.AntFire

const function added(instance: Instance)
	const name = instance.Name
	const parent = instance.Parent

	if not parent then
		return
	end

	if name == "FireParticles" then
		AntFire[parent] = true
	elseif parent:IsA("BasePart") then
		if name == "LeafBurst" then
			Leaves[parent] = {}

			if StateConfig.leaves then
				Manager.EnabledTasks.leaves = true
				CancelInField("leaves", parent.Position)
			end
		elseif name == "Sparkles" then
			Sparkles[parent] = {}
		end
	end
end

const function removing(instance: Instance)
	const name = instance.Name
	const parent = instance.Parent

	if not parent then
		return
	end

	if name == "FireParticles" then
		AntFire[parent] = nil
	elseif parent:IsA("BasePart") then
		if name == "LeafBurst" then
			Leaves[parent] = nil
		elseif name == "Sparkles" then
			Sparkles[parent] = nil
		end
	end
end

return function()
	if not StateConfig.leaves then
		table.clear(Leaves)
		table.clear(Sparkles)
		Manager.EnabledTasks.leaves = nil
	end

	if not StateConfig.ant and not StateConfig.quest_ants then
		table.clear(AntFire)
	end

	const enabled = StateConfig.leaves or StateConfig.ant or StateConfig.quest_ants

	if enabled and not Listeners.Get("flowers1") then
		const flowers = workspace:FindFirstChild("Flowers")

		if flowers then
			Listeners.Add("flowers1", flowers.DescendantAdded:Connect(added))
			Listeners.Add("flowers2", flowers.DescendantRemoving:Connect(removing))

			for _, instance in flowers:QueryDescendants("#FireParticles,#LeafBurst,#Sparkles") do
				added(instance)
			end
		end
	elseif not enabled then
		Listeners.Disconnect("flowers1")
		Listeners.Disconnect("flowers2")
	end
end
