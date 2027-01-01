const Types = require("@s/types")

export type SunflowerBeam = {
	Pos: Vector3,
	Vel: Vector3,
	Radius: number,
	Dark: boolean?,
	PulseAt: number?,
	Path: string?,
}

const DEFAULT_RADIUS = 13.5
const MARGIN = 2

const MAX_AGE = 0.3
const LOOK_AHEAD = 0.5
const PULSE_WARNING = 1
const PULSE_LENGTH = 0.5

const MIN_RANGE = 8

const function Read(folder: Instance, now: number): (SunflowerBeam?, { SunflowerBeam })
	const good_index = folder:GetAttribute("Good")
	const others: { SunflowerBeam } = {}
	local good: SunflowerBeam?

	for _, node in folder:GetChildren() do
		const index = tonumber(string.match(node.Name, "^Beam(%d+)$"))
		const pos = node:GetAttribute("Pos")

		if not index or typeof(pos) ~= "Vector3" then
			continue
		end

		const vel = node:GetAttribute("Vel")
		const speed = if typeof(vel) == "Vector3" then vel else Vector3.zero
		const at = node:GetAttribute("At")
		const age = if type(at) == "number" then math.clamp(now - at, 0, MAX_AGE) else 0

		const radius = node:GetAttribute("Radius")
		const pulse = node:GetAttribute("PulseAt")
		const path = node:GetAttribute("RagePath")

		const beam: SunflowerBeam = {
			Pos = pos + speed * age,
			Vel = speed,
			Radius = if type(radius) == "number" then radius else DEFAULT_RADIUS,
			Dark = node:GetAttribute("Dark") == true,
			PulseAt = if type(pulse) == "number" and pulse > 0 then pulse else nil,
			Path = if type(path) == "string" and path ~= "" then path else nil,
		}

		if index == good_index then
			good = beam
		else
			table.insert(others, beam)
		end
	end

	return good, others
end

const function path_position(path: string, time: number, y: number): Vector3?
	const parts = string.split(path, ";")
	const start = tonumber(parts[1])
	if not start then
		return nil
	end

	local last_x, last_z, last_time: number?

	for i = 2, #parts do
		const values = string.split(parts[i], ",")
		const x, z, at = tonumber(values[1]), tonumber(values[2]), tonumber(values[3])
		if not x or not z or not at then
			return nil
		end

		if last_x and last_z and last_time and start + at >= time then
			const alpha = if at > last_time then math.clamp((time - start - last_time) / (at - last_time), 0, 1) else 1
			return Vector3.new(last_x + (x - last_x) * alpha, y, last_z + (z - last_z) * alpha)
		end

		last_x, last_z, last_time = x, z, at
	end

	return if last_x and last_z then Vector3.new(last_x, y, last_z) else nil
end

const function is_dangerous(beam: SunflowerBeam, now: number): boolean
	if not beam.Dark then
		return true
	end

	const pulse = beam.PulseAt
	return pulse ~= nil and pulse - now <= PULSE_WARNING and now - pulse <= PULSE_LENGTH
end

const function FillZones(zones: Types.AvoidMap, beams: { SunflowerBeam }, now: number, y: number)
	for _, beam in beams do
		if not is_dangerous(beam, now) then
			continue
		end

		const radius = beam.Radius + MARGIN
		zones[Vector3.new(beam.Pos.X, y, beam.Pos.Z)] = radius

		const path = beam.Path
		const ahead = (if path then path_position(path, now + LOOK_AHEAD, y) else nil)
			or beam.Pos + beam.Vel * LOOK_AHEAD
		zones[Vector3.new(ahead.X, y, ahead.Z)] = radius
	end
end

const function StandRange(beam: SunflowerBeam): number
	return math.max(MIN_RANGE, beam.Radius - MARGIN)
end

return {
	Read = Read,
	FillZones = FillZones,
	StandRange = StandRange,
}
