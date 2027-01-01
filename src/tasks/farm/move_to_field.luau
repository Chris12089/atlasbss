const Manager = require("@s/core/manager")
const State = require("@s/state")

const Movement = require("@s/movement")
const Pathfind = require("@s/movement/pathfinding").Pathfind
const Field = require("@s/movement/field")
const SprinklerCheck = require("@s/features/sprinkler_check")

Manager.Add("move_to_field", function(context)
	const root = State.Root
	const player_pos = root.Position

	const field = State.FieldName
	local pos = State.FieldPosition

	if not field or not pos then
		return false
	end

	if Field.Find(player_pos) == field then
		return true
	end

	if not Movement.GummyLeave() then
		return false
	end

	const origin = context.Origin
	if origin and Field.Find(origin) == field then
		pos = origin
	elseif field == "Coconut Field" then
		pos += Vector3.new(0, 0, -10)
	end

	if not Pathfind(pos, field) then
		return false
	end

	SprinklerCheck.Arrived()
	return Field.Find(root.Position) == field
end, { "NoField" })

Manager.EnabledTasks.move_to_field = true
return nil
