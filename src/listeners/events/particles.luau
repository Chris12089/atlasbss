const StateConfig = require("@s/core/config").State
const Items = require("@s/listeners/state").Items
const Listeners = require("@s/core/listeners")
const Field = require("@s/movement/field")

const State = require("@s/state")
const Context = State.Context

const Manager = require("@s/core/manager")
const EnabledTasks = Manager.EnabledTasks
const Cancel = Manager.Cancel
const CancelTask2 = Manager.CancelTask2

const avoid = Items.Avoid
const guiding = Items.Guiding
const fuzzbombs = Items.Fuzzbomb

const clock = os.clock
const task_delay = task.delay
local last_cancel = clock() - 10

const function added(instance: Instance)
	if not instance:IsA("BasePart") and not instance:IsA("Folder") then
		return
	end

	const name = instance.Name
	if name == "WarningDisk" then
		if instance.Size.X == 10 then
			avoid[instance.Position] = 8

			if State.Status == "farm" then
				const now = clock()
				if now - last_cancel > 1 then
					last_cancel = now
					Context.Cancelled2 = true
				end
			end
		end
	elseif name == "Guiding Star" then
		const position = if instance:IsA("BasePart") then instance.Position else nil
		guiding[instance] = { Field = if position then Field.Find(position) else nil, Position = position }
		Cancel("setfield", StateConfig.guiding, State.Task1, "Cancelled")
	elseif name == "DustBunnyInstance" and StateConfig.fuzzbombs and instance:IsA("BasePart") then
		const plane = instance:WaitForChild("Plane", 2)

		if plane and plane:IsA("BasePart") and instance.Parent and State.Active then
			fuzzbombs[instance] = {
				Plane = plane,
			}

			EnabledTasks.fuzzbombs = true
			CancelTask2("fuzzbombs")
		end
	end
end

const function removed(instance: Instance)
	if not instance:IsA("BasePart") and not instance:IsA("Folder") then
		return
	end

	const name = instance.Name
	if name == "WarningDisk" then
		if instance.Size.X == 10 then
			const pos = instance.Position
			task_delay(2, function()
				avoid[pos] = nil
			end)
		end
	elseif name == "Guiding Star" then
		guiding[instance] = nil
	elseif name == "DustBunnyInstance" then
		fuzzbombs[instance] = nil
	end
end

const particles = workspace.Particles
Listeners.Add("particles1", particles.ChildAdded:Connect(added))
Listeners.Add("particles2", particles.ChildRemoved:Connect(removed))
for _, instance in particles:GetChildren() do
	if instance.Name == "Guiding Star" then
		added(instance)
	end
end
return true
