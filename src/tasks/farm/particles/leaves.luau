const Manager = require("@s/core/manager")
const State = require("@s/state")

const Bucket = require("@s/listeners/state").Items.Leaves
const StateConfig = require("@s/core/config").State

const FarmParticle = require("@s/movement").FarmParticle
const WaitWhile = require("@s/services").WaitWhile

const CheckOverlap = require("@s/tasks/farm/overlap")
const CheckRange = require("@s/tasks/farm/utils/check_range")

const GetField = require("@s/listeners/get_item_field")
const Hit = require("@s/tasks/farm/utils/hit")

const LEAF_TIMEOUT = 4
const RETRY_DELAY = 10

Manager.Add("leaves", function(context)
	if not next(Bucket) then
		Manager.EnabledTasks.leaves = nil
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

	-- stylua: ignore
	const skip_overlap = context.NoFarm or context.Avoid
		or not StateConfig.balloons and not StateConfig.marks

	const now = os.clock()
	for i, data in Bucket do
		if data.RetryAt and now < data.RetryAt then
			continue
		end

		const pos = i.Position

		if GetField(pos, data, Bucket, i) ~= field then
			continue
		end

		const dx = pos.X - start_pos.X
		const dz = pos.Z - start_pos.Z
		const distance = dx * dx + dz * dz

		if
			nearestd and distance >= nearestd
			or not CheckRange(pos, context.Origin, context.Range)
			or context.Avoid and Hit(context.Avoid, start_pos, pos)
		then
			continue
		end

		if skip_overlap or CheckOverlap(pos) then
			id = i
			nearest = pos
			nearestd = distance
		end
	end

	const target_id = id
	if target_id == nil then
		return true
	end

	if not nearest then
		return true
	end

	const leaf = Bucket[target_id]
	if not leaf then
		return true
	end

	const reached = FarmParticle(nearest, 4, Bucket, target_id)
	if reached then
		WaitWhile(function()
			return not context.Cancelled and not context.Cancelled2 and Bucket[target_id] == leaf
		end, LEAF_TIMEOUT)
	end

	if not context.Cancelled and not context.Cancelled2 and Bucket[target_id] == leaf then
		leaf.RetryAt = os.clock() + RETRY_DELAY
	end

	return reached
end, { "NoFarm" })
return nil
