type Data = {
	Player: string,
	Uptime: string,
	Honey: string?,
	Pollen: string?,
	Capacity: string?,
	Field: string?,
	Timestamp: string,
	Icon: string,
	Test: boolean,
	Extra: { { name: string, value: string, inline: boolean } }?,
}

local function Build(data: Data)
	local fields = {
		{ name = "Player", value = data.Player, inline = false },
		{ name = "Uptime", value = data.Uptime, inline = true },
		{ name = "Honey", value = data.Honey or "Unavailable", inline = true },
		{ name = "Pollen", value = data.Pollen or "Unavailable", inline = true },
	}

	if data.Capacity then
		table.insert(fields, { name = "Capacity", value = data.Capacity, inline = true })
	end

	if data.Field and data.Field ~= "" then
		table.insert(fields, { name = "Field", value = data.Field, inline = true })
	end

	for _, field in ipairs(data.Extra or {}) do
		table.insert(fields, field)
	end

	return {
		username = "Atlas BSS",
		avatar_url = data.Icon,
		embeds = {
			{
				author = { name = "Atlas BSS", icon_url = data.Icon },
				title = if data.Test then "Webhook Test" else "Status Update",
				description = if data.Test then "This is a test notification." else "Atlas BSS is running.",
				color = 0xE5A93B,
				fields = fields,
				timestamp = data.Timestamp,
			},
		},
	}
end

local function Completed(previous: { string }?, current: { string }?): string?
	if not previous or not current or #current <= #previous then
		return nil
	end
	for i, name in ipairs(previous) do
		if current[i] ~= name then
			return nil
		end
	end
	local names = {}
	for i = #previous + 1, #current do
		local name = current[i]
		if type(name) ~= "string" or #name > 180 or name == "" or #names >= 5 then
			break
		end
		table.insert(names, name)
	end
	local remaining = #current - #previous - #names
	if remaining > 0 then
		table.insert(names, "+" .. remaining .. " more")
	end
	return table.concat(names, "\n")
end

return { Build = Build, Completed = Completed }
