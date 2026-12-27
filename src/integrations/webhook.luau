const Config = require("@s/core/config")
const Integrations = require("@s/integrations")
const Services = require("@s/services")
const State = require("@s/state")
const Tasks = require("@s/core/tasks")

const MAX_ENTRIES = 40
const MAX_FIELDS = 15
const MAX_FIELD = 1000
const MAX_MESSAGE = 400

export type Entry = { Category: string, Message: string, Time: number }

type ConfigValue = boolean | number | string | { [string]: boolean? }

const categories: { [string]: string } = {
	balloon = "webhook_balloon",
	nectars = "webhook_nectars",
	planters = "webhook_planters",
	items = "webhook_items",
	console = "webhook_console",
	quest = "webhook_quest_done",
	stickers = "webhook_stickers",
	beequips = "webhook_beequips",
	drives = "webhook_drives",
	dappershop = "webhook_dappershop",
	disconnect = "webhook_disconnect",
}

const titles: { [string]: string } = {
	balloon = "Balloon Pollen",
	nectars = "Nectars",
	planters = "Planters",
	items = "Items",
	console = "Console",
	quest = "Quests",
	stickers = "Stickers",
	beequips = "Beequips",
	drives = "Digital Bee Drives",
	dappershop = "Dapper Bear Shop",
	disconnect = "Disconnect",
}

const entries: { Entry } = {}
const stats: { [string]: number } = {}
local sending = false

const function clean(value: unknown): string
	if type(value) ~= "string" then
		return ""
	end
	local text = value:match("^%s*(.-)%s*$") or ""
	if #text > MAX_MESSAGE then
		text = string.sub(text, 1, MAX_MESSAGE - 3) .. "..."
	end
	return text
end

const function enabled(category: string): boolean
	const key = categories[category]
	return key ~= nil and Config.Values[key] == true
end

const function Record(category: string, message: unknown)
	if not Config.State.webhook or not enabled(category) then
		return
	end
	const text = clean(message)
	if text == "" then
		return
	end
	const now = os.clock()
	for i = #entries, math.max(1, #entries - 10), -1 do
		const entry = entries[i]
		if entry.Category == category and entry.Message == text and now - entry.Time < 2 then
			return
		end
	end
	if #entries >= MAX_ENTRIES then
		table.remove(entries, 1)
	end
	table.insert(entries, { Category = category, Message = text, Time = now })
end

const function Stat(key: string, amount: number?)
	if not Config.State.webhook or type(key) ~= "string" or key == "" then
		return
	end
	if amount ~= nil and (type(amount) ~= "number" or amount ~= amount or amount <= 0 or amount >= math.huge) then
		return
	end
	stats[key] = (stats[key] or 0) + (amount or 1)
end

const function Url(): string?
	const value = Config.State.webhook_url
	if type(value) ~= "string" then
		return nil
	end
	const url = value:match("^%s*(.-)%s*$") or ""
	if not string.match(url, "^https://%S+$") then
		return nil
	end
	return url
end

const function notify(message: string, kind: string?)
	if State.Notify then
		State.Notify("Webhook", message, { Type = kind or "warning" })
	else
		warn(message)
	end
end

const function field_value(messages: { string }): string
	local text = table.concat(messages, "\n")
	if #text > MAX_FIELD then
		text = string.sub(text, 1, MAX_FIELD - 3) .. "..."
	end
	return text
end

const function Payload(test: boolean?): { [string]: any }
	const fields = {}
	if not test then
		table.insert(fields, {
			name = "Status",
			value = `Autofarm: {if Config.State.autofarm then "On" else "Off"}\nField: {State.FieldName or "None"}`,
			inline = false,
		})
	end
	if not test then
		const grouped: { [string]: { string } } = {}
		for _, entry in entries do
			if enabled(entry.Category) then
				local messages = grouped[entry.Category]
				if not messages then
					messages = {}
					grouped[entry.Category] = messages
				end
				table.insert(messages, entry.Message)
			end
		end

		for _, category in
			{
				"balloon",
				"nectars",
				"planters",
				"items",
				"console",
				"quest",
				"stickers",
				"beequips",
				"drives",
				"dappershop",
				"disconnect",
			}
		do
			const messages = grouped[category]
			if messages and #fields < MAX_FIELDS then
				if #messages > 8 then
					local count = #messages
					for _ = 1, count - 8 do
						table.remove(messages, 1)
					end
				end
				table.insert(fields, { name = titles[category], value = field_value(messages), inline = false })
			end
		end

		local counters = {}
		for key, value in stats do
			table.insert(counters, key .. ": " .. tostring(value))
		end
		table.sort(counters)
		if #counters > 0 and #fields < MAX_FIELDS then
			table.insert(fields, { name = "Session Stats", value = field_value(counters), inline = false })
		end
	end

	const data: { [string]: any } = {
		username = "Atlas BSS",
		avatar_url = Integrations.GetUrl("icon.png"),
		allowed_mentions = { parse = {} },
		embeds = {
			{
				title = if test then "Atlas BSS Webhook Test" else "Atlas BSS Status",
				description = if test then "Webhook delivery is configured." else "Automated status update.",
				color = 0x08CCFF,
				fields = fields,
				footer = { text = "Atlas BSS" },
			},
		},
	}
	return data
end

const function send_url(url: string, payload: { [string]: any }): boolean
	const ok, body = pcall(function()
		return Services.HttpService:JSONEncode(payload)
	end)
	if not ok then
		return false
	end
	const _, status = Integrations.Req({
		Method = "POST",
		Url = url,
		Headers = { ["Content-Type"] = "application/json" },
		Body = body,
	}, "Failed to send webhook:")
	return type(status) == "number" and status >= 200 and status < 300
end

const function Send(test: boolean?): boolean
	if sending then
		return false
	end
	const url = Url()
	if not url then
		if test then
			notify("Enter a valid HTTPS webhook URL first.")
		end
		return false
	end
	if not test and not Config.State.webhook then
		return false
	end
	const snapshot = #entries
	sending = true
	const ok = send_url(url, Payload(test))
	sending = false
	if ok and not test then
		for _ = 1, snapshot do
			table.remove(entries, 1)
		end
	end
	if test then
		notify(if ok then "Test webhook sent." else "Webhook test failed.", if ok then "success" else "error")
	end
	return ok
end

const function Disconnect()
	if not Config.State.webhook or not enabled("disconnect") then
		return
	end
	Record("disconnect", "The Atlas WebSocket disconnected.")
	const url = Url()
	if not url or sending then
		return
	end
	const payload = Payload(false)
	local id: string? = Config.State.webhook_disconnect_id
	if type(id) == "string" then
		id = string.match(id, "^%s*(%d+)%s*$")
		if id and #id >= 17 and #id <= 20 then
			payload.content = `<@{id}>`
			payload.allowed_mentions = { users = { id } }
		end
	end
	sending = true
	const ok = send_url(url, payload)
	sending = false
	if ok then
		for i = #entries, 1, -1 do
			if entries[i].Category == "disconnect" then
				table.remove(entries, i)
			end
		end
	end
end

const function GraphTest(): boolean
	const value = Config.State.webhook_graph_url
	const url = if type(value) == "string" then value:match("^%s*(.-)%s*$") else nil
	if not url or not string.match(url, "^https://%S+$") then
		notify("Enter a valid HTTPS graph webhook URL first.")
		return false
	end
	const payload = Payload(true)
	payload.embeds[1].title = "Atlas BSS Graph Webhook Test"
	payload.embeds[1].description = "Graph webhook delivery is configured. Graph images are sent by the WebSocket."
	const ok = send_url(url, payload)
	notify(if ok then "Graph webhook test sent." else "Graph webhook test failed.", if ok then "success" else "error")
	return ok
end

const function Toggle()
	Tasks.Cancel("webhook")
	if not Config.State.webhook then
		return
	end
	Tasks.Add("webhook", function()
		while State.Active and Config.State.webhook do
			const interval = Config.State.webhook_interval
			task.wait((if type(interval) == "number" then math.clamp(interval, 1, 60) else 5) * 60)
			if State.Active and Config.State.webhook then
				Send()
			end
		end
	end)
end

return {
	Record = Record,
	Stat = Stat,
	Send = Send,
	Disconnect = Disconnect,
	GraphTest = GraphTest,
	Toggle = Toggle,
	Payload = Payload,
	Url = Url,
}
