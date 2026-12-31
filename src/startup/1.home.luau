const Player = require("@s/services").LocalPlayer
const Tasks = require("@s/core/tasks")

const Config = require("@s/core/config")
const GetUpdateEvent = Config.GetUpdateEvent
const OnChange = Config.OnChange

const Session = require("@s/listeners/state/session")

const format = require("@s/utils/format")
const FormatNum = format.FormatNum
const FormatTime = format.FormatTime

const uptime = GetUpdateEvent("uptime")
const server_uptime = GetUpdateEvent("server_uptime")
const session_honey = GetUpdateEvent("session_honey")
const honey_per_hour = GetUpdateEvent("honey_per_hour")
const honey_last_hour = GetUpdateEvent("honey_last_hour")

if not uptime or not server_uptime or not session_honey or not honey_per_hour or not honey_last_hour then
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

local session_gain = 0
local start = os.clock()
Session.Start = start
Session.Gain = 0

Tasks.Add("home", function()
	while true do
		const now = os.clock()
		const elapsed = now - start

		const current_honey = honey.Value
		const delta = current_honey - last_honey
		last_honey = current_honey

		if delta > 0 then
			tail += 1
			history_time[tail] = now
			history_gain[tail] = delta
			last_hour_honey += delta
			session_gain += delta
			Session.Gain = session_gain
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

		uptime(`Uptime: {FormatTime(elapsed)}`)
		server_uptime(`Server Uptime: {FormatTime(server_time.Value)}`)
		session_honey(`Session Honey: {FormatNum(session_gain)}`)
		honey_per_hour(`Honey Per Hour: {FormatNum(session_gain / math.max(elapsed, 1) * 3600)}`)
		honey_last_hour(`Honey Last Hour: {FormatNum(math.max(0, last_hour_honey))}`)
		task.wait(1)
	end
end)

OnChange("reset_stats", function()
	last_hour_honey = 0
	session_gain = 0

	start = os.clock()
	last_honey = honey.Value
	Session.Start = start
	Session.Gain = 0

	table.clear(history_time)
	table.clear(history_gain)

	head = 1
	tail = 0
end)
return nil
