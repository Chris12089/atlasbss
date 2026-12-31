const Config = require("@s/core/config")
const State = require("@s/state")
const Session = require("@s/features/session").State
const FormatTime = require("@s/utils/format").FormatTime

const labels: { [string]: string } = {
	farming = "Farming",
	converting = "Converting",
	traveling = "Traveling",
	other = "Other tasks",
	idle = "Idle",
}

const function activity(): string
	if not Config.State.autofarm or State.Humanoid.Health <= 0 then
		return "idle"
	end
	const farm = State.Task2
	if farm then
		if farm.Name == "convert" then
			return "converting"
		elseif farm.Name == "move_to_field" then
			return "traveling"
		end
		return "farming"
	end

	const main = State.Task1
	if not main then
		return "idle"
	end
	return if main.Name == "set_field" then "farming" else "other"
end

const totals: { [string]: number? } = {}
local start = -1
local last = 0
local category = "idle"

return function(now: number)
	const current = activity()
	if start ~= Session.Start then
		table.clear(totals)
		start = Session.Start
		last = start
		category = current
	end

	-- Charge the actual interval to the previous sample, including delayed ticks.
	totals[category] = (totals[category] or 0) + math.max(0, now - last)
	category = current
	last = now

	const elapsed = now - start
	for key, label in labels do
		const update = Config.GetUpdateEvent(`time_{key}`)
		if update then
			const seconds = totals[key] or 0
			const percent = if elapsed > 0 then math.round(seconds * 100 / elapsed) else 0
			update(`{label}: {FormatTime(seconds)} ({percent}%)`)
		end
	end
end
