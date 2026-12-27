const SPEED = 70
const FLOAT = 24
const MIN_DROP = 15
const MAX_DROP = 400
const MIN_DISTANCE = 35
const MAX_DISTANCE = 650
const HEIGHT_MARGIN = 10
const CLEARANCE = 5

-- Existing mesh nodes at the mountain-top launch area. The nearest start node
-- is considered separately so any clear, elevated location can also launch.
const LAUNCH_NODES = {
	973,
	3395,
	3396,
	3397,
	3398,
	3399,
	3400,
	3401,
	3402,
	3403,
	3404,
	3405,
	3406,
	3407,
	3415,
	3416,
	3417,
	3418,
	3419,
	3420,
}

const function HorizontalDistanceSquared(from: Vector3, to: Vector3): number
	const dx, dz = to.X - from.X, to.Z - from.Z
	return dx * dx + dz * dz
end

const function CanGlide(from: Vector3, to: Vector3): boolean
	const drop = from.Y - to.Y
	if drop < MIN_DROP or drop > MAX_DROP then
		return false
	end

	const distance = HorizontalDistanceSquared(from, to)
	if distance < MIN_DISTANCE * MIN_DISTANCE or distance > MAX_DISTANCE * MAX_DISTANCE then
		return false
	end

	-- The reference Glider travels 70 studs/s and descends 24 studs/s.
	-- Reserve height for opening it and for landing without a forced descent.
	return math.sqrt(distance) * FLOAT <= (drop - HEIGHT_MARGIN) * SPEED
end

const function FlightTime(from: Vector3, to: Vector3): number
	const distance = math.sqrt(HorizontalDistanceSquared(from, to))
	return math.clamp(distance / SPEED + 6, 6, 18)
end

const function IsActive(character: Model?): boolean
	if not character then
		return false
	end
	const model = character
	const ok, glider = pcall(function()
		return model:FindFirstChild("Glider")
	end)
	return ok and glider ~= nil
end

const function Available(character: Model?, cache: { EquippedParachute: string? }?): boolean
	return IsActive(character) or (cache ~= nil and cache.EquippedParachute == "Glider")
end

const function Clear(from: Vector3, to: Vector3, obstacle: (Vector3, Vector3) -> boolean): boolean
	const offset = Vector3.new(0, CLEARANCE, 0)
	return not obstacle(from + offset, to + offset)
end

return {
	CanGlide = CanGlide,
	FlightTime = FlightTime,
	HorizontalDistanceSquared = HorizontalDistanceSquared,
	IsActive = IsActive,
	Available = Available,
	Clear = Clear,
	LaunchNodes = LAUNCH_NODES,
}
