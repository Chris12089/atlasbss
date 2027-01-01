const Config = require("@s/core/config")
const State = require("@s/state")
const Services = require("@s/services")
const Integrations = require("@s/integrations")
const Field = require("@s/movement/field")

const HttpService = Services.HttpService
const main = tostring(Services.LocalPlayer.UserId)
const settings = Config.State

local pending: string? = nil
local running = false
local following = false
local sent: string? = nil
local revision = 0

const function report(message: string)
	const notify = State.Notify
	if State.Active and notify then
		notify("Alt Accounts", message)
	end
end

const function targets(): { string }?
	const raw = Config.Values.alt_account_ids
	const ids: { string } = {}
	const seen: { [string]: boolean } = {}
	if type(raw) == "string" then
		for token in raw:gmatch("[^,%s]+") do
			if not token:match("^[1-9]%d*$") or token == main then
				report("Enter only your alts' numeric Roblox user IDs, without your main ID.")
				return nil
			end
			if not seen[token] then
				seen[token] = true
				table.insert(ids, token)
			end
		end
	end
	if #ids == 0 then
		report("Enter at least one alt Roblox user ID.")
		return nil
	end
	return ids
end

const function send(field: string?): boolean
	const ids = targets()
	if not ids then
		return false
	end
	if not settings.dashboard or not settings.dashboard_key or settings.dashboard_key == "" then
		report("Enable Dashboard and enter your API key under Webhook.")
		return false
	end

	const command = if field
		then { type = "farm_field", data = { field = field } }
		else { type = "follow_request", data = { account_id = main } }
	const body = Integrations.Req({
		Url = Integrations.GetUrl("websocket/send-client-command/multiple", "dashboard_api"),
		Method = "POST",
		Headers = {
			["Content-Type"] = "application/json",
			["X-API-Key"] = settings.dashboard_key,
		},
		Body = HttpService:JSONEncode({ roblox_account_ids = ids, command = command }),
	}, "Alt command failed")

	if not body then
		report("Command failed. Check your dashboard connection.")
		return false
	end
	const ok, results = pcall(HttpService.JSONDecode, HttpService, body)
	if not ok or type(results) ~= "table" or #results ~= #ids then
		report("Could not verify the response for every alt.")
		return false
	end

	local accepted = 0
	for _, result in ipairs(results) do
		if type(result) == "table" and result.status == "success" then
			accepted += 1
		end
	end
	if accepted < #ids or not field then
		report(`{accepted}/{#ids} commands accepted. Check your alts for confirmation.`)
	end
	return accepted == #ids
end

-- Serialize requests and keep only the latest field while a command is in flight.
const function sync(name: string)
	if not State.Active or Config.Values.alt_field_sync ~= true or not Field.FieldNames[name] then
		return
	end
	pending = name
	if running then
		return
	end
	running = true
	task.delay(0.5, function()
		while State.Active and Config.Values.alt_field_sync == true and pending do
			const field = pending
			pending = nil
			if sent ~= field then
				const version = revision
				const ok, success = pcall(send, field)
				if not ok then
					report("Unable to send field change.")
				end
				if version == revision then
					sent = if ok and success then field else nil
				end
				if pending then
					task.wait(0.5)
				end
			end
		end
		running = false
	end)
end

const function refresh()
	revision += 1
	pending, sent = nil, nil
	if Config.Values.alt_field_sync == true then
		sync((settings.autofarm and State.FarmingFieldName) or settings.field)
	end
end

Config.Subscribe("field", function(value)
	if not settings.autofarm and type(value) == "string" then
		sync(value)
	end
end)
Config.OnChange("alt_field_sync", refresh)
Config.OnChange("alt_account_ids", refresh)
Config.Subscribe("dashboard", refresh)
Config.Subscribe("dashboard_key", refresh)
Config.OnChange("alt_follow_main", function(_, _, loaded)
	if loaded or following or not State.Active then
		return
	end
	following = true
	task.spawn(function()
		const ok = pcall(send, nil)
		following = false
		if not ok then
			report("Unable to send follow request.")
		end
	end)
end)

return sync
