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

return { Build = Build }
