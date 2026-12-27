const function Positive(value: unknown): number?
	return if type(value) == "number" and value == value and value > 0 and value < math.huge then value else nil
end

const function Parse(text: unknown): number?
	if type(text) ~= "string" or text == "" then
		return nil
	end
	local clean = string.gsub(text, "<[^>]+>", "")
	clean = string.gsub(clean, ",", "")
	clean = string.gsub(clean, "%s+", " ")
	clean = string.gsub(clean, "^%s+", "")
	clean = string.gsub(clean, "%s+$", "")
	if string.find(clean, "%%", 1, true) then
		return nil
	end
	const lower = string.lower(clean)
	local number, suffix = string.match(clean, "^([%d,]+%.?%d*)%s*([kKmMbBtTqQ]?)%s*$")
	if not number and string.find(clean, "/", 1, true) then
		number, suffix = string.match(clean, "^([%d,]+%.?%d*)%s*([kKmMbBtTqQ]?)%s*/")
	end
	if not number and string.find(lower, "pollen", 1, true) then
		number, suffix = string.match(lower, "^pollen%s*[:=]?%s*([%d,]+%.?%d*)%s*([kmbtq]?)")
		if not number then
			number, suffix = string.match(lower, "([%d,]+%.?%d*)%s*([kmbtq]?)%s*pollen")
		end
	end
	if not number then
		return nil
	end
	local value = tonumber(number)
	if not value then
		return nil
	end
	const scale = if suffix then string.upper(suffix) else ""
	if scale == "K" then
		value *= 1000
	elseif scale == "M" then
		value *= 1000000
	elseif scale == "B" then
		value *= 1000000000
	elseif scale == "T" then
		value *= 1000000000000
	elseif scale == "Q" then
		value *= 1000000000000000
	end
	return if value == value and value >= 0 and value < math.huge then value else nil
end

const function Hive(current: unknown, reached: unknown): number?
	if type(current) == "number" and current == current and current >= 0 and current < math.huge then
		return current
	end
	return Positive(reached)
end

const function Same(amount: number, previous: number?, at: number, last: number?, window: number?): boolean
	return previous ~= nil
		and last ~= nil
		and at - last >= 0
		and at - last <= (window or 3)
		and math.abs(amount - previous) <= math.max(1, amount * 0.05)
end

return {
	Positive = Positive,
	Parse = Parse,
	Hive = Hive,
	Same = Same,
}
