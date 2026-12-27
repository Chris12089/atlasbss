export type MobKind = "Ladybug" | "Rhino Beetle" | "Spider" | "Mantis" | "Scorpion" | "Werewolf"

export type Zone = {
	read Position: Vector3,
	read Radius: number,
}

const RADII: { [MobKind]: number } = {
	Ladybug = 20,
	["Rhino Beetle"] = 20,
	Spider = 24,
	Mantis = 24,
	Scorpion = 23,
	Werewolf = 23,
}

const function Kind(name: string?): MobKind?
	if type(name) ~= "string" then
		return nil
	end

	const lower = string.lower(name)
	if string.find(lower, "ladybug", 1, true) then
		return "Ladybug"
	elseif string.find(lower, "rhino", 1, true) then
		return "Rhino Beetle"
	elseif string.find(lower, "mantis", 1, true) then
		return "Mantis"
	elseif string.find(lower, "scorpion", 1, true) then
		return "Scorpion"
	elseif string.match(lower, "^spider%s*%(") or lower == "spider" then
		return "Spider"
	elseif string.match(lower, "^werewolf%s*%(") or lower == "werewolf" then
		return "Werewolf"
	end

	return nil
end

const function Radius(kind: MobKind, attack_radius: number?): number
	if type(attack_radius) == "number" and attack_radius > 0 and attack_radius < math.huge then
		return math.clamp(attack_radius + 10, 15, 60)
	end
	return RADII[kind]
end

const function Targets(value: Instance?, player: Player, character: Model?): boolean
	if not value then
		return false
	end
	if value == player or value == character or value == player.Character then
		return true
	end

	if character then
		local parent = value.Parent
		for _ = 1, 8 do
			if not parent then
				break
			elseif parent == character then
				return true
			end
			parent = parent.Parent
		end
	end

	return false
end

const function Relevant(
	position: Vector3,
	field: string?,
	mob_field: string?,
	player: Vector3?,
	radius: number
): boolean
	if field and mob_field == field then
		return true
	end
	if not player then
		return false
	end

	const dx, dy, dz = position.X - player.X, position.Y - player.Y, position.Z - player.Z
	const limit = radius + 30
	return math.abs(dy) <= 25 and dx * dx + dz * dz <= limit * limit
end

const function inside(start: Vector3, zone: Zone, margin: number): boolean
	const dx, dy, dz = start.X - zone.Position.X, start.Y - zone.Position.Y, start.Z - zone.Position.Z
	const limit = zone.Radius + margin
	return dx * dx + dy * dy + dz * dz <= limit * limit
end

const function safe(start: Vector3, target: Vector3, zones: { Zone }): boolean
	const dx, dy, dz = target.X - start.X, target.Y - start.Y, target.Z - start.Z
	const length = dx * dx + dy * dy + dz * dz
	if length == 0 then
		return false
	end

	for _, zone in zones do
		if inside(target, zone, 4) then
			return false
		end

		const ox, oy, oz = zone.Position.X - start.X, zone.Position.Y - start.Y, zone.Position.Z - start.Z
		const radius = zone.Radius + 4
		const start_inside = ox * ox + oy * oy + oz * oz <= radius * radius
		local scale = (ox * dx + oy * dy + oz * dz) / length

		if start_inside then
			if scale > 0 then
				return false
			end
		else
			scale = math.clamp(scale, 0, 1)
			const rx, ry, rz = ox - dx * scale, oy - dy * scale, oz - dz * scale
			if rx * rx + ry * ry + rz * rz < radius * radius then
				return false
			end
		end
	end

	return true
end

const function Escape(start: Vector3, field: Vector3, size: Vector3, zones: { Zone }): Vector3?
	local danger = false
	local largest = 0
	for _, zone in zones do
		largest = math.max(largest, zone.Radius)
		if inside(start, zone, 4) then
			danger = true
		end
	end
	if not danger then
		return nil
	end

	const half_x, half_z = size.X * 0.5, size.Z * 0.5
	if half_x <= 0 or half_z <= 0 then
		return nil
	end
	const margin_x, margin_z = math.min(3, half_x * 0.5), math.min(3, half_z * 0.5)
	const min_x, max_x = field.X - half_x + margin_x, field.X + half_x - margin_x
	const min_z, max_z = field.Z - half_z + margin_z, field.Z + half_z - margin_z
	local best: Vector3?
	local best_distance = math.huge

	const function consider(x: number, z: number)
		const target = Vector3.new(math.clamp(x, min_x, max_x), start.Y, math.clamp(z, min_z, max_z))
		const dx, dz = target.X - start.X, target.Z - start.Z
		const distance = dx * dx + dz * dz
		if distance < best_distance and safe(start, target, zones) then
			best = target
			best_distance = distance
		end
	end

	for _, distance in { largest + 8, largest + 18, math.max(half_x, half_z) * 2 } do
		for i = 0, 15 do
			const angle = i * math.pi / 8
			consider(start.X + math.cos(angle) * distance, start.Z + math.sin(angle) * distance)
		end
	end

	consider(field.X, field.Z)
	consider(min_x, min_z)
	consider(min_x, max_z)
	consider(max_x, min_z)
	consider(max_x, max_z)

	return best
end

return {
	Kind = Kind,
	Radius = Radius,
	Targets = Targets,
	Relevant = Relevant,
	Escape = Escape,
}
