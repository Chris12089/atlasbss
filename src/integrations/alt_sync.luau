const Config = require("@s/core/config")
const State = require("@s/state")
const Services = require("@s/services")
const Integrations = require("@s/integrations")
const Field = require("@s/movement/field")

const HttpService = Services.HttpService
const main = tostring(Services.LocalPlayer.UserId)
const settings = Config.State
const request_fn = request or http_request
const RETRY = { 2, 5, 10 }
const TIMEOUT = 12

local pending: string? = nil
local latest: string? = nil
local follow = false
local running = false
local sending_follow = false
local revision = 0
local last_error = ""
local last_notice = -math.huge
const sent: { [string]: string? } = {}

const function label(id: string, value: string)
	const update = Config.GetUpdateEvent(id)
	if State.Active and update then
		update(value)
	end
end

const function status(message: string)
	label("alt_sync_status", "Sync: " .. message)
end

const function fail(message: string)
	status("Failed - " .. message)
	const now = os.clock()
	const notify = State.Notify
	if notify and State.Active and (message ~= last_error or now - last_notice >= 30) then
		last_error, last_notice = message, now
		notify("Alt Accounts", message)
	end
end

const function targets(): { string }?
	const raw = Config.Values.alt_account_ids
	const ids: { string } = {}
	const seen: { [string]: boolean } = {}
	if type(raw) == "string" then
		for token in raw:gmatch("[^,%s]+") do
			if not token:match("^[1-9]%d*$") or #token > 20 or token == main then
				fail("Check IDs and exclude your main")
				return nil
			end
			if not seen[token] then
				seen[token] = true
				table.insert(ids, token)
			end
		end
	end
	if #ids == 0 then
		fail("Enter alt user IDs")
		return nil
	end
	if not settings.dashboard or not settings.dashboard_key or not settings.dashboard_key:match("%S") then
		fail("Check Dashboard and API key")
		return nil
	end
	return ids
end

-- Keep the HTTP status for retry decisions. Never log the API key or response body.
const function post(body: string): (number, string?)
	local done = false
	local code = 0
	local response: string? = nil
	const deadline = os.clock() + TIMEOUT
	task.spawn(function()
		const ok, result = pcall(request_fn, {
			Url = Integrations.GetUrl("websocket/send-client-command/multiple", "dashboard_api"),
			Method = "POST",
			Headers = {
				["Content-Type"] = "application/json",
				["X-API-Key"] = settings.dashboard_key,
			},
			Body = body,
			Timeout = TIMEOUT,
		})
		if ok and type(result) == "table" then
			code = tonumber(result.StatusCode) or 0
			response = result.Body
		end
		done = true
	end)

	-- Some clients ignore Timeout. Late completions only touch this attempt's locals.
	while not done and State.Active and os.clock() < deadline do
		task.wait(0.1)
	end
	if not done then
		return 408, nil
	end
	return code, response
end

const function check(code: number, body: string?, id: string, count: number): (string?, boolean)
	if code == 0 then
		return "Network error", true
	elseif code == 408 then
		return "Request timed out", true
	elseif code == 429 then
		return "Rate limited", true
	elseif code >= 500 and code < 600 then
		return "Server unavailable", true
	elseif code == 401 or code == 403 then
		return "Check API key and permissions", false
	elseif code ~= 200 or type(body) ~= "string" then
		return "Command rejected (HTTP " .. tostring(code) .. ")", false
	end

	const ok, results = pcall(HttpService.JSONDecode, HttpService, body)
	if not ok or type(results) ~= "table" or #results ~= count then
		return "Incomplete response", false
	end

	local accepted = 0
	for _, result in ipairs(results) do
		if type(result) ~= "table" then
			return "Invalid command response", false
		end
		const entry = result :: { [string]: unknown }
		if entry.command_id ~= id or type(entry.message) ~= "string" then
			return "Unverified command response", false
		end
		const outcome = entry.status
		if outcome == "success" then
			accepted += 1
		elseif outcome ~= "warning" and outcome ~= "error" then
			return "Unknown command status", false
		end
	end
	if accepted ~= count then
		return tostring(accepted) .. "/" .. tostring(count) .. " accepted", false
	end
	return nil, false
end

const function send(field: string?)
	const ids = targets()
	if not ids then
		return
	end

	-- Only skip recipients from fully verified batches. Result order is unspecified.
	const recipients: { string } = {}
	for _, account in ipairs(ids) do
		if not field or sent[account] ~= field then
			table.insert(recipients, account)
			sent[account] = nil
		end
	end
	if #recipients == 0 then
		status("Already accepted - " .. tostring(field))
		return
	end

	const version = revision
	const id = HttpService:GenerateGUID(false)
	const command = if field
		then { command_id = id, type = "farm_field", data = { field = field } }
		else { command_id = id, type = "follow_request", data = { account_id = main } }
	const body = HttpService:JSONEncode({ roblox_account_ids = recipients, command = command })
	const title = field or "Follow Main Account"

	const function current(): boolean
		return State.Active and version == revision and (not field or not pending or pending == field)
	end

	for attempt = 1, #RETRY + 1 do
		if not current() then
			return
		end
		status("Sending - " .. title)
		const code, response = post(body)
		if not current() then
			return
		end
		const problem, transient = check(code, response, id, #recipients)
		if not problem then
			if field then
				for _, account in ipairs(recipients) do
					sent[account] = field
				end
				label("alt_sync_time", "Last field accepted: " .. os.date("%H:%M:%S"))
			end
			status("Accepted - " .. title)
			return
		end

		const delay = RETRY[attempt]
		if not transient or not delay then
			fail(problem)
			return
		end
		status("Retrying in " .. tostring(delay) .. "s - " .. problem)
		const until_time = os.clock() + delay
		while current() and os.clock() < until_time do
			task.wait(0.2)
		end
	end
end

-- One worker for both commands. Collapse bursts to the latest destination.
const function schedule()
	if running then
		return
	end
	running = true
	task.delay(0.5, function()
		while State.Active and (follow or pending) do
			local field: string? = nil
			if follow then
				follow = false
			else
				field, pending = pending, nil
			end
			const version = revision
			sending_follow = field == nil
			const ok = pcall(send, field)
			sending_follow = false
			if version == revision and pending == field then
				pending = nil
			end
			if not ok then
				fail("Unable to send command")
			end
		end
		running = false
	end)
end

const function sync(name: string)
	if not State.Active or not Field.FieldNames[name] then
		return
	end
	latest = name
	if Config.Values.alt_field_sync == true then
		pending = name
		schedule()
	end
end

const function refresh()
	revision += 1
	pending, follow = nil, false
	if Config.Values.alt_field_sync == true then
		status("Waiting for field")
		sync(latest or (settings.autofarm and State.FarmingFieldName) or settings.field)
	else
		status("Disabled")
	end
end

const function reset()
	table.clear(sent)
	label("alt_sync_time", "Last field accepted: --")
	refresh()
end

Config.Subscribe("field", function(value)
	if not settings.autofarm and type(value) == "string" then
		sync(value)
	end
end)
Config.Subscribe("autofarm", function()
	latest = settings.field
	refresh()
end)
Config.OnChange("alt_field_sync", reset)
Config.OnChange("alt_account_ids", function()
	label("alt_sync_time", "Last field accepted: --")
	refresh()
end)
Config.Subscribe("dashboard", reset)
Config.Subscribe("dashboard_key", reset)
Config.OnChange("alt_resync", function(_, _, loaded)
	if not loaded and State.Active and Config.Values.alt_field_sync == true then
		table.clear(sent)
		refresh()
	end
end)
Config.OnChange("alt_follow_main", function(_, _, loaded)
	if not loaded and State.Active and not sending_follow then
		follow = true
		schedule()
	end
end)

return sync
