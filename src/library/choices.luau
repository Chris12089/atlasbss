const Types = require("@s/types")

const function get_values(values: unknown, start_value: string?): { string }
	const seen: { [string]: boolean? } = {}
	const result = {}

	if type(values) == "table" then
		const is_array = #values > 0

		for key, value in values do
			const choice = if is_array then value else key
			if type(choice) == "string" and not seen[choice] then
				seen[choice] = true
				table.insert(result, choice)
			end
		end

		if not is_array then
			table.sort(result)
		end
	end

	if start_value and not seen[start_value] then
		table.insert(result, 1, start_value)
	end

	return result
end

--- The choices of a dropdown, in the order they are shown.
--- `refresh`: Gets them from `options.Values` even if the schema already has choices.
return function(values: unknown, options: Types.DropdownOptions?, refresh: boolean?): { string }
	const start = if options then options.Start else nil
	const choices = get_values(values, start)

	if options and options.Values and (refresh or #choices == (if start then 1 else 0)) then
		return get_values(options.Values(), start)
	end

	return choices
end
