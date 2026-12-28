const State = require("@s/state")
const OnChange = require("@s/core/config").OnChange
const Player = require("@s/services").LocalPlayer

const GetUrl = require("@s/integrations").GetUrl
const Dashboard = require("@s/integrations/dashboard")

OnChange("dashboard", Dashboard.Connect)
OnChange("dashboard_key", Dashboard.Connect)

OnChange("dashboard_copy", function()
	const notify = assert(State.Notify)
	setclipboard(GetUrl(`account/{Player.UserId}`, "dashboard"))
	notify("Dashboard", "Copied the link!")
end)

return true
