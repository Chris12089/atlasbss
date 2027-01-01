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
const UserInputService = Services.UserInputService

const RETRY_SECONDS = 15
const MAX_RETRY_SECONDS = 300
const LABEL_SECONDS = 30

-- A message of more than 96 KB closes the connection, so anything that could be that large goes over HTTP
const MAX_MESSAGE_LENGTH = 64 * 1024

-- Only the player can fix these, everything else can go away on its own
const PROBLEMS: { [number]: string? } = {
	[401] = "The API key is wrong. Copy it again from the dashboard.",
	[403] = "This account can't be added. Your dashboard may be full.",
}

const PLATFORMS: { [string]: string? } = {
	OSX = "Mac",
	IOS = "iOS",
	UWP = "Windows",
}

type Reply = {
	command_id: unknown,
	status: string,
	message: string,
}

local socket: typeof(WebSocket.connect(nil :: any))?
local current_key = ""
local started = false
local told_problem = false

-- Answers to commands, which are sent after the changes that the commands made
const replies: { Reply } = {}

const function post(path: string, body: { [string]: unknown }, error_message: string): (string?, number?)
	return HttpRequest({
		Method = "POST",
		Url = GetUrl(path, "dashboard_api"),
		Headers = {
			["Content-Type"] = "application/json",
			["X-API-Key"] = current_key,
		},
		Body = HttpService:JSONEncode(body),
	}, error_message)
end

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

--- What the game runs on, to tell the devices of an account apart.
const function get_device(): { [string]: unknown }
	const ok, platform = pcall(function()
		return UserInputService:GetPlatform().Name
	end)

	const touch = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
	const name = if ok then platform elseif touch then "Mobile" else "PC"

	return {
		name = PLATFORMS[name] or name,
		mobile = if ok then name == "Android" or name == "IOS" else touch,
	}
end

const function send_menu(): boolean
	const message = Menu.Describe()
	message.version = Title
	message.device = get_device()

	const path = `client-settings?roblox_account_id={Player.UserId}`
	return post(path, message, "Failed to send settings to dashboard:") ~= nil
end

const function send_changes(): boolean
	const changes = Menu.TakeChanges()
	if not changes then
		return true
	end

	changes.type = "settings_changed"
	const json = HttpService:JSONEncode(changes)
	return if #json > MAX_MESSAGE_LENGTH then send_menu() else send(json)
end

const function send_replies(): boolean
	while #replies > 0 do
		-- stylua: ignore
		if not send(HttpService:JSONEncode(table.remove(replies, 1))) then return false end
	end
	return true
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
	elseif command.type == "set_settings" then
		status, message = Menu.SetMany(data.values)
	elseif command.type == "press_button" then
		status, message = Menu.Press(data.id)
	else
		status, message = "error", "This version of Atlas does not support that"
	end

	table.insert(replies, { command_id = command.id, status = status, message = message })
end

const function connect(): boolean
	const console = assert(State.Console)

	-- The dashboard only shows accounts that were added to it
	const account, status = post("accounts", {
		roblox_account_id = tostring(Player.UserId),
		roblox_account_name = Player.Name,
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
	table.clear(replies)
	result.OnMessage:Connect(on_message)

	result.OnClose:Connect(function()
		if socket == result then
			socket = nil
		end
	end)
	return true
end

const function disconnect()
	const old = socket
	socket = nil

	if old then
		pcall(old.Close, old)
	end
end

--- Tells the dashboard about every change, until that fails or the connection is lost.
const function keep_up_to_date()
	local seconds = 0

	while socket do
		seconds += task.wait(0.1)

		-- Labels like the timers change all the time, so they don't count as a change
		if #replies > 0 or seconds >= LABEL_SECONDS or seconds >= 1 and Menu.HasChanges() then
			-- The changes come first, so that the dashboard has them when it gets the answer
			if not (send_changes() and send_replies()) then
				return
			end
			seconds = 0
		end
	end
end

const function run()
	local delay = RETRY_SECONDS

	while true do
		if connect() and send_menu() then
			const console = assert(State.Console)
			console.Log("Connected to dashboard")

			delay = RETRY_SECONDS
			told_problem = false

			keep_up_to_date()
			console.Warn("Connection to dashboard closed")
		end

		disconnect()
		task.wait(delay)
		delay = math.min(delay * 2, MAX_RETRY_SECONDS)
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
