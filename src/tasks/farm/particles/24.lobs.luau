const Manager = require("@s/core/manager")
const State = require("@s/state")

const Bucket = require("@s/listeners/state").Items.Lob
const Lobs = require("@s/utils/constants/lobs")

const WaitWhile = require("@s/services").WaitWhile
const FarmParticle = require("@s/movement").FarmParticle
const StateConfig = require("@s/core/config").Values

const GetField = require("@s/tasks/farm/get_field")
const CheckRange = require("@s/tasks/farm/check_range")
const Hit = require("@s/utils/hit")

const id_to_name: { [string]: string? } = {}
for _, lob in Lobs do
	id_to_name[lob.Icon] = lob.Name:gsub(" ", "_"):lower()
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

	const root = State.Root
	const start_pos = root.Position

	local id
	local nearest, nearestd
	local best_prio = -1

	for i, data in Bucket do
		const name = if data.Icon then id_to_name[data.Icon] else nil
		if not name or not StateConfig[`lobs_{name}`] then
			Bucket[i] = nil
			continue
		end

		const pos = data.Pos

		if GetField(pos, data, Bucket, i) ~= field then
			print("Skipping lob:", name, data.Field, "not in field:", field)
			continue
		end

		const raw_prio = StateConfig[`lobs_{name}_prio`]
		const prio = if type(raw_prio) == "number" then raw_prio else 0

		const dx = pos.X - start_pos.X
		const dz = pos.Z - start_pos.Z
		const distance = dx * dx + dz * dz

		if
			prio < best_prio
			or (prio == best_prio and nearestd and distance >= nearestd)
			or not CheckRange(pos, context.Origin, context.Range)
			or context.Avoid and Hit(context.Avoid, start_pos, pos)
		then
			continue
		end

		id = i
		nearest = pos
		best_prio = prio
		nearestd = distance
	end

	if nearest and id then
		if not FarmParticle(nearest, 4, Bucket, id) then
			return false
		end

		WaitWhile(function()
			return not context.Cancelled and not context.Cancelled2 and id ~= nil and Bucket[id] ~= nil
		end, 4)
	end

	return not context.Cancelled and not context.Cancelled2
end, true, { "NoFarm" })
return nil
