const Types = require("@s/types")
const Manager = require("@s/core/manager")
const State = require("@s/state")

const Bucket = require("@s/listeners/state").Items.Cloud
const FindNearest = require("@s/tasks/farm/utils/find_nearest")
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

const function get_pos(_: Instance, data: Types.CloudData): Vector3
	return data.Plane.Position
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

	const id, cloud = FindNearest(context, Bucket, field, get_pos)
	return if id and cloud then FarmParticle(cloud.Plane, 8, Bucket, id, nil, nil, true, true) else true
end, { "NoFarm" })
return nil
