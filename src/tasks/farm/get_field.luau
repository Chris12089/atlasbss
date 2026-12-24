const FindField = require("@s/movement/field").Find

return function<K, V>(pos: Vector3, data: { Field: string? }, bucket: { [K]: V? }, id: K): string?
	if data.Field then
		return data.Field
	end

	const field = FindField(pos)

	if not field then
		if _G.dev then
			warn(`Failed to find field for {pos}`)
		end

		bucket[id] = nil
	end

	data.Field = field
	return field
end
