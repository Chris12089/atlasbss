const Types = require("@s/types")
const State = require("@s/state")

const Items = require("@s/listeners/state").Items
const Waves = Items.BrambleWave
const Pulses = Items.BramblePulse

type Bramble = {
	read ID: number,
	read Pos: Vector3,
	read Left: number, --pollen
}

const READ_INTERVAL = 0.2
const LOOK_AHEAD = 0.5 --seconds

--- They are 15x9, so each one is a row of circles
const OFFSETS = { -4, 0, 4 }
const BODY_RADIUS = 5.7

const PULSE_REACH = 8
--- Slower players stand further out
const DODGE_TIME = 0.2
const MIN_MARGIN = 1

const TARGET_RANGE = 24 --has to be wider than a pulse
--- The closest one is picked if they need about the same
const SIMILAR = 1.25
const MUCH_EASIER = 0.5

const MIN_WAVE_RADIUS = 6
const MAX_WAVE_RADIUS = 12

local brambles: { Bramble } = {}
local bodies: { Types.AnomalyZone } = {}

local last_folder: Instance?
local last_speed = 0
local next_read = 0
local target_id: number?

const function get_left(model: Instance): number
	const need = model:GetAttribute("Need")
	const meter = model:GetAttribute("Meter")

	if type(need) ~= "number" then
		return math.huge
	end
	return math.max(need - (if type(meter) == "number" then meter else 0), 0)
end

const function add_bramble(zones: { Types.AnomalyZone }, pos: Vector3, radius: number)
	for _, offset in OFFSETS do
		table.insert(zones, {
			X = pos.X + offset,
			Z = pos.Z,
			Radius = radius,
		})
	end
end

const function get_brambles(): ({ Bramble }, { Types.AnomalyZone })
	const folder = Items.Anomaly.BrambleAnomaly
	const speed = State.Humanoid.WalkSpeed
	const now = os.clock()

	if folder == last_folder and speed == last_speed and now < next_read then
		return brambles, bodies
	end

	last_folder = folder
	last_speed = speed
	next_read = now + READ_INTERVAL
	brambles, bodies = {}, {}

	const margin = math.clamp(PULSE_REACH - speed * DODGE_TIME, MIN_MARGIN, PULSE_REACH)

	for _, model in if folder then folder:GetChildren() else {} do
		const id = model:GetAttribute("BrambleID")
		const top = model:FindFirstChild("Top")

		if type(id) == "number" and top and top:IsA("BasePart") and model:GetAttribute("State") == "Up" then
			table.insert(brambles, { ID = id, Pos = top.Position, Left = get_left(model) })
			add_bramble(bodies, top.Position, BODY_RADIUS + margin)
		end
	end

	return brambles, bodies
end

const function add_pulses(zones: { Types.AnomalyZone }, now: number, seconds: number)
	const check_at = now + seconds

	for _, bramble in get_brambles() do
		const pulse = Pulses[bramble.ID]

		if pulse and check_at <= pulse.End and (seconds == 0 or check_at >= pulse.Hit) then
			add_bramble(zones, bramble.Pos, BODY_RADIUS + PULSE_REACH)
		end
	end
end

const function add_wave(zones: { Types.AnomalyZone }, wave: Types.BrambleWave, distance: number)
	table.insert(zones, {
		X = wave.From.X + wave.Dir.X * distance,
		Z = wave.From.Z + wave.Dir.Z * distance,
		Radius = wave.Radius,
	})
end

const function GetWaveRadius(id: number?, from: Vector3): number
	const folder = Items.Anomaly.BrambleAnomaly
	const model = if folder and id then folder:FindFirstChild(`Bramble{id}`) else nil
	local radius = MIN_WAVE_RADIUS

	for _, part in if model then model:GetChildren() else {} do
		if part:IsA("BasePart") and part:GetAttribute("T") ~= nil then
			const dx, dz = part.Position.X - from.X, part.Position.Z - from.Z
			radius = math.max(radius, math.sqrt(dx * dx + dz * dz) + 1)
		end
	end

	return math.min(radius, MAX_WAVE_RADIUS)
end

const function IsEnding(): boolean
	return #get_brambles() == 0
end

const function GetTarget(): (Vector3?, number?)
	const list = get_brambles()
	const start_pos = State.Root.Position

	local easiest = math.huge
	for _, bramble in list do
		easiest = math.min(easiest, bramble.Left)
	end

	local best: Bramble?
	local best_distance = math.huge

	for _, bramble in list do
		if bramble.ID == target_id and easiest >= bramble.Left * MUCH_EASIER then
			best = bramble
			break
		elseif bramble.Left > easiest * SIMILAR then
			continue
		end

		const dx, dz = bramble.Pos.X - start_pos.X, bramble.Pos.Z - start_pos.Z
		const distance = dx * dx + dz * dz

		if distance < best_distance then
			best, best_distance = bramble, distance
		end
	end

	target_id = if best then best.ID else nil

	if best then
		return best.Pos, TARGET_RANGE
	end
	return nil, nil
end

const function GetZones(): { Types.AnomalyZone }
	const now = workspace:GetServerTimeNow()
	const _brambles, static = get_brambles()
	const zones = table.clone(static)
	add_pulses(zones, now, 0)

	for id, wave in Waves do
		const start = math.max(now - wave.Start, 0) * wave.Speed

		if start >= wave.Dist then
			Waves[id] = nil
			continue
		end

		const length = math.min(wave.Speed * LOOK_AHEAD, wave.Dist - start)
		const steps = math.ceil(length / wave.Radius)

		for step = 0, steps do
			add_wave(zones, wave, start + length * step / steps)
		end
	end

	return zones
end

const function GetWalk(walk_time: number, walk_step: number): Types.AnomalyWalk
	const now = workspace:GetServerTimeNow()
	const _brambles, static = get_brambles()
	const steps: { { Types.AnomalyZone } } = {}

	for seconds = 0, walk_time, walk_step do
		const zones: { Types.AnomalyZone } = {}
		add_pulses(zones, now, seconds)

		for _, wave in Waves do
			const distance = math.max(now + seconds - wave.Start, 0) * wave.Speed

			if distance < wave.Dist then
				add_wave(zones, wave, distance)
			end
		end

		table.insert(steps, zones)
	end

	return {
		Steps = steps,
		Static = static,
		Chasers = {},
	}
end

const hazards: Types.AnomalyHazards = {
	GetTarget = GetTarget,
	GetZones = GetZones,
	GetWalk = GetWalk,
}

return {
	Hazards = hazards,
	GetWaveRadius = GetWaveRadius,
	IsEnding = IsEnding,
}
