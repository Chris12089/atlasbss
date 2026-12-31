const Manager = require("@s/core/manager")
const State = require("@s/state")

const Bucket = require("@s/listeners/state").Items.Leaves
const StateConfig = require("@s/core/config").State

const FarmParticle = require("@s/movement").FarmParticle
const RunService = require("@s/services").RunService

const CheckOverlap = require("@s/tasks/farm/overlap")
const CheckRange = require("@s/tasks/farm/utils/check_range")

const GetField = require("@s/listeners/get_item_field")
const Hit = require("@s/tasks/farm/utils/hit")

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

	local best_score = 0
	-- stylua: ignore
	const skip_overlap = context.NoFarm or context.Avoid
		or not StateConfig.balloons and not StateConfig.marks

	for i, data in Bucket do
		const pos = i.Position

		if GetField(pos, data, Bucket, i) ~= field then
			continue
		end

		const dx = pos.X - start_pos.X
		const dz = pos.Z - start_pos.Z
		const distance = dx * dx + dz * dz

		const closer = not nearestd or distance < nearestd
		if not closer and (skip_overlap or not StateConfig.marks) then
			continue
		end
		if not CheckRange(pos, context.Origin, context.Range) then
			continue
		end
		if context.Avoid and Hit(context.Avoid, start_pos, pos) then
			continue
		end

		local inside, score = true, 0
		if not skip_overlap then
			inside, score = CheckOverlap(pos)
		end

		if inside and (score > best_score or score == best_score and closer) then
			id = i
			nearest = pos
			nearestd = distance
			best_score = score
		end
	end

	if not nearest then
		return true
	end

	if not FarmParticle(nearest, 4, Bucket, id) then
		return false
	end

	while not context.Cancelled and not context.Cancelled2 and id and Bucket[id] do
		RunService.Heartbeat:Wait()
	end

	return true
end, { "NoFarm" })
return nil
