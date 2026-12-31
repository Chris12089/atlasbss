const State = require("@s/state")
const Tasks = require("@s/core/tasks")

const Config = require("@s/core/config")
const StateConfig = Config.State

const Webhook = require("@s/integrations/webhook")

Tasks.Add("webhook", function()
	local last = os.clock()
	print("[Atlas webhook] timer started")

	while State.Active do
		Webhook.ObserveSession()
		if Webhook.Blocked() then
			last = os.clock()
		elseif os.clock() - last >= StateConfig.webhook_interval * 60 then
			last = os.clock()
			Webhook.Send()
		end

		task.wait(1)
	end
end)
return nil
