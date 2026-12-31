const Types = require("@s/types")
const Order = require("@s/tasks/order")

const titles: { [Types.TaskName]: string? } = {
	showers = "Showers",
	precise = "Precise",
	duped_smiley = "Digital Smiley",
	duped_bear = "Digital Bear Morphs",
	petals = "Petals",
	duped_tokens = "Digital Duped Tokens",
	coconuts = "Coconuts",
	lobs = "Lobs",
	token_link = "Token Link",
	prio_token = "Priority Tokens",
	clouds = "Clouds",
	blooms = "Blooms",
	fuzz_bombs = "Fuzz Bombs",
	bubbles = "Bubbles",
	flames = "Fires",
	token = "Other Tokens",
	leaves = "Leaves",
	flower = "Flowers",
}

const old_names: { [string]: string? } = {
	dupedsmiley = "duped_smiley",
	dupedbear = "duped_bear",
	dupedtokens = "duped_tokens",
	tokenlink = "token_link",
	prioritytoken = "prio_token",
	fuzzbombs = "fuzz_bombs",
}

const Tasks: { { read Name: string, read Title: string } } = {}
const names: { string } = {}

for _, name in Order.farm :: { Types.TaskName } do
	const title = titles[name]

	if title then
		table.insert(Tasks, { Name = name, Title = title })
		table.insert(names, name)
	end
end

const function Parse(value: string): { string }
	const order: { string } = {}

	for saved in string.gmatch(value, "[^,]+") do
		const name = old_names[saved] or saved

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
