const State = require("@s/state")
const StateConfig = require("@s/core/config").State
const Tasks = require("@s/core/tasks")
const Services = require("@s/services")
const HttpService = Services.HttpService
const Player = Services.LocalPlayer

const Transport = require("@s/integrations/webhook_transport")
const Format = require("@s/utils/format")

const request_fn = request or http_request
const started = os.clock()

local last_test = -math.huge

const function notify(title: string, message: string, success: boolean)
	const handler = State.Notify
	if handler then
		handler(title, message, { Type = if success then "success" else "error" })
	end
end

const function send(message: string): (boolean, string?)
	const body = HttpService:JSONEncode({
		username = "Atlas BSS",
		content = message,
	})

	return Transport.Send(request_fn, StateConfig.webhook_url, body)
end

const function status_message(): string
	const lines = {
		"Atlas BSS is running.",
		`Uptime: {Format.FormatTime(os.clock() - started)}`,
	}

	const stats = Player:FindFirstChild("CoreStats")
	if stats then
		for _, name in { "Honey", "Pollen" } do
			const stat = stats:FindFirstChild(name)
			if stat and (stat:IsA("NumberValue") or stat:IsA("IntValue")) then
				table.insert(lines, `{name}: {Format.FormatNum(stat.Value)}`)
			end
		end
	end

	return table.concat(lines, "\n")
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

		while State.Active and StateConfig.webhook do
			const interval = math.clamp(StateConfig.webhook_interval, 1, 60)
			task.wait(interval * 60)

			if not State.Active or not StateConfig.webhook then
				break
			end

			const ok, err = send(status_message())
			if ok then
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
		const ok, err = send("Atlas BSS webhook test.")
		if State.Active then
			notify("Webhook test", if ok then "Test message sent." else err or "Webhook request failed.", ok)
		end
	end)
end

return {
	Refresh = Refresh,
	Test = Test,
}
