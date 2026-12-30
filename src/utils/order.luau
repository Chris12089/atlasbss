export type Item = {
	read Name: string,
	read Title: string,
}

export type Order = {
	read Items: { Item },
	read Default: string,
	read Parse: (value: string) -> { string },
}

return function(items: { Item }): Order
	const names: { string } = {}
	for _, data in items do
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
		Items = items,
		Default = table.concat(names, ","),
		Parse = Parse,
	}
end
