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

if not uptime or not server_uptime or not session_honey or not honey_per_hour then
	return false
end

const honey = Player.CoreStats.Honey
const server_time = workspace.ServerTime

local honey_start = honey.Value
local start = os.clock()

Tasks.Add("home", function()
	while true do
		const elapsed = os.clock() - start
		const gained = honey.Value - honey_start

		uptime(`Uptime: {FormatTime(elapsed)}`)
		server_uptime(`Server Uptime: {FormatTime(server_time.Value)}`)
		session_honey(`Session Honey: {FormatNum(gained)}`)
		honey_per_hour(`Honey Per Hour: {FormatNum(gained / math.max(elapsed, 1) * 3600)}`)
		task.wait(1)
	end
end)

OnChange("reset_stats", function()
	start = os.clock()
	honey_start = honey.Value
end)

return true
