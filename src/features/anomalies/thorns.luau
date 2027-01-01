const Types = require("@s/types")

export type Bramble = {
	read ID: number,
	read Pos: Vector3,
	read Reach: number,
}

const MIN_REACH = 4
const MAX_REACH = 14
const BODY_MARGIN = 1

const PULSE_REACH = 8
const PULSE_WARNING = 1
const PULSE_LENGTH = 0.9

const FARM_WIDTH = 8
const WAVE_MARGIN = 2
const WAVE_LOOK_AHEAD = 1
const DEFAULT_WAVE_REACH = 8

const function clamp_reach(reach: number): number
	return math.clamp(reach, MIN_REACH, MAX_REACH)
end

const function add_zone(zones: Types.AvoidMap, pos: Vector3, y: number, radius: number)
	const key = Vector3.new(pos.X, y, pos.Z)
	zones[key] = math.max(zones[key] or 0, radius)
end

const function Read(folder: Instance): { Bramble }
	const brambles: { Bramble } = {}

	for _, model in folder:GetChildren() do
		const id = model:GetAttribute("BrambleID") or tonumber(string.match(model.Name, "^Bramble(%d+)$"))
		const top = model:FindFirstChild("Top")

		if type(id) ~= "number" or model:GetAttribute("State") ~= "Up" or not top or not top:IsA("BasePart") then
			continue
		end

		const center = top.Position
		local reach_sq = 0

		for _, part in model:GetChildren() do
			if part:IsA("BasePart") and part:GetAttribute("T") ~= nil then
				const pos = part.Position
				const dx, dz = pos.X - center.X, pos.Z - center.Z
				reach_sq = math.max(reach_sq, dx * dx + dz * dz)
			end
		end

		table.insert(brambles, { ID = id, Pos = center, Reach = clamp_reach(math.sqrt(reach_sq)) })
	end

	return brambles
end

const function FillBrambles(
	zones: Types.AvoidMap,
	brambles: { Bramble },
	pulse_at: number?,
	pulses: { [number]: number? },
	now: number,
	y: number
)
	const all = pulse_at ~= nil and pulse_at - now <= PULSE_WARNING and now - pulse_at <= PULSE_LENGTH

	for _, bramble in brambles do
		const pulse_end = pulses[bramble.ID]
		const pulsing = all or pulse_end ~= nil and pulse_end >= now
		add_zone(zones, bramble.Pos, y, bramble.Reach + if pulsing then PULSE_REACH else BODY_MARGIN)
	end
end

const function FillWaves(
	zones: Types.AvoidMap,
	waves: { [number]: Types.BrambleWave? },
	brambles: { Bramble },
	now: number,
	y: number
)
	for id, wave in waves do
		const flat = Vector3.new(wave.Dir.X, 0, wave.Dir.Z)
		const travelled = math.max(0, now - wave.Start) * wave.Speed

		if flat.Magnitude < 0.01 or travelled >= wave.Dist then
			waves[id] = nil
			continue
		end

		local radius = DEFAULT_WAVE_REACH
		for _, bramble in brambles do
			if bramble.ID == wave.Bramble then
				radius = bramble.Reach
			end
		end
		radius += WAVE_MARGIN

		const dir = flat.Unit
		const last = math.min(wave.Dist, travelled + wave.Speed * WAVE_LOOK_AHEAD)
		const steps = math.ceil((last - travelled) / radius)

		for i = 0, steps do
			const pos = wave.From + dir * (travelled + (last - travelled) * i / math.max(1, steps))
			add_zone(zones, pos, y, radius)
		end
	end
end

const function Pick(brambles: { Bramble }, pos: Vector3, current: number?): Bramble?
	local nearest: Bramble?
	local nearest_dist = math.huge

	for _, bramble in brambles do
		if bramble.ID == current then
			return bramble
		end

		const dx, dz = bramble.Pos.X - pos.X, bramble.Pos.Z - pos.Z
		const dist = dx * dx + dz * dz

		if dist < nearest_dist then
			nearest, nearest_dist = bramble, dist
		end
	end

	return nearest
end

const function GetEdge(bramble: Bramble, pos: Vector3): Vector3
	const flat = Vector3.new(pos.X - bramble.Pos.X, 0, pos.Z - bramble.Pos.Z)
	const dir = if flat.Magnitude > 0.01 then flat.Unit else Vector3.new(1, 0, 0)
	const edge = bramble.Pos + dir * (bramble.Reach + PULSE_REACH + 1)
	return Vector3.new(edge.X, pos.Y, edge.Z)
end

const function StandRange(bramble: Bramble): number
	return bramble.Reach + PULSE_REACH + FARM_WIDTH
end

return {
	Read = Read,
	FillBrambles = FillBrambles,
	FillWaves = FillWaves,
	Pick = Pick,
	GetEdge = GetEdge,
	StandRange = StandRange,
}
