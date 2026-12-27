const Manager = require("@s/core/manager")
const State = require("@s/state")

const Bucket = require("@s/listeners/state").Items.Lob
const Lobs = require("@s/features/lobs")

const WaitWhile = require("@s/services").WaitWhile
const FarmParticle = require("@s/movement").FarmParticle
const StateConfig = require("@s/core/config").Values

const GetField = require("@s/tasks/farm/get_field")
const CheckRange = require("@s/tasks/farm/check_range")
const Hit = require("@s/utils/hit")

Manager.Add("lobs", function(context)
	if StateConfig.lobs == false then
		table.clear(Bucket)
		Manager.EnabledTasks.lobs = nil
		return true
	end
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
	const raw_speed = State.Humanoid.WalkSpeed
	const speed = if type(raw_speed) == "number" and raw_speed > 0 and raw_speed < math.huge then raw_speed else 16
	const now = os.clock()

	local id
	local nearest, nearestd
	local best_prio = -1

	for i, data in Bucket do
		const name = Lobs.Key(data.Name)
		if StateConfig[`lobs_{name}`] == false then
			continue
		end

		const pos = data.Pos

		if GetField(pos, data, Bucket, i) ~= field then
			continue
		end

		const raw_prio = StateConfig[`lobs_{name}_prio`]
		const prio = if type(raw_prio) == "number" then raw_prio else 1

		const dx = pos.X - start_pos.X
		const dz = pos.Z - start_pos.Z
		const distance = dx * dx + dz * dz

		if
			prio < best_prio
			or (prio == best_prio and nearestd and distance >= nearestd)
			or data.End <= now
			or data.End - now < math.max(math.sqrt(distance) - 4, 0) / speed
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

		const selected = Bucket[id]
		const timeout = if selected then math.clamp(selected.End - os.clock(), 0, 4) else 0
		WaitWhile(function()
			return not context.Cancelled and not context.Cancelled2 and id ~= nil and Bucket[id] ~= nil
		end, timeout)
	end

	return not context.Cancelled and not context.Cancelled2
end, true, { "Loot" })
return nil
