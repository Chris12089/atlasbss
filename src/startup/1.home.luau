const Player = require("@s/services").LocalPlayer
const Tasks = require("@s/core/tasks")

const Config = require("@s/core/config")
const GetUpdateEvent = Config.GetUpdateEvent
const OnChange = Config.OnChange

const Session = require("@s/features/session")
const SessionState = Session.State
const RefreshStats = require("@s/features/stats")
const Listeners = require("@s/core/listeners")

const format = require("@s/utils/format")
const FormatNum = format.FormatNum
const FormatTime = format.FormatTime

const uptime = GetUpdateEvent("uptime")
const server_uptime = GetUpdateEvent("server_uptime")
const total_honey = GetUpdateEvent("total_honey")
const session_honey = GetUpdateEvent("session_honey")
const honey_per_hour = GetUpdateEvent("honey_per_hour")
const honey_last_hour = GetUpdateEvent("honey_last_hour")

if
	not uptime
	or not server_uptime
	or not total_honey
	or not session_honey
	or not honey_per_hour
	or not honey_last_hour
then
	return nil
end

const honey = Player.CoreStats.Honey
const server_time = workspace.ServerTime

const HOUR_SECONDS = 3600
const history_time: { number } = {}
const history_gain: { number } = {}

local head = 1
local tail = 0

local last_hour_honey = 0
local last_honey = honey.Value
local spent = 0
local pending_gain = 0
Session.Reset()

-- Track separate changes even when earnings and spending occur in the same display interval.
Listeners.Add(
	"session_honey",
	honey.Changed:Connect(function(value)
		const delta = value - last_honey
		last_honey = value
		if delta < 0 then
			spent -= delta
		else
			pending_gain += delta
		end
	end)
)

Tasks.Add("home", function()
	while true do
		const now = os.clock()
		const elapsed = now - SessionState.Start

		const current_honey = honey.Value
		const delta = pending_gain
		pending_gain = 0

		if delta > 0 then
			tail += 1
			history_time[tail] = now
			history_gain[tail] = delta
			last_hour_honey += delta
			SessionState.Honey += delta
		end

		const cutoff = now - HOUR_SECONDS
		while head <= tail and history_time[head] <= cutoff do
			last_hour_honey -= history_gain[head]
			history_time[head] = nil
			history_gain[head] = nil
			head += 1
		end

		if head > tail then
			head = 1
			tail = 0
			last_hour_honey = 0
		end

		const honey = SessionState.Honey
		uptime(`Uptime: {FormatTime(elapsed)}`)
		server_uptime(`Server Uptime: {FormatTime(server_time.Value)}`)
		total_honey(`Total Honey: {FormatNum(current_honey)}`)
		session_honey(`Session Honey: {FormatNum(honey)}`)
		honey_per_hour(`Honey Per Hour: {FormatNum(honey / math.max(elapsed, 1) * 3600)}`)
		honey_last_hour(`Honey Last Hour: {FormatNum(math.max(0, last_hour_honey))}`)
		RefreshStats(elapsed, current_honey, honey, spent, last_hour_honey)
		task.wait(1)
	end
end)

const function reset_stats()
	Session.Reset()
	last_hour_honey = 0
	last_honey = honey.Value
	spent = 0
	pending_gain = 0

	table.clear(history_time)
	table.clear(history_gain)

	head = 1
	tail = 0
	RefreshStats(0, last_honey, 0, 0, 0)
end

OnChange("reset_stats", reset_stats)
OnChange("stats_reset", reset_stats)
return nil
