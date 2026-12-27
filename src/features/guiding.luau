type Config = {
	read guiding: boolean?,
	read guidingfieldsbl: { [string]: boolean? }?,
}

export type Star = { Field: string?, Position: Vector3? }

const function Field(
	config: Config,
	stars: { [any]: Star? },
	available: { [string]: boolean? }?,
	current: string?,
	position: Vector3?
): string?
	if not config.guiding then
		return nil
	end
	local best: string?
	local distance = math.huge
	for _, star in stars do
		if not star then
			continue
		end
		const field = star.Field
		if
			not field
			or (available and not available[field])
			or (config.guidingfieldsbl and config.guidingfieldsbl[field])
		then
			continue
		end
		if field == current then
			return field
		end
		local d = 0
		if position and star.Position then
			const dx = star.Position.X - position.X
			const dz = star.Position.Z - position.Z
			d = dx * dx + dz * dz
		end
		if not best or d < distance then
			best, distance = field, d
		end
	end
	return best
end

return { Field = Field }
