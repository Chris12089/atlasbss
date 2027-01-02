const Types = require("@s/types")
const Manager = require("@s/core/manager")
const State = require("@s/state")
const FindField = require("@s/movement/field").Find

--- The farm tasks skip items of other fields, so those must not stop the current walk
return function(name: Types.TaskName, pos: Vector3)
	if FindField(pos) == State.FieldName then
		Manager.CancelTask2(name)
	end
end
