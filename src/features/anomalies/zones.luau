const Types = require("@s/types")

--- A circle to stay out of, height doesn't matter
export type AnomalyZone = {
	read X: number,
	read Z: number,
	read Radius: number,
}

--- A light that follows the player
export type AnomalyChaser = {
	read X: number,
	read Z: number,
	read Radius: number,
	read Speed: number,
}

--- What to stay out of during a walk
export type AnomalyWalk = {
	--- Zones that move, at every step of the walk
	read Steps: { { AnomalyZone } },
	--- Zones that stay where they are
	read Static: { AnomalyZone },
	read Chasers: { AnomalyChaser },
}

--- What a farm task needs to know to not get hurt by an anomaly
export type AnomalyHazards = {
	read Name: Types.AnomalyName,
	read Task: Types.TaskName,

	--- Where to farm and how far from it, nil for the whole field
	read GetTarget: () -> (Vector3?, number?),
	--- What to stay out of now and very soon
	read GetZones: () -> { AnomalyZone },
	read GetWalk: (walk_time: number, walk_step: number) -> AnomalyWalk,
}

--- Distance to keep from the edge of a zone
const SAFE_DISTANCE = 3
--- Dodges when it's closer than this
const MIN_DISTANCE = 1

--- Distance to the edge of the closest zone, negative when inside of it.
--- Zones further away than `limit` are ignored
const function GetClearance(zones: { Types.AnomalyZone }, x: number, z: number, limit: number?): number
	local clearance = limit or math.huge

	for _, zone in zones do
		const dx, dz = zone.X - x, zone.Z - z
		const reach = zone.Radius + clearance
		const distance_sq = dx * dx + dz * dz

		if reach > 0 and distance_sq < reach * reach then
			clearance = math.sqrt(distance_sq) - zone.Radius
		end
	end

	return clearance
end

const function IsSafe(zones: { Types.AnomalyZone }, pos: Vector3): boolean
	return GetClearance(zones, pos.X, pos.Z, MIN_DISTANCE) >= MIN_DISTANCE
end

return {
	SafeDistance = SAFE_DISTANCE,
	GetClearance = GetClearance,
	IsSafe = IsSafe,
}
