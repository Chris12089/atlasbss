export type Config = {
	read field: string?,
	read field2: string?,
	read field3: string?,
	read multi_field: boolean?,
	read field_switch_interval: number?,
}

export type Available = { [string]: boolean? }

const DEFAULT_INTERVAL = 10

const function fields(config: Config, available: Available?): { string }
	const result = {}
	const seen: { [string]: boolean? } = {}
	const names = if config.multi_field then { config.field, config.field2, config.field3 } else { config.field }

	for _, name in names do
		if
			type(name) == "string"
			and name ~= ""
			and name ~= "None"
			and not seen[name]
			and (not available or available[name])
		then
			seen[name] = true
			table.insert(result, name)
		end
	end

	return result
end

const function interval(config: Config): number
	const value = config.field_switch_interval
	if type(value) == "number" and value == value and value > 0 and value < math.huge then
		return math.clamp(value, 1, 60)
	end
	return DEFAULT_INTERVAL
end

const function New()
	local signature: string?
	local current = 1
	local last: number?

	const function Reset()
		signature = nil
		current = 1
		last = nil
	end

	const function Get(config: Config, available: Available?, now: number): string?
		const names = fields(config, available)
		if #names == 0 then
			Reset()
			return nil
		end

		const minutes = interval(config)
		const key = table.concat(names, "|") .. `:{minutes}`
		if signature ~= key or not last or now < last then
			Reset()
			signature = key
			last = now
		end

		if #names > 1 and now - (last or now) >= minutes * 60 then
			current = current % #names + 1
			last = now
		end

		return names[current] or names[1]
	end

	return {
		Get = Get,
		Reset = Reset,
	}
end

return {
	Fields = fields,
	Interval = interval,
	New = New,
}
