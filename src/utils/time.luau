const function ParseTimeLeft(text: string): number
	local total = 0
	const _, colons = text:gsub(":", "")

	if colons > 0 or text:find("s", 1, true) then
		local mins_str: string?
		local secs_str: string?

		if colons == 1 then
			mins_str, secs_str = text:match("(%d+):(%d+)")
		else
			secs_str = text:match("%d+")
		end

		-- stylua: ignore
		if mins_str then
			const mins = tonumber(mins_str)
			if mins then total += mins * 60 end
		end

		-- stylua: ignore
		if secs_str then
			const secs = tonumber(secs_str)
			if secs then total += secs end
		end
	end

	return total
end

return {
	ParseTimeLeft = ParseTimeLeft,
}
