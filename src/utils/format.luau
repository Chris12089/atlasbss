const suffixes = { "k", "M", "B", "T", "Qd", "Qn", "Sx", "Sp", "O", "N" }

const function FormatNum(num: number): string
	num = math.round(num)

	if num == 0 then
		return "0"
	end

	local magnitude = math.abs(num)
	if magnitude < 1000 then
		return tostring(num)
	end

	local i = 0
	while magnitude >= 1000 do
		i += 1
		magnitude /= 1000
	end

	const sign = if num < 0 then "-" else ""
	const truncated = math.floor(magnitude * 100) / 100
	return `{sign}{truncated}{suffixes[i] or "?"}`
end

const function FormatTime(seconds: number): string
	return string.format(
		"%02i:%02i:%02i",
		math.floor(seconds / 3600),
		math.floor(seconds / 60) % 60,
		math.floor(seconds) % 60
	)
end

return {
	FormatNum = FormatNum,
	FormatTime = FormatTime,
}
