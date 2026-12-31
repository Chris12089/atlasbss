return function(pos: Vector3, origin: Vector3?, range: number?)
	if origin and range then
		const ox = pos.X - origin.X
		const oz = pos.Z - origin.Z
		const dist = ox * ox + oz * oz

		if dist > range * range then
			return false
		end
	end

	return true
end
