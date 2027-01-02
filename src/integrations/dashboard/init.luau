const Types = require("@s/types")
const Tasks = require("@s/core/tasks")

const State = require("@s/state")
const StateConfig = require("@s/core/config").State

const Api = require("@s/integrations/dashboard/api")
const Commands = require("@s/integrations/dashboard/commands")
const Menu = require("@s/integrations/dashboard/menu")
const GetUrl = require("@s/integrations").GetUrl

const Services = require("@s/services")
const Player = Services.LocalPlayer
const HttpService = Services.HttpService

const RETRY_SECONDS = 15
const MAX_RETRY_SECONDS = 300
const LABEL_SECONDS = 30

-- Over 96 KB closes the socket, so large messages use HTTP
const MAX_MESSAGE_LENGTH = 64 * 1024

-- Sent after the changes
const replies: { Types.DashboardReply } = {}

local socket: typeof(WebSocket.connect(nil :: any))?
local current_key = ""

const function send(json: string): boolean
	const ok, err = pcall(function()
		assert(socket, "not connected"):Send(json)
	end)

	if not ok then
		const console = assert(State.Console)
		console.Error("Failed to send to dashboard:", err)
	end

	return ok
end

const function send_changes(): boolean
	const changes = Menu.TakeChanges()
	if not changes then
		return true
	end

	const json = HttpService:JSONEncode(changes)

	if #json > MAX_MESSAGE_LENGTH then
		return Api.SendMenu(current_key, Menu.Describe())
	end

	return send(json)
end

const function send_replies(): boolean
	while #replies > 0 do
		if not send(HttpService:JSONEncode(table.remove(replies, 1))) then
			return false
		end
	end

	return true
end

const function connect(): (boolean, string?)
	const start = os.clock()
	const added, problem = Api.AddAccount(current_key)

	if not added then
		return false, problem
	end

	const path = `{Player.UserId}?api_key={HttpService:UrlEncode(current_key)}`
	const s, r = pcall(WebSocket.connect, GetUrl(path, "dashboard_websocket"))
	const console = assert(State.Console)

	if not s then
		const err = string.gsub(tostring(r), "api_key=[^%s&]+", "api_key=?")
		console.Error("Failed to connect to dashboard:", err)
		return false, nil
	end

	socket = r
	table.clear(replies)

	r.OnMessage:Connect(function(message)
		if not State.Active then
			return
		end

		-- stylua: ignore start
		const ok, content = pcall(HttpService.JSONDecode, HttpService, message)
		if not ok or type(content) ~= "table" or type(content.data) ~= "table" then return end
		-- stylua: ignore end

		const command = Commands[content.type]
		local result = {
			status = "error",
			message = "This version of Atlas does not support that",
		}

		if command then
			result = command(content.data)
		end

		table.insert(replies, {
			command_id = content.id,
			status = result.status,
			message = result.message,
		})
	end)

	r.OnClose:Connect(function()
		if socket == r then
			socket = nil
		end
	end)

	if not Api.SendMenu(current_key, Menu.Describe()) then
		return false, nil
	end

	console.Log("Connected to dashboard in", math.floor((os.clock() - start) * 100) / 100, "seconds")
	return true, nil
end

const function disconnect()
	const old = socket
	if old then
		socket = nil
		pcall(old.Close, old)
	end
end

const function send_updates()
	local seconds = 0

	while socket do
		seconds += task.wait(0.1)

		if #replies > 0 or seconds >= LABEL_SECONDS or seconds >= 1 and Menu.HasChanges() then
			-- stylua: ignore
			if not (send_changes() and send_replies()) then return end
			seconds = 0
		end
	end
end

const function run()
	local retry_seconds = RETRY_SECONDS
	local told_problem = false

	while true do
		const connected, problem = connect()

		if connected then
			retry_seconds = RETRY_SECONDS
			told_problem = false
			send_updates()

			const console = assert(State.Console)
			console.Warn("Connection to dashboard closed")
		elseif problem and not told_problem then
			const notify = assert(State.Notify)
			notify("Dashboard", problem, { Type = "error" })
			told_problem = true
		end

		disconnect()
		task.wait(retry_seconds)
		retry_seconds = math.min(retry_seconds * 2, MAX_RETRY_SECONDS)
	end
end

const function Close()
	Tasks.Cancel("dashboard")
	current_key = ""
	disconnect()
end

const function refresh()
	const key = if StateConfig.dashboard then string.match(StateConfig.dashboard_key, "^%s*(.-)%s*$") or "" else ""

	if key ~= current_key and State.Active then
		Close()
		current_key = key

		if key ~= "" then
			Tasks.Add("dashboard", run)
		end
	end
end

const function Connect()
	-- Wait for commands.luau to restore the settings
	task.defer(refresh)
end

return {
	Close = Close,
	Connect = Connect,
}
