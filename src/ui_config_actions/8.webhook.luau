const Config = require("@s/core/config")
const Webhook = require("@s/integrations/webhook")

Config.OnChange("webhook", Webhook.Toggle)
Config.OnChange("webhook_interval", Webhook.Toggle)
Config.OnChange("webhook_test", function()
	Webhook.Send(true)
end)
Config.OnChange("webhook_graph_test", function()
	Webhook.GraphTest()
end)

Webhook.Toggle()
return true
