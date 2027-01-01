const Config = require("@s/core/config")
const Activity = require("@s/features/activity_clock")
const Session = require("@s/features/session").State
const FormatTime = require("@s/utils/format").FormatTime

const labels: { [string]: string } = {
	farming = "Farming",
	converting = "Converting",
	traveling = "Traveling",
	other = "Other tasks",
	idle = "Idle",
}

return function(now: number)
	const elapsed = now - Session.Start
	for key, label in labels do
		const update = Config.GetUpdateEvent(`time_{key}`)
		if update then
			const seconds = Activity.Seconds(key, now)
			const percent = if elapsed > 0 then math.round(seconds * 100 / elapsed) else 0
			update(`{label}: {FormatTime(seconds)} ({percent}%)`)
		end
	end
end
