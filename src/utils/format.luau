const suffixes = { "k", "M", "B", "T", "Qd", "Qn", "Sx", "Sp", "O", "N" }

const function FormatNum(num: number): string
	num = math.round(num)

	if num == 0 then
		return "0"
	end

	const magnitude = math.abs(num)
	if magnitude < 1000 then
		return tostring(num)
	end

	local i = 1
	local scale = 1000
	while magnitude >= scale * 1000 do
		i += 1
		scale *= 1000
	end

	const sign = if num < 0 then "-" else ""
	-- Divide directly into hundredths so 1,150 displays as 1.15k.
	const truncated = math.floor(magnitude / (scale / 100)) / 100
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
