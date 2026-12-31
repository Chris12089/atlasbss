const State = require("@s/state")
const Config = require("@s/core/config")
const Webhook = require("@s/integrations/webhook")

Config.OnChange("webhook_test", function()
	task.spawn(function()
		const ok, err = Webhook.Send(true)
		const notify = assert(State.Notify)

		if ok then
			notify("Webhook", "Test sent")
		else
			notify("Webhook", err or "Failed to send", { Type = "error" })
		end
	end)
end)

return nil
