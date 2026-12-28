const Types = require("@s/types")
const State = require("@s/state")
const StateConfig = require("@s/core/config").State

const Tasks = require("@s/core/tasks")
const Title = require("@s/build_title")
const Menu = require("@s/integrations/dashboard/menu")

const Integrations = require("@s/integrations")
const HttpRequest = Integrations.Req
const GetUrl = Integrations.GetUrl

const Services = require("@s/services")
const Player = Services.LocalPlayer
const HttpService = Services.HttpService

const RETRY_SECONDS = 15
const MAX_RETRY_SECONDS = 300
const REFRESH_SECONDS = 30

-- Only the player can fix these, everything else can go away on its own
const PROBLEMS: { [number]: string? } = {
	[401] = "The API key is wrong. Copy it again from the dashboard.",
	[403] = "This account can't be added. Your dashboard may be full.",
}

local socket: typeof(WebSocket.connect(nil :: any))?
local current_key = ""
local started = false
local told_problem = false

const function send(message: { [string]: unknown })
	const ok, err = pcall(function()
		if socket then
			socket:Send(HttpService:JSONEncode(message))
		end
	end)

	if not ok then
		const console = assert(State.Console)
		console.Error("Failed to send to dashboard:", err)
	end
end

const function send_menu()
	const message = Menu.Describe()
	message.type = "settings"
	message.version = Title
	send(message)
end

const function send_changes()
	if Menu.HasNewChoices() then
		send_menu()
		return
	end

	const values = Menu.TakeChanges()
	if next(values) then
		send({ type = "settings_changed", values = values })
	end
end

const function on_message(text: string)
	-- stylua: ignore start
	if not State.Active then return end

	const ok, command = pcall(HttpService.JSONDecode, HttpService, text)
	if not ok or type(command) ~= "table" or type(command.data) ~= "table" then return end
	-- stylua: ignore end

	const data = command.data
	local status, message

	if command.type == "set_setting" then
		status, message = Menu.Set(data.id, data.value)
	elseif command.type == "press_button" then
		status, message = Menu.Press(data.id)
	else
		status, message = "error", "This version of Atlas does not support that"
	end

	-- Before the reply, so that the dashboard already has the new values when it gets it
	send_changes()
	send({ command_id = command.id, status = status, message = message })
end

const function connect(): boolean
	const console = assert(State.Console)

	-- The dashboard only shows accounts that were added to it
	const account, status = HttpRequest({
		Method = "POST",
		Url = GetUrl("accounts", "dashboard_api"),
		Headers = {
			["Content-Type"] = "application/json",
			["X-API-Key"] = current_key,
		},
		Body = HttpService:JSONEncode({
			roblox_account_id = tostring(Player.UserId),
			roblox_account_name = Player.Name,
		}),
	}, "Failed to add account to dashboard:")

	if not account then
		const problem = if status then PROBLEMS[status] else nil

		if problem and not told_problem then
			const notify = assert(State.Notify)
			notify("Dashboard", problem, { Type = "error" })
			told_problem = true
		end
		return false
	end

	const path = `{Player.UserId}?api_key={HttpService:UrlEncode(current_key)}`
	const ok, result = pcall(WebSocket.connect, GetUrl(path, "dashboard_websocket"))

	if not ok then
		-- The error can have the url in it
		const err = string.gsub(tostring(result), "api_key=[^%s&]+", "api_key=?")
		console.Error("Failed to connect to dashboard:", err)
		return false
	end

	socket = result
	result.OnMessage:Connect(on_message)

	result.OnClose:Connect(function()
		if socket == result then
			socket = nil
		end
	end)

	console.Log("Connected to dashboard")
	told_problem = false
	return true
end

const function run()
	local delay = RETRY_SECONDS

	while true do
		if connect() then
			delay = RETRY_SECONDS
			send_menu()

			local seconds = 0
			while socket do
				task.wait(1)
				seconds += 1

				if Menu.HasChanges() or seconds % REFRESH_SECONDS == 0 then
					send_changes()
				end
			end

			const console = assert(State.Console)
			console.Warn("Connection to dashboard closed")
		end

		task.wait(delay)
		delay = math.min(delay * 2, MAX_RETRY_SECONDS)
	end
end

const function Close()
	Tasks.Cancel("dashboard")
	current_key = ""

	const old = socket
	socket = nil

	if old then
		pcall(old.Close, old)
	end
end

const function refresh()
	const key = if StateConfig.dashboard then string.match(StateConfig.dashboard_key, "^%s*(.-)%s*$") or "" else ""

	if key ~= current_key and State.Active then
		Close()
		current_key = key
		told_problem = false

		if key ~= "" then
			Tasks.Add("dashboard", run)
		end
	end
end

--- Connects or disconnects, depending on the config.
const function Connect()
	-- Deferred because loading a config can turn the dashboard off and on again
	if started then
		task.defer(refresh)
	end
end

const function Start(schema: Types.Schema, windows: Types.Schema)
	Menu.Load(schema, windows)
	started = true
	Connect()
end

return {
	Start = Start,
	Connect = Connect,
	Close = Close,
}
