const Session = require("@s/features/session")

const CATEGORIES: { [string]: string? } = {
	["Treat"] = "Treats",
	["Sunflower Seed"] = "Treats",
	["Strawberry"] = "Treats",
	["Pineapple"] = "Treats",
	["Blueberry"] = "Treats",
	["Bitterberry"] = "Treats",
	["Neonberry"] = "Treats",
	["Moon Charm"] = "Treats",

	["Gingerbread Bear"] = "Rares",
	["Tropical Drink"] = "Rares",
	["Marshmallow Bee"] = "Rares",
	["Super Smoothie"] = "Rares",
	["Purple Potion"] = "Rares",
	["Loaded Dice"] = "Rares",
	["Blue Extract"] = "Rares",
	["Red Extract"] = "Rares",
	["Atomic Treat"] = "Rares",
	["Star Treat"] = "Rares",
	["Magic Bean"] = "Rares",
	["Enzymes"] = "Rares",
	["Glitter"] = "Rares",
	["Glue"] = "Rares",
	["Oil"] = "Rares",

	["Soft Wax"] = "Waxes",
	["Hard Wax"] = "Waxes",
	["Caustic Wax"] = "Waxes",
	["Debug Wax"] = "Waxes",
	["Swirled Wax"] = "Waxes",
	["Turpentine"] = "Waxes",
}

const ORDER = {
	"Eggs",
	"Treats",
	"Waxes",
	"Rares",
	"Others",
}

const function get_category(name: string): string
	const category = CATEGORIES[name]
	if category then
		return category
	end

	if
		string.find(name, "Egg", 1, true)
		or string.find(name, "Jelly", 1, true) and not string.find(name, "Bean", 1, true)
	then
		return "Eggs"
	end

	return "Others"
end

return function(): string?
	const start = Session.State.Inventory
	const current = Session.GetInventory()

	const lists: { [string]: { string } } = {}
	const text: { string } = {}

	const function add(name: string, diff: number)
		if diff == 0 then
			return
		end

		const category = get_category(name)
		const list = lists[category] or {}
		lists[category] = list
		table.insert(list, `{name}: {diff}`)
	end

	for name, amount in current do
		add(name, amount - (start[name] or 0))
	end

	for name, amount in start do
		if not current[name] then
			add(name, -amount)
		end
	end

	for _, category in ORDER do
		const list = lists[category]

		if list then
			table.sort(list)
			table.insert(text, `{category}:\n{table.concat(list, "\n")}`)
		end
	end

	return if #text > 0 then table.concat(text, "\n\n") else nil
end
