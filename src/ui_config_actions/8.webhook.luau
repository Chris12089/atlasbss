const State = require("@s/state")
const Config = require("@s/core/config")
const OnChange = Config.OnChange

for _, id in { "webhook_url", "webhook_graph_url" } do
	OnChange(id, function(value)
		if
			type(value) == "string"
			and value ~= ""
			and not string.find(value, "discord.com/api/webhooks/", 1, true)
			and not string.find(value, "discordapp.com/api/webhooks/", 1, true)
		then
			Config.Set(id, "")
			const notify = assert(State.Notify)
			notify("Webhook", "Invalid webhook URL", { Type = "error" })
		end
	end)
end

OnChange("webhook_disconnect_id", function(value)
	if type(value) == "string" and string.find(value, "%D") then
		Config.Set("webhook_disconnect_id", "")
		const notify = assert(State.Notify)
		notify("Webhook", "Disconnect ID can only have numbers", { Type = "error" })
	end
end)

--todo graph
return nil
