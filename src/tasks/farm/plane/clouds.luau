const Manager = require("@s/core/manager")
const State = require("@s/state")

const Bucket = require("@s/listeners/state").Items.Cloud
const GetField = require("@s/listeners/get_item_field")
const CheckRange = require("@s/tasks/farm/utils/check_range")
const Hit = require("@s/tasks/farm/utils/hit")

const FarmParticle = require("@s/movement").FarmParticle
const GetBuffInfo = require("@s/remotes").GetBuffInfo

const function has_boost(): boolean
	const now = workspace:GetServerTimeNow()
	const started = GetBuffInfo("Cloud Boost")

	if started and now - started < 3 then
		return true
	end

	const start = GetBuffInfo("Cloud Boost+")
	return start ~= nil and now - start < 3
end

Manager.Add("clouds", function(context)
	if not next(Bucket) then
		Manager.EnabledTasks.clouds = nil
		return true
	end

	-- stylua: ignore start
	const field = State.FieldName
	if not field or has_boost() then return true end
	-- stylua: ignore end

	const root = State.Root
	const start_pos = root.Position

	local id
	local nearest, nearestd

	for i, data in Bucket do
		const pos = data.Plane.Position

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

		id = i
		nearest = data.Plane
		nearestd = distance
	end

	return if nearest and id then FarmParticle(nearest, 8, Bucket, id, nil, nil, true, true) else true
end, { "NoFarm" })
return nil
