const Manager = require("@s/core/manager")
const State = require("@s/state")
const Field = require("@s/movement/field")
const Items = require("@s/listeners/state").Items
const Escape = require("@s/features/bee_escape")

const Listeners = require("@s/core/listeners")
const Settings = require("@s/core/config").State
const RunService = require("@s/services").RunService

-- A token walk can span many frames. Interrupt it before physics applies
-- movement, and keep steering until we clear the spike plus its safety margin.
Listeners.Add("viciousSpikes", RunService.PreSimulation:Connect(function()
	const vicious = Items.Vicious
	if not vicious or not State.Active or not Settings.autofarm or not next(Items.Avoid) then return end
	const root, humanoid = State.Root, State.Humanoid
	if not root or not humanoid or humanoid.Health <= 0 or humanoid.Sit then return end
	const pos = root.Position
	const field = Field.Find(pos)
	if not field or field ~= (Field.Find(vicious.Root.Position) or vicious.Field) then return end
	const direction = Escape(pos, field, Items.Avoid)
	if not direction then return end
	if State.Task2 then State.Context.Cancelled2 = true end
	humanoid:Move(direction, false)
end))

-- Also protect ordinary farming when Vicious auto-kill is disabled or filtered.
Manager.Add("avoidvicious", function(context)
	const vicious = Items.Vicious
	if not vicious then
		Manager.EnabledTasks.avoidvicious = nil
		return true
	end
	if not vicious.Instance.Parent or not vicious.Root.Parent then return true end

	const field = Field.Find(vicious.Root.Position) or vicious.Field
	if field ~= State.FieldName or Field.Find(State.Root.Position) ~= field then return true end

	const avoid = context.Avoid or {}
	context.Avoid = avoid
	avoid[vicious.Root] = 12
	for point, radius in Items.Avoid do
		avoid[point] = radius
	end

	const direction = Escape(State.Root.Position, field, Items.Avoid) or Escape(State.Root.Position, field, avoid)
	if direction then
		State.Humanoid:Move(direction, false)
		return false
	end
	return true
end, true, { "IgnoreField" })
return nil
