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
	const truncated = math.floor(magnitude / (scale / 100)) / 100
	return `{sign}{truncated}{suffixes[i] or "?"}`
end

const function FormatTime(seconds: number): string
	return string.format("%02i:%02i:%02i", seconds // 3600, (seconds // 60) % 60, math.floor(seconds) % 60)
end

const function FormatDuration(seconds: number): string
	seconds = math.floor(seconds)
	const days = seconds // 86400
	const hours = (seconds // 3600) % 24
	const minutes = (seconds // 60) % 60
	const secs = seconds % 60
	if days > 0 then
		return `{days}d {hours}h {minutes}m {secs}s`
	elseif hours > 0 then
		return `{hours}h {minutes}m {secs}s`
	elseif minutes > 0 then
		return `{minutes}m {secs}s`
	end
	return `{secs}s`
end

return {
	FormatNum = FormatNum,
	FormatTime = FormatTime,
	FormatDuration = FormatDuration,
}
