const Manager = require("@s/core/manager")
const StateConfig = require("@s/core/config").Values
const State = require("@s/state")

const QuestTasks = require("@s/features/quests").State.Tasks
const Bucket = require("@s/listeners/state").Items.Field
const FarmParticle = require("@s/movement").FarmParticle

const CheckRange = require("@s/tasks/farm/utils/check_range")
const Hit = require("@s/tasks/farm/utils/hit")

Manager.Add("petals", function(context)
	const quest = QuestTasks.Petals
	if not StateConfig.petals and not quest then
		return true
	end

	const field_name = State.FieldName
	const field = if field_name then Bucket[field_name] else nil
	const bucket = if field then field.Petal else nil

	if not bucket then
		return false
	end

	const root = State.Root
	const start_pos = root.Position

	local id
	local nearest, nearestd
	local best_prio = -1

	for pos, data in bucket do
		const color = if data.Color then string.lower(data.Color) else nil
		if color and not quest and not StateConfig[`petals_{color}`] then
			continue
		end

		const raw_prio = if color then StateConfig[`petals_{color}_prio`] else nil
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

		id = pos
		nearest = pos
		best_prio = prio
		nearestd = distance
	end

	return if nearest and id then FarmParticle(nearest, 5, bucket, id, true) else true
end, { "NoFarm" })
return nil
