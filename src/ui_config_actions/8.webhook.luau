const OnChange = require("@s/core/config").OnChange
const Webhook = require("@s/integrations/webhook")

OnChange("webhook", Webhook.Refresh)
OnChange("webhook_url", Webhook.Refresh)
OnChange("webhook_interval", Webhook.Refresh)
OnChange("webhook_quest_done", Webhook.Refresh)
OnChange("webhook_test", Webhook.Test)

return Webhook.Refresh
