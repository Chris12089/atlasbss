const suffixes = { "k", "M", "B", "T", "Qd", "Qn", "Sx", "Sp", "O", "N" }

const function FormatNum(num: number): string
	if num ~= num then
		return "NaN"
	elseif num == math.huge then
		return "∞"
	elseif num == -math.huge then
		return "-∞"
	end

	num = math.round(num)

	if num == 0 then
		return "0"
	end

	local magnitude = math.abs(num)
	if magnitude < 1000 then
		return tostring(num)
	end

	local i = 0
	while magnitude >= 1000 and i < #suffixes do
		i += 1
		magnitude /= 1000
	end

	const sign = if num < 0 then "-" else ""
	if magnitude >= 1000 then
		return `{sign}{string.format("%.2e", math.abs(num))}`
	end

	const truncated = math.floor(magnitude * 100) / 100
	return `{sign}{truncated}{suffixes[i]}`
end

const function FormatTime(seconds: number): string
	if seconds ~= seconds or seconds == math.huge or seconds == -math.huge then
		return "00:00:00"
	end

	seconds = math.max(0, math.floor(seconds))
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
