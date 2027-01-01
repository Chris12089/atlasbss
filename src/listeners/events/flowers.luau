const StateConfig = require("@s/core/config").State
const Items = require("@s/listeners/state").Items
const Listeners = require("@s/core/listeners")
const Manager = require("@s/core/manager")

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
				Manager.CancelTask2("leaves")
			end
		elseif name == "Sparkles" then
			Sparkles[parent] = {}

			if StateConfig.sparkles then
				Manager.EnabledTasks.sparkles = true
				Manager.CancelTask2("sparkles")
			end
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
	end
	Manager.EnabledTasks.leaves = StateConfig.leaves or nil

	if not StateConfig.sparkles then
		table.clear(Sparkles)
	end
	Manager.EnabledTasks.sparkles = StateConfig.sparkles or nil

	if not StateConfig.ant and not StateConfig.quest_ants then
		table.clear(AntFire)
	end

	const enabled = StateConfig.leaves or StateConfig.sparkles or StateConfig.ant or StateConfig.quest_ants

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
