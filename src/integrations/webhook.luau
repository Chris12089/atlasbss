const State = require("@s/state")
const StateConfig = require("@s/core/config").State
const Tasks = require("@s/core/tasks")
const Services = require("@s/services")
const HttpService = Services.HttpService
const Player = Services.LocalPlayer

const Transport = require("@s/integrations/webhook_transport")
const Payload = require("@s/integrations/webhook_payload")
const GetUrl = require("@s/integrations").GetUrl
const Format = require("@s/utils/format")

const request_fn = request or http_request
const Snapshot = require("@s/features/session_stats")
const Remotes = require("@s/remotes")
const started = os.clock()

local last_test = -math.huge

const function notify(title: string, message: string, success: boolean)
	const handler = State.Notify
	if handler then
		handler(title, message, { Type = if success then "success" else "error" })
	end
end

const function get_stat(stats: Instance?, name: string): string?
	const stat = if stats then stats:FindFirstChild(name) else nil
	if stat and (stat:IsA("NumberValue") or stat:IsA("IntValue")) then
		const value = stat.Value
		if value == value and math.abs(value) < math.huge then
			return Format.FormatNum(value)
		end
	end
	return nil
end

const function completed(): { string }?
	if not StateConfig.webhook_quest_done then
		return nil
	end
	const ok, list = pcall(function()
		return table.clone(Remotes.Cache().Quests.Completed)
	end)
	return if ok then list else nil
end

const function extras(quests: string?)
	local fields = {}
	const function add(name: string, value: string?, wide: boolean?)
		if value and value ~= "" then
			table.insert(fields, { name = name, value = value, inline = not wide })
		end
	end
	add("Server Uptime", Snapshot.Server)
	add("Session Honey", Snapshot.Gain)
	add("Honey per Hour", Snapshot.Rate)
	add("Honey Last Hour", Snapshot.Hour)
	if StateConfig.webhook_balloon then
		const ok, pollen = pcall(function()
			const balloon = Remotes.Cache().HiveBalloon
			return if balloon then balloon.Pollen else 0
		end)
		if ok and type(pollen) == "number" and pollen >= 0 and pollen < math.huge then
			add("Hive Balloon Pollen", Format.FormatNum(pollen))
		end
	end
	if StateConfig.webhook_nectars then
		const lines = {}
		const now = workspace:GetServerTimeNow()
		for _, name in { "Comforting", "Invigorating", "Motivating", "Refreshing", "Satisfying" } do
			const ok, tile = pcall(Remotes.GetBuffTile, name .. " Nectar")
			if ok and tile and type(tile.TimerStart) == "number" and type(tile.TimerDur) == "number" then
				const left = tile.TimerStart + tile.TimerDur - now
				if left > 0 and left < math.huge then
					table.insert(lines, name .. ": " .. Format.FormatTime(left))
				end
			end
		end
		add("Active Nectars", table.concat(lines, "\n"), true)
	end
	add("Quests Completed", quests, true)
	return fields
end

const function send(is_test: boolean, quests: string?): (boolean, string?)
	const stats = Player:FindFirstChild("CoreStats")
	const payload = Payload.Build({
		Player = Player.Name,
		Extra = extras(quests),
		Uptime = Snapshot.Uptime or Format.FormatTime(os.clock() - started),
		Honey = get_stat(stats, "Honey"),
		Pollen = get_stat(stats, "Pollen"),
		Capacity = get_stat(stats, "Capacity"),
		Field = State.FieldName,
		Timestamp = DateTime.now():ToIsoDate(),
		Icon = GetUrl("icon.png"),
		Test = is_test,
	})

	return Transport.Send(request_fn, StateConfig.webhook_url, HttpService:JSONEncode(payload))
end

const function Refresh()
	Tasks.Cancel("webhook")

	if not State.Active or not State.Notify or not StateConfig.webhook then
		return
	end

	if not Transport.ValidateUrl(StateConfig.webhook_url) then
		notify("Webhook", "Enter a valid Discord webhook URL.", false)
		return
	end

	Tasks.Add("webhook", function()
		local failures = 0
		local previous = completed()

		while State.Active and StateConfig.webhook do
			const interval = math.clamp(StateConfig.webhook_interval, 1, 60)
			task.wait(interval * 60)

			if not State.Active or not StateConfig.webhook then
				break
			end

			const current = completed()
			const ok, err = send(false, Payload.Completed(previous, current))
			if ok then
				previous = current or previous
				failures = 0
			else
				failures += 1
				const console = State.Console
				if console then
					console.Warn("Webhook:", err)
				end

				if failures >= 3 then
					notify("Webhook paused", "Three requests failed. Check the URL and re-enable the webhook.", false)
					return
				end
			end
		end
	end)
end

const function Test()
	if not State.Active or not State.Notify or Tasks.Get("webhook_test") then
		return
	end

	const now = os.clock()
	if now - last_test < 5 then
		notify("Webhook", "Please wait before sending another test.", false)
		return
	end
	last_test = now

	Tasks.Add("webhook_test", function()
		const ok, err = send(true, nil)
		if State.Active then
			notify("Webhook test", if ok then "Test message sent." else err or "Webhook request failed.", ok)
		end
	end)
end

return {
	Refresh = Refresh,
	Test = Test,
}
