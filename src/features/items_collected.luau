const Remotes = require("@s/remotes")
const Config = require("@s/core/config")
const Session = require("@s/features/session")
const FormatNum = require("@s/utils/format").FormatNum

const size = 5
const names: { string } = {}
const gains: { [string]: number? } = {}
local inventory: { [string]: number } = {}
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

const function add(name: string, delta: number)
	if not gains[name] then
		table.insert(names, name)
	end
	gains[name] = (gains[name] or 0) + delta
end

const function collect(): boolean
	local changed = false
	const seen = Session.State.ReceivedCursor
	if not seen then
		-- Older caches without receipt totals can only report net inventory increases.
		const current = Session.GetInventory()
		for name, amount in current do
			const delta = amount - (inventory[name] or 0)
			if delta > 0 then
				add(name, delta)
				changed = true
			end
		end
		inventory = current
		return changed
	end

	-- The game increments EggsReceived on Give, regardless of subsequent spending.
	-- Keep the highest count across cache refreshes so stale snapshots cannot replay gains.
	const received = Remotes.Cache().Totals.EggsReceived
	if not received then
		return false
	end
	for id, amount in received do
		const old = seen[id] or 0
		if amount > old then
			seen[id] = amount
			const egg = Remotes.EggTypes[id]
			if egg and not egg.Hidden and not egg.System and not egg.HideRow and not egg.PlanterTypeDef then
				if egg.DisplayName then
					add(egg.DisplayName, amount - old)
					changed = true
				end
			end
		end
	end
	return changed
end

return function()
	local changed = false
	if start ~= Session.State.Start then
		start = Session.State.Start
		inventory = Session.State.Inventory
		table.clear(names)
		table.clear(gains)
		page = 1
		changed = true
	end

	const count = #names
	if collect() or changed then
		if count ~= #names then
			table.sort(names)
		end
		render()
	end
end
