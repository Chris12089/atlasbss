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

const FIELD_TTL = 45
const RECOVERY_DELAY = 30
const MAX_OUTSTANDING = 2
const RESYNC_INTERVAL = 5
const CACHE_TTL = 300
const DEBOUNCE = 0.5
const FOLLOW_INTERVAL = 5

type Job = {
	field: string?,
	id: string,
	created: number,
	ready: number,
	attempt: number,
	recovering: boolean,
	seconds: number,
	reconcile: boolean,
}

local pending: Job? = nil
local follow: Job? = nil
local latest: string? = nil
local running = false
local outstanding = 0
local cooldown = 0
local wake: () -> ()
local parked = false
local generation = 0
local next_follow = 0
local denied = false
local failures = 0
local pause_until = 0
local next_resync = 0
local last_error = ""
local last_notice = -math.huge
const sent: { [string]: string? } = {}
const valid_until: { [string]: number? } = {}
const accepted_at: { [string]: number? } = {}

const function label(id: string, value: string)
	const update = Config.GetUpdateEvent(id)
	if State.Active and update then
		update(value)
	end
end

const function status(field: string?, message: string)
	if field then
		label("alt_sync_status", "Sync: " .. message)
	else
		label("alt_follow_status", "Follow: " .. message)
	end
end

const function fail(field: string?, message: string)
	status(field, "Failed - " .. message)
	const now = os.clock()
	const notify = State.Notify
	if notify and State.Active and (message ~= last_error or now - last_notice >= 30) then
		last_error, last_notice = message, now
		notify("Alt Accounts", message)
	end
end

const function selection(): ({ string }, boolean)
	const raw = Config.Values.alt_account_ids
	const ids: { string } = {}
	const seen: { [string]: boolean } = {}
	local valid = true
	if type(raw) == "string" then
		for token in raw:gmatch("[^,%s]+") do
			if not token:match("^[1-9]%d*$") or #token > 20 or token == main then
				valid = false
			elseif not seen[token] then
				seen[token] = true
				table.insert(ids, token)
			end
		end
	end
	const suffix = if valid then "" else " (check IDs)"
	label("alt_selected", "Selected accounts: " .. tostring(#ids) .. suffix)
	return ids, valid
end

const function selection_key(ids: { string }, valid: boolean): string
	table.sort(ids)
	return tostring(valid) .. ":" .. table.concat(ids, ",")
end

local selected = selection_key(selection())

const function targets(field: string?): { string }?
	const ids, valid = selection()
	if denied then
		fail(field, "Update the Dashboard API key")
		return nil
	end
	if not valid then
		fail(field, "Check IDs and exclude your main")
		return nil
	end
	if #ids == 0 then
		fail(field, "Enter alt user IDs")
		return nil
	end
	if not settings.dashboard or not settings.dashboard_key or not settings.dashboard_key:match("%S") then
		fail(field, "Check Dashboard and API key")
		return nil
	end
	return ids
end

const function current(job: Job): boolean
	if job.field then
		return State.Active and pending == job
	end
	return State.Active and follow == job
end

-- Retry-After can be a delay in seconds or an HTTP date in GMT.
const months = { "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec" }
const function retry_after(headers: any): number?
	if type(headers) ~= "table" then
		return nil
	end
	for key, value in pairs(headers) do
		if type(key) == "string" and string.lower(key) == "retry-after" then
			const raw = tostring(value)
			const seconds = tonumber(raw)
			if seconds and seconds >= 0 and seconds < math.huge then
				return seconds
			end
			const d, m, y, h, min, sec = raw:match("(%d%d) (%a%a%a) (%d%d%d%d) (%d%d):(%d%d):(%d%d) GMT")
			const month = m and table.find(months, m)
			if month then
				const date = DateTime.fromUniversalTime(
					assert(tonumber(y)),
					month,
					assert(tonumber(d)),
					assert(tonumber(h)),
					assert(tonumber(min)),
					assert(tonumber(sec))
				)
				return math.max(0, date.UnixTimestamp - os.time())
			end
		end
	end
	return nil
end

-- Only update the label when the displayed second changes.
const function countdown(job: Job?, now: number)
	if not job then
		return
	end
	const ready = math.max(job.ready, cooldown, pause_until)
	if ready <= now then
		if job.seconds > 0 then
			job.seconds = 0
			status(job.field, "Queued")
		end
		return
	end
	if job.attempt == 0 and ready == job.ready then
		return
	end
	const seconds = math.ceil(ready - now)
	if seconds == job.seconds then
		return
	end
	job.seconds = seconds
	local title = "Recovery"
	if job.attempt == 0 then
		title = "Waiting"
	elseif not job.recovering then
		title = "Retry " .. tostring(job.attempt) .. "/" .. tostring(#RETRY)
	end
	status(job.field, title .. " in " .. tostring(seconds) .. "s")
end

const function enqueue(field: string?)
	const now = os.clock()
	const job: Job = {
		field = field,
		id = HttpService:GenerateGUID(false),
		created = now,
		ready = now,
		attempt = 0,
		recovering = false,
		seconds = 0,
		reconcile = false,
	}
	if field then
		job.ready = now + DEBOUNCE
		pending = job
		label("alt_pending", "Pending field: " .. field)
		status(field, "Queued")
	else
		follow = job
		status(nil, "Queued")
	end
	if now < cooldown then
		status(field, "Waiting for rate limit")
	end
	wake()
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

-- A late acceptance may have moved an alt back. Reassert only the current
-- destination and only for accounts exposed to the superseded command.
const function reconcile(job: Job, recipients: { string })
	const field = latest
	if not field or not job.field or job.field == field or Config.Values.alt_field_sync ~= true then
		return
	end
	local affected = false
	for _, account in ipairs(recipients) do
		if sent[account] == field then
			sent[account] = nil
			affected = true
		end
	end
	const newer = pending
	if newer and newer.attempt > 0 then
		newer.reconcile = true
	elseif affected and not newer then
		enqueue(field)
	end
end

const function post(job: Job, body: string, recipients: { string }): (number, string?)
	local done = false
	local code = 0
	local response: string? = nil
	const deadline = os.clock() + TIMEOUT
	const version = generation
	const command_id = job.id
	const key = settings.dashboard_key
	outstanding += 1
	task.spawn(function()
		const ok, result = pcall(request_fn, {
			Url = Integrations.GetUrl("websocket/send-client-command/multiple", "dashboard_api"),
			Method = "POST",
			Headers = {
				["Content-Type"] = "application/json",
				["X-API-Key"] = key,
			},
			Body = body,
			Timeout = TIMEOUT,
		})
		-- A timed-out request still occupies a slot until the transport returns.
		outstanding -= 1
		if ok and type(result) == "table" then
			code = tonumber(result.StatusCode) or 0
			response = result.Body
			if (code == 429 or code == 503) and key == settings.dashboard_key then
				const parsed, seconds = pcall(retry_after, result.Headers)
				if code == 429 or (parsed and seconds) then
					const fallback = RETRY[job.attempt] or RETRY[#RETRY]
					const delay = if parsed and seconds then math.max(seconds, 1) else fallback
					cooldown = math.max(cooldown, os.clock() + delay + math.random() * 0.5)
					label("alt_health", "Last API request: Rate limited")
				end
			end
		end
		done = true
		if State.Active and version == generation and code == 200 and not current(job) then
			if not check(code, response, command_id, #recipients) then
				reconcile(job, recipients)
			end
		end
		if State.Active and parked then
			wake()
		end
	end)

	while not done and current(job) and os.clock() < deadline do
		const now = os.clock()
		if job.field then
			countdown(follow, now)
		else
			countdown(pending, now)
		end
		task.wait(0.1)
	end
	if not done then
		return 408, nil
	end
	return code, response
end

const function health(code: number, problem: string?)
	local result = "Reachable"
	if denied then
		result = "Access denied"
	elseif os.clock() < cooldown then
		result = "Rate limited"
	elseif code == 0 or code == 408 then
		result = "No response"
	elseif code == 429 then
		result = "Rate limited"
	elseif code == 401 or code == 403 then
		result = "Access denied"
	elseif code >= 500 then
		result = "Server error"
	elseif problem then
		result = "Check response"
	end
	label("alt_health", "Last API request: " .. result)
end

const function finish(job: Job)
	if job.field then
		pending = nil
		label("alt_pending", "Pending field: --")
	else
		follow = nil
	end
end

-- After repeated transport failures, allow one probe for the still-active field.
const function recover(job: Job): boolean
	if not job.field or job.recovering or job.attempt < 2 then
		return false
	end
	job.recovering = true
	const now = os.clock()
	job.ready = math.max(now + RECOVERY_DELAY, cooldown)
	job.seconds = 0
	countdown(job, now)
	return true
end

const function attempt(job: Job)
	const field = job.field
	const ids = targets(field)
	if not ids then
		finish(job)
		return
	end

	const recipients: { string } = {}
	for _, account in ipairs(ids) do
		if not field or sent[account] ~= field or (valid_until[account] or 0) <= os.clock() then
			table.insert(recipients, account)
			if field then
				sent[account] = nil
			end
		end
	end
	if #recipients == 0 then
		status(field, "Already accepted - " .. tostring(field))
		finish(job)
		return
	end

	const id = job.id
	const command = if field
		then { command_id = id, type = "farm_field", data = { field = field } }
		else { command_id = id, type = "follow_request", data = { account_id = main } }
	const body = HttpService:JSONEncode({ roblox_account_ids = recipients, command = command })
	const title = field or "Follow Main Account"
	job.attempt += 1
	if job.recovering then
		status(field, "Recovering")
	elseif job.attempt > 1 then
		status(field, "Retry " .. tostring(job.attempt - 1) .. "/" .. tostring(#RETRY))
	else
		status(field, "Sending - " .. title)
	end
	const code, response = post(job, body, recipients)
	if not current(job) then
		return
	end
	const problem, transient = check(code, response, id, #recipients)
	if code == 401 or code == 403 then
		denied = true
	elseif code == 0 or code == 408 or (code >= 500 and code < 600) then
		failures += 1
		if failures >= 3 then
			pause_until = os.clock() + math.min(10 * (failures - 2), RECOVERY_DELAY)
		end
	elseif code == 200 then
		failures = 0
		pause_until = 0
	end
	health(code, problem)
	if not problem then
		if field and job.reconcile then
			finish(job)
			enqueue(field)
			return
		end
		if field then
			const stamp = os.time()
			for _, account in ipairs(recipients) do
				sent[account], accepted_at[account] = field, stamp
				valid_until[account] = os.clock() + CACHE_TTL
			end
			label("alt_sync_time", "Last field accepted: " .. os.date("%H:%M:%S", stamp))
		else
			next_follow = os.clock() + FOLLOW_INTERVAL
		end
		status(field, "Accepted - " .. title)
		finish(job)
		return
	end

	const delay = RETRY[job.attempt]
	if transient and not delay and recover(job) then
		return
	end
	if not transient or not delay or job.recovering then
		finish(job)
		fail(field, problem)
		return
	end
	const now = os.clock()
	job.ready = math.max(cooldown, now + delay + math.random() * 0.5)
	job.seconds = 0
	countdown(job, now)
end

-- Yield between attempts so a follow retry never monopolizes the field queue.
const function step()
	const now = os.clock()
	const field_job = pending
	const request_job = follow
	countdown(field_job, now)
	countdown(request_job, now)
	if request_job and now - request_job.created >= 90 then
		finish(request_job)
		fail(nil, "Follow request expired")
		return
	end
	if now < math.max(cooldown, pause_until) then
		task.wait(0.25)
		return
	end

	local job: Job? = nil
	if request_job and request_job.attempt == 0 then
		job = request_job
	elseif field_job and field_job.ready <= now then
		job = field_job
	elseif request_job and request_job.ready <= now then
		job = request_job
	end
	if not job then
		task.wait(0.2)
		return
	end
	if outstanding >= MAX_OUTSTANDING then
		-- Stop polling. The next transport completion wakes the worker.
		parked = true
		status(job.field, "Waiting for connection")
		return
	end

	-- Never replay an expired destination blindly, including after Retry-After.
	if job.field and (job.recovering or now - job.created >= FIELD_TTL) then
		const active = if settings.autofarm then State.FarmingFieldName else settings.field
		if Config.Values.alt_field_sync ~= true or latest ~= job.field or active ~= job.field then
			finish(job)
			status(job.field, "Waiting for field")
			return
		end
		if now - job.created >= FIELD_TTL then
			job.created = now
			job.id = HttpService:GenerateGUID(false)
		end
	end

	const ok = pcall(attempt, job)
	if not ok and current(job) then
		finish(job)
		fail(job.field, "Unable to send command")
	end
end

wake = function()
	parked = false
	if running then
		return
	end
	running = true
	task.delay(0.1, function()
		while State.Active and not parked and (follow or pending) do
			step()
		end
		running = false
	end)
end

const function sync(name: string, resolve_only: boolean?)
	if not State.Active or not Field.FieldNames[name] then
		return
	end
	if resolve_only and latest == name then
		-- A repeated route step should not restart a failed command.
		return
	end
	latest = name
	if Config.Values.alt_field_sync == true and (not pending or pending.field ~= name) then
		enqueue(name)
	end
end

const function refresh()
	pending = nil
	label("alt_pending", "Pending field: --")
	if Config.Values.alt_field_sync ~= true then
		label("alt_sync_status", "Sync: Disabled")
		return
	end
	const field = latest or (not settings.autofarm and settings.field)
	if field then
		sync(field)
	else
		label("alt_sync_status", "Sync: Waiting for field")
	end
end

const function reset()
	generation += 1
	table.clear(valid_until)
	table.clear(sent)
	table.clear(accepted_at)
	label("alt_sync_time", "Last field accepted: --")
	refresh()
end

const function cancel_follow()
	follow = nil
	status(nil, "Idle")
end

Config.Subscribe("field", function(value)
	if not settings.autofarm and type(value) == "string" then
		sync(value)
	end
end)
Config.Subscribe("autofarm", function()
	latest = nil
	refresh()
end)
Config.OnChange("alt_field_sync", reset)
Config.OnChange("alt_account_ids", function()
	const ids, valid = selection()
	const normalized = selection_key(ids, valid)
	if normalized == selected then
		return
	end
	selected = normalized
	generation += 1
	next_follow = 0
	cancel_follow()
	const keep: { [string]: boolean } = {}
	for _, account in ipairs(ids) do
		keep[account] = true
	end
	local stamp = 0
	for account, time in pairs(accepted_at) do
		if not keep[account] then
			sent[account], accepted_at[account], valid_until[account] = nil, nil, nil
		elseif time then
			stamp = math.max(stamp, time)
		end
	end
	const text = if stamp > 0 then os.date("%H:%M:%S", stamp) else "--"
	label("alt_sync_time", "Last field accepted: " .. text)
	refresh()
end)
const function dashboard_changed()
	label("alt_health", "Last API request: --")
	cancel_follow()
	reset()
end
Config.Subscribe("dashboard", dashboard_changed)
Config.Subscribe("dashboard_key", function()
	denied = false
	failures, pause_until = 0, 0
	dashboard_changed()
end)
Config.OnChange("alt_resync", function(_, _, loaded)
	if loaded or not State.Active or Config.Values.alt_field_sync ~= true or os.clock() < next_resync then
		return
	end
	next_resync = os.clock() + RESYNC_INTERVAL
	table.clear(sent)
	refresh()
end)
Config.OnChange("alt_follow_main", function(_, _, loaded)
	if not loaded and State.Active and not follow and os.clock() >= next_follow then
		enqueue(nil)
	end
end)

return sync
