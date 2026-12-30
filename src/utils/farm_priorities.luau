const Tasks = {
	{ Name = "showers", Title = "Showers" },
	{ Name = "precise", Title = "Precise" },
	{ Name = "dupedsmiley", Title = "Digital Smiley" },
	{ Name = "dupedbear", Title = "Digital Bear Morphs" },
	{ Name = "petals", Title = "Petals" },
	{ Name = "dupedtokens", Title = "Digital Duped Tokens" },
	{ Name = "coconuts", Title = "Coconuts" },
	{ Name = "lobs", Title = "Lobs" },
	{ Name = "tokenlink", Title = "Token Link" },
	{ Name = "prioritytoken", Title = "Priority Tokens" },
	{ Name = "sparkles", Title = "Sparkles" },
	{ Name = "clouds", Title = "Clouds" },
	{ Name = "blooms", Title = "Blooms" },
	{ Name = "fuzzbombs", Title = "Fuzz Bombs" },
	{ Name = "bubbles", Title = "Bubbles" },
	{ Name = "flames", Title = "Fires" },
	{ Name = "token", Title = "Other Tokens" },
	{ Name = "leaves", Title = "Leaves" },
	{ Name = "flower", Title = "Flowers" },
}

const names: { string } = {}
for _, data in Tasks do
	table.insert(names, data.Name)
end

const function Parse(value: string): { string }
	const order: { string } = {}

	for name in string.gmatch(value, "[^,]+") do
		if table.find(names, name) and not table.find(order, name) then
			table.insert(order, name)
		end
	end

	for i, name in names do
		if not table.find(order, name) then
			const previous = if i > 1 then table.find(order, names[i - 1]) else nil
			table.insert(order, (previous or 0) + 1, name)
		end
	end

	return order
end

return {
	Tasks = Tasks,
	Default = table.concat(names, ","),
	Parse = Parse,
}
