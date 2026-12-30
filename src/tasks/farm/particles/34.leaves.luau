const Types = require("@s/types")
const Manager = require("@s/core/manager")
const State = require("@s/state")

const Items = require("@s/listeners/state").Items
const StateConfig = require("@s/core/config").State

const FarmParticle = require("@s/movement").FarmParticle
const RunService = require("@s/services").RunService

const CheckOverlap = require("@s/tasks/farm/avoid/32.overlap")
const CheckRange = require("@s/tasks/farm/check_range")

const GetField = require("@s/tasks/farm/get_field")
const Hit = require("@s/utils/hit")

const SPARKLES_TIME = 3

const function farm(
	context: Types.Context,
	name: string,
	Bucket: { [BasePart]: Types.FlowerEffectData? },
	max_time: number
): boolean
	if not next(Bucket) then
		Manager.EnabledTasks[name] = nil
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

	for i, data in Bucket do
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

	if not nearest then
		return true
	end

	if not FarmParticle(nearest, 4, Bucket, id) then
		return false
	end

	const end_time = os.clock() + max_time
	while not context.Cancelled and not context.Cancelled2 and id and Bucket[id] do
		if os.clock() > end_time then
			Bucket[id] = nil
			break
		end
		RunService.Heartbeat:Wait()
	end

	return true
end

Manager.Add("leaves", function(context)
	return farm(context, "leaves", Items.Leaves, math.huge)
end, true, { "NoFarm" })

Manager.Add("sparkles", function(context)
	return context.NoFarm and not context.LootSparkles or farm(context, "sparkles", Items.Sparkles, SPARKLES_TIME)
end, true)
return nil
