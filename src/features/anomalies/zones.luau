const Types = require("@s/types")

export type AnomalyZone = {
	read X: number,
	read Z: number,
	read Radius: number,
}

export type AnomalyChaser = {
	read X: number,
	read Z: number,
	read Radius: number,
	read Speed: number,
}

export type AnomalyWalk = {
	---moving zones for every step
	read Steps: { { AnomalyZone } },
	read Static: { AnomalyZone },
	read Chasers: { AnomalyChaser },
}

export type AnomalyHazards = {
	---nil for the whole field
	read GetTarget: () -> (Vector3?, number?),
	read GetZones: () -> { AnomalyZone },
	read GetWalk: (walk_time: number, walk_step: number) -> AnomalyWalk,
}

---Dodges when closer than this
const MIN_DISTANCE = 1
const SAFE_DISTANCE = 3

--- Distance to the closest zone within `limit`, negative when inside
const function GetClearance(zones: { Types.AnomalyZone }, x: number, z: number, limit: number?): number
	local clearance = limit or math.huge

	for _, zone in zones do
		const reach = zone.Radius + clearance

		const dx, dz = zone.X - x, zone.Z - z
		const distance_sq = dx * dx + dz * dz

		if reach > 0 and distance_sq < reach * reach then
			clearance = math.sqrt(distance_sq) - zone.Radius
		end
	end

	return clearance
end

const function IsSafe(zones: { Types.AnomalyZone }, pos: Vector3, min_distance: number?): boolean
	const distance = min_distance or MIN_DISTANCE
	return GetClearance(zones, pos.X, pos.Z, distance) >= distance
end

return {
	SafeDistance = SAFE_DISTANCE,
	GetClearance = GetClearance,
	IsSafe = IsSafe,
}
