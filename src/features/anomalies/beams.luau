const Types = require("@s/types")
const Items = require("@s/listeners/state").Items
const PLAYER_ID = require("@s/services").LocalPlayer.UserId

type PathPoint = { read X: number, read Z: number, read Time: number }
type RagePath = {
	read Text: string,
	read Start: number,
	read Points: { PathPoint },
}

--- A red light
type Beam = {
	read X: number,
	read Z: number,
	read VelX: number,
	read VelZ: number,
	read Radius: number,
	read Path: RagePath?,
	--- Only for lights that follow the player
	read ChaseSpeed: number?,
}

--- Only used when a light doesn't have a radius
const DEFAULT_RADIUS = 13.5
--- How far ahead lights are avoided, in seconds
const LOOK_AHEAD = 0.5
--- The game also only predicts this long from the last update
const MAX_AGE = 0.3

--- Lights that are off still hurt when they pulse, in seconds before and after
const PULSE_WARNING = 1
const PULSE_LENGTH = 0.5

--- Distance to keep from the edge of the good light
const TARGET_MARGIN = 2
const MIN_TARGET_RANGE = 8

--- By name of the light, for the current anomaly
const paths: { [string]: RagePath? } = {}
--- Lights barely move once they're on top of the player, so their speed has to be remembered
const chase_speeds: { [string]: number? } = {}
local last_folder: Instance?

const function get_folder(): Instance?
	const folder = Items.Anomaly.SunflowerBeamsAnomaly

	if folder ~= last_folder then
		last_folder = folder
		table.clear(paths)
		table.clear(chase_speeds)
	end

	return folder
end

const function get_radius(node: Instance): number
	const radius = node:GetAttribute("Radius")
	return if type(radius) == "number" then radius else DEFAULT_RADIUS
end

--- "start;x,z,seconds;x,z,seconds;..."
const function parse_path(text: string): RagePath?
	const parts = string.split(text, ";")
	const start = tonumber(parts[1])
	const points: { PathPoint } = {}

	for i = 2, #parts do
		const values = string.split(parts[i], ",")
		const x, z, time = tonumber(values[1]), tonumber(values[2]), tonumber(values[3])

		if not x or not z or not time then
			return nil
		end
		table.insert(points, { X = x, Z = z, Time = time })
	end

	return if start and #points >= 2 then { Text = text, Start = start, Points = points } else nil
end

--- Enraged lights follow a path, nil when it's over
const function get_path(node: Instance, now: number): RagePath?
	const text = node:GetAttribute("RagePath")
	if type(text) ~= "string" or text == "" then
		return nil
	end

	local path = paths[node.Name]
	if not path or path.Text ~= text then
		path = parse_path(text)
		paths[node.Name] = path
	end

	if not path then
		return nil
	end

	const finished = now - path.Start > path.Points[#path.Points].Time
	return if finished and node:GetAttribute("Rage") ~= 2 then nil else path
end

const function get_path_pos(path: RagePath, elapsed: number): (number, number)
	const points = path.Points

	for i = 2, #points do
		const from, to = points[i - 1], points[i]

		if elapsed <= to.Time then
			const length = to.Time - from.Time
			const alpha = if length > 0 then math.clamp((elapsed - from.Time) / length, 0, 1) else 1
			return from.X + (to.X - from.X) * alpha, from.Z + (to.Z - from.Z) * alpha
		end
	end

	const last = points[#points]
	return last.X, last.Z
end

const function is_dangerous(node: Instance, now: number): boolean
	if node:GetAttribute("On") ~= true then
		return false
	elseif node:GetAttribute("Dark") ~= true then
		return true
	end

	const pulse = node:GetAttribute("PulseAt")
	return type(pulse) == "number" and pulse - now <= PULSE_WARNING and now - pulse <= PULSE_LENGTH
end

const function get_chase_speed(node: Instance, speed: number): number?
	const name = node.Name

	if node:GetAttribute("Chase") ~= PLAYER_ID then
		chase_speeds[name] = nil
		return nil
	end

	const fastest = math.max(speed, chase_speeds[name] or 0)
	chase_speeds[name] = fastest
	return fastest
end

const function read_beams(now: number): { Beam }
	const beams: { Beam } = {}
	const folder = get_folder()

	if not folder then
		return beams
	end

	const good = `Beam{folder:GetAttribute("Good") or 1}`

	for _, node in folder:GetChildren() do
		const pos = node:GetAttribute("Pos")
		if node.Name == good or typeof(pos) ~= "Vector3" or not is_dangerous(node, now) then
			continue
		end

		const vel, at = node:GetAttribute("Vel"), node:GetAttribute("At")
		const velocity = if typeof(vel) == "Vector3" then vel else Vector3.zero
		const age = if type(at) == "number" then math.clamp(now - at, 0, MAX_AGE) else 0

		table.insert(beams, {
			X = pos.X + velocity.X * age,
			Z = pos.Z + velocity.Z * age,
			VelX = velocity.X,
			VelZ = velocity.Z,
			Radius = get_radius(node),
			Path = get_path(node, now),
			ChaseSpeed = get_chase_speed(node, math.sqrt(velocity.X ^ 2 + velocity.Z ^ 2)),
		})
	end

	return beams
end

--- Where a light will be in `ahead` seconds
const function predict(beam: Beam, now: number, ahead: number): Types.AnomalyZone
	const path = beam.Path
	const elapsed = if path then now + ahead - path.Start else -1

	if path and elapsed >= 0 then
		const x, z = get_path_pos(path, elapsed)
		return { X = x, Z = z, Radius = beam.Radius }
	end

	return { X = beam.X + beam.VelX * ahead, Z = beam.Z + beam.VelZ * ahead, Radius = beam.Radius }
end

--- The good light, it moves around the field
const function GetTarget(): (Vector3?, number?)
	const folder = get_folder()
	const node = if folder then folder:FindFirstChild(`Beam{folder:GetAttribute("Good") or 1}`) else nil
	const pos = if node then node:GetAttribute("Pos") else nil

	if node and typeof(pos) == "Vector3" then
		return pos, math.max(get_radius(node) - TARGET_MARGIN, MIN_TARGET_RANGE)
	end
	return nil, nil
end

const function GetZones(): { Types.AnomalyZone }
	const now = workspace:GetServerTimeNow()
	const zones: { Types.AnomalyZone } = {}

	for _, beam in read_beams(now) do
		for ahead = 0, LOOK_AHEAD, LOOK_AHEAD / 2 do
			table.insert(zones, predict(beam, now, ahead))
		end
	end

	return zones
end

const function GetWalk(walk_time: number, walk_step: number): Types.AnomalyWalk
	const now = workspace:GetServerTimeNow()
	const chasers: { Types.AnomalyChaser } = {}
	const others: { Beam } = {}

	for _, beam in read_beams(now) do
		const speed = beam.ChaseSpeed

		if speed and not beam.Path then
			table.insert(chasers, { X = beam.X, Z = beam.Z, Radius = beam.Radius, Speed = speed })
		else
			table.insert(others, beam)
		end
	end

	const steps: { { Types.AnomalyZone } } = {}
	for ahead = 0, walk_time, walk_step do
		const zones: { Types.AnomalyZone } = {}
		for _, beam in others do
			table.insert(zones, predict(beam, now, ahead))
		end
		table.insert(steps, zones)
	end

	return { Steps = steps, Static = {}, Chasers = chasers }
end

const hazards: Types.AnomalyHazards = {
	Name = "SunflowerBeamsAnomaly",
	Task = "sunflower_beams",

	GetTarget = GetTarget,
	GetZones = GetZones,
	GetWalk = GetWalk,
}
return hazards
