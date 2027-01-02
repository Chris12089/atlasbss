const Types = require("@s/types")
const Order = require("@s/tasks/order")
const CreateOrder = require("@s/utils/order")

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

const items: { CreateOrder.Item } = {}

for _, name in Order.farm :: { Types.TaskName } do
	const title = titles[name]

	if title then
		table.insert(items, { Name = name, Title = title })
	end
end

return CreateOrder(items)
