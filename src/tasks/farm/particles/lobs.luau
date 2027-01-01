const Types = require("@s/types")
const Manager = require("@s/core/manager")
const State = require("@s/state")

const Bucket = require("@s/listeners/state").Items.Lob
const Lobs = require("@s/utils/constants/lobs")

const StateConfig = require("@s/core/config").Values
const Route = require("@s/tasks/farm/falling/route")

const id_to_name: { [string]: string? } = {}
for _, lob in Lobs do
	id_to_name[lob.Icon] = lob.Name:gsub(" ", "_"):lower()
end

const function get_target(id: number, data: Types.LobData): (Vector3?, number, number)
	const name = id_to_name[data.Icon]
	if not name or not StateConfig[`lobs_{name}`] then
		Bucket[id] = nil
		return nil, 0, 0
	end

	const prio = StateConfig[`lobs_{name}_prio`]
	return data.Pos, data.End, if type(prio) == "number" then prio else 1
end

Manager.Add("lobs", function(context)
	if not next(Bucket) then
		Manager.EnabledTasks.lobs = nil
		return true
	end

	-- stylua: ignore start
	const field = State.FieldName
	if not field then return false end
	-- stylua: ignore end

	return Route(context, Bucket, field, get_target, 16, true)
end, { "NoFarm" })
return nil
