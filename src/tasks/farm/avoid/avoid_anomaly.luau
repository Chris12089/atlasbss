const Manager = require("@s/core/manager")
const State = require("@s/state")

const GetHazards = require("@s/features/anomalies/get_hazards")
const FindSafeSpot = require("@s/features/anomalies/safe_spot")

const Zones = require("@s/features/anomalies/zones")
const PreRender = require("@s/services").RunService.PreRender

const DODGE_TIME = 4
const UPDATE_INTERVAL = 0.1

Manager.Add("avoid_anomaly", function(context)
	const hazards = GetHazards()
	if not hazards then
		return true
	end

	const root = State.Root
	const humanoid = State.Humanoid

	local pos = root.Position
	local zones = hazards.GetZones()

	if Zones.IsSafe(zones, pos) then
		if #zones > 0 then
			const avoid = context.Avoid or {}
			context.Avoid = avoid
			context.AvoidLive = true

			for _, zone in zones do
				avoid[Vector3.new(zone.X, pos.Y, zone.Z)] = zone.Radius + Zones.SafeDistance
			end
		end
		return true
	end

	const end_time = os.clock() + DODGE_TIME
	local next_update = 0
	local spot: Vector3?

	while not context.Cancelled and humanoid.Health > 0 and os.clock() < end_time do
		if Zones.GetClearance(zones, pos.X, pos.Z, Zones.SafeDistance) >= Zones.SafeDistance then
			break
		end

		const now = os.clock()
		if now >= next_update then
			next_update = now + UPDATE_INTERVAL

			--the good light keeps moving while dodging
			const target, range = hazards.GetTarget()
			spot = FindSafeSpot(hazards, pos, target, range, spot)
		end

		if not spot then
			break
		end

		const dx, dz = spot.X - pos.X, spot.Z - pos.Z
		const far = dx * dx + dz * dz > 0.25
		humanoid:Move(if far then Vector3.new(dx, 0, dz).Unit else Vector3.zero, false)

		PreRender:Wait()
		pos = root.Position
		zones = hazards.GetZones()
	end

	humanoid:Move(Vector3.zero, false)
	return false
end, { "NoField" })

Manager.EnabledTasks.avoid_anomaly = true
return nil
