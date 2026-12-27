const function ParseTimeLeft(text: string): number
	const hours, minutes, seconds = text:match("^%s*(%d+)%s*:%s*(%d+)%s*:%s*(%d+)%s*$")
	if hours then
		return (tonumber(hours) or 0) * 3600 + (tonumber(minutes) or 0) * 60 + (tonumber(seconds) or 0)
	end

	const mins, secs = text:match("^%s*(%d+)%s*:%s*(%d+)%s*$")
	if mins then
		return (tonumber(mins) or 0) * 60 + (tonumber(secs) or 0)
	end

	local total = 0
	for value, unit in string.lower(text):gmatch("(%d+)%s*([dhms])") do
		const amount = tonumber(value) or 0
		if unit == "d" then
			total += amount * 86400
		elseif unit == "h" then
			total += amount * 3600
		elseif unit == "m" then
			total += amount * 60
		else
			total += amount
		end
	end

	return total
end

return {
	ParseTimeLeft = ParseTimeLeft,
}
