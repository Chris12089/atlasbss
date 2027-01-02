const Types = require("@s/types")
const State = require("@s/state")
const FarmParticle = require("@s/movement").FarmParticle

const GetField = require("@s/listeners/get_item_field")
const CheckRange = require("@s/tasks/farm/utils/check_range")
const Hit = require("@s/tasks/farm/utils/hit")

const Services = require("@s/services")
const RunService = Services.RunService
const WaitWhile = Services.WaitWhile

return function(
	context: Types.Context,
	bucket: Types.DupedBucket,
	should_skip: (number, Types.DupedToken) -> boolean
): boolean
	-- stylua: ignore start
	const field = State.FieldName
	if not field then return false end
	-- stylua: ignore end

	const start_pos = State.Root.Position

	local id
	local nearest, nearestd

	for i, data in bucket do
		if should_skip(i, data) then
			continue
		end

		const pos = data.Position
		if GetField(pos, data, bucket, i) ~= field then
			continue
		end

		const dx = pos.X - start_pos.X
		const dz = pos.Z - start_pos.Z
		const distance = dx * dx + dz * dz

		if
			nearestd and distance >= nearestd
			or context.XFlame and not CheckRange(pos, context.Origin, context.Range)
			or context.Avoid and Hit(context.Avoid, start_pos, pos)
		then
			continue
		end

		id = i
		nearest = data
		nearestd = distance
	end

	if not nearest or not id then
		return true
	end

	if not FarmParticle(nearest.Position, 4, bucket, id) then
		return false
	end

	WaitWhile(function()
		return not context.Cancelled
			and not context.Cancelled2
			and nearest ~= nil
			and not nearest.ChargeStart
			and id ~= nil
			and bucket[id] == nearest
	end, 1.5)

	while
		not context.Cancelled
		and not context.Cancelled2
		and id ~= nil
		and bucket[id] == nearest
		and nearest.ChargeStart
		and os.clock() - nearest.ChargeStart < 1
	do
		RunService.Heartbeat:Wait()
	end

	return not context.Cancelled and not context.Cancelled2
end
