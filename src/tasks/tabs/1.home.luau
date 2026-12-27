const Snapshot = require("@s/features/session_stats")
const Player = require("@s/services").LocalPlayer
const Tasks = require("@s/core/tasks")

const Config = require("@s/core/config")
const GetUpdateEvent = Config.GetUpdateEvent
const OnChange = Config.OnChange

const format = require("@s/utils/format")
const FormatNum = format.FormatNum
const FormatTime = format.FormatTime

const uptime = GetUpdateEvent("uptime")
const server_uptime = GetUpdateEvent("server_uptime")
const session_honey = GetUpdateEvent("session_honey")
const honey_per_hour = GetUpdateEvent("honey_per_hour")
const honey_last_hour = GetUpdateEvent("honey_last_hour")

if not uptime or not server_uptime or not session_honey or not honey_per_hour or not honey_last_hour then
	return false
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

local honey_start = last_honey
local start = os.clock()

Tasks.Add("home", function()
	while true do
		const now = os.clock()
		const elapsed = now - start

		const current_honey = honey.Value
		const gained = current_honey - honey_start

		const delta = current_honey - last_honey
		last_honey = current_honey

		if delta > 0 then
			tail += 1
			history_time[tail] = now
			history_gain[tail] = delta
			last_hour_honey += delta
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

		Snapshot.Uptime = FormatTime(elapsed)
		Snapshot.Server = FormatTime(server_time.Value)
		Snapshot.Gain = FormatNum(gained)
		Snapshot.Rate = FormatNum(gained / math.max(elapsed, 1) * 3600)
		Snapshot.Hour = FormatNum(math.max(0, last_hour_honey))
		uptime("Uptime: " .. Snapshot.Uptime)
		server_uptime("Server Uptime: " .. Snapshot.Server)
		session_honey("Session Honey: " .. Snapshot.Gain)
		honey_per_hour("Honey Per Hour: " .. Snapshot.Rate)
		honey_last_hour("Honey Last Hour: " .. Snapshot.Hour)
		task.wait(1)
	end
end)

OnChange("reset_stats", function()
	start = os.clock()
	const current_honey = honey.Value
	honey_start = current_honey
	last_honey = current_honey
	last_hour_honey = 0

	table.clear(Snapshot)
	Snapshot.Uptime = FormatTime(0)
	table.clear(history_time)
	table.clear(history_gain)

	head = 1
	tail = 0
end)

return true
