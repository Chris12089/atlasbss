const Config = require("@s/core/config")
const State = require("@s/state")
const FindField = require("@s/movement/field").Find
const CoreStats = require("@s/services").LocalPlayer.CoreStats
const Format = require("@s/utils/format")
const FormatNum = Format.FormatNum

const names: { [string]: string? } = {
	convert = "Converting honey",
	move_to_field = "Traveling to field",
	claim_quests = "Claiming quests",
	quests = "Completing quests",
	quests_priority = "Completing quests",
	planters = "Tending planters",
	sprouts = "Farming sprouts",
	puffshrooms = "Farming puffshrooms",
	sprinklers = "Placing sprinklers",
	toys = "Using toys",
	menus = "Handling menus",
}

const function activity(): string
	if not Config.State.autofarm then
		return "Off"
	end
	if State.Humanoid.Health <= 0 then
		return "Respawning"
	end

	const main, farm = State.Task1, State.Task2
	if farm and farm.Name == "convert" then
		return "Converting honey"
	end
	if State.Context.LootOnly then
		return "Collecting loot"
	end
	const label = if farm then names[farm.Name] else nil
	if label then
		return label
	end
	if main and main.Name ~= "set_field" then
		return names[main.Name] or (string.gsub(main.Name, "_", " "))
	end
	return if farm or main then "Farming" else "Idle"
end

const lines: { string } = {}
const function line(index: number, id: string, text: string)
	lines[index] = text
	const update = Config.GetUpdateEvent(id)
	if update then
		update(text)
	end
end

const function refresh(elapsed: number, balance: number, earned: number, spent: number, last_hour: number)
	const capacity = CoreStats.Capacity.Value
	const pollen = CoreStats.Pollen.Value
	const fraction = if capacity > 0 then math.clamp(pollen / capacity, 0, 1) else 0
	const percent = if capacity > 0 then `{math.floor(fraction * 100)}%` else "N/A"
	const field = FindField(State.Root.Position) or "Outside fields"

	line(1, "stats_activity", `Activity: {activity()}`)
	line(2, "stats_field", `Current Field: {field}`)
	line(3, "stats_backpack", `Backpack: {FormatNum(pollen)} / {FormatNum(capacity)} ({percent})`)
	line(4, "stats_uptime", `Uptime: {Format.FormatTime(elapsed)}`)
	line(5, "stats_balance", `Total Honey: {FormatNum(balance)}`)
	line(6, "stats_earned", `Session Honey: {FormatNum(earned)}`)
	line(7, "stats_spent", `Honey Spent: {FormatNum(spent)}`)
	line(8, "stats_rate", `Honey Per Hour: {FormatNum(earned / math.max(elapsed, 1) * 3600)}`)
	line(9, "stats_hour", `Honey Last Hour: {FormatNum(math.max(0, last_hour))}`)

	const fill = Config.GetUpdateEvent("stats_fill")
	if fill then
		fill(fraction)
	end
end

Config.OnChange("stats_copy", function()
	const notify = assert(State.Notify)
	if #lines == 0 then
		notify("Stats", "Waiting for session stats")
		return
	end

	local copied = false
	if setclipboard then
		copied = pcall(setclipboard, table.concat(lines, "\n"))
	end
	notify("Stats", if copied then "Session stats copied" else "Clipboard unavailable")
end)

return refresh
