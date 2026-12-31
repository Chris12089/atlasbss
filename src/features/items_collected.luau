const Config = require("@s/core/config")
const Session = require("@s/features/session")
const FormatNum = require("@s/utils/format").FormatNum

const size = 5
const names: { string } = {}
const gains: { [string]: number? } = {}
local previous: { [string]: number } = {}
local start = -1
local page = 1

const function render()
	const pages = math.max(1, math.ceil(#names / size))
	const title = Config.GetUpdateEvent("items_page")
	if title then
		title(if #names == 0 then "No gains yet" else `Page {page} / {pages}`)
	end
	for i = 1, size do
		const name = names[(page - 1) * size + i]
		const update = Config.GetUpdateEvent(`item_gain_{i}`)
		if update then
			update(if name then `{name}: +{FormatNum(gains[name] or 0)}` else "")
		end
	end
end

Config.OnChange("items_previous", function()
	page = math.max(1, page - 1)
	render()
end)

Config.OnChange("items_next", function()
	if page * size < #names then
		page += 1
		render()
	end
end)

return function()
	local changed = false
	if start ~= Session.State.Start then
		start = Session.State.Start
		previous = Session.State.Inventory
		table.clear(names)
		table.clear(gains)
		page = 1
		changed = true
	end

	-- Count positive changes only. Missing entries in either snapshot mean zero.
	const inventory = Session.GetInventory()
	const count = #names
	for name, amount in inventory do
		const delta = amount - (previous[name] or 0)
		if delta > 0 then
			if not gains[name] then
				table.insert(names, name)
			end
			gains[name] = (gains[name] or 0) + delta
			changed = true
		end
	end
	previous = inventory

	if count ~= #names then
		table.sort(names)
	end
	if changed then
		render()
	end
end
