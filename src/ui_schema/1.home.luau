const UI = require("@s/ui_schema/builder")

return UI.Tab("Home", "rbxassetid://10723415903", {
	UI.Folder("Home", {
		UI.Label("Uptime: 00:00:00", "uptime"),
		UI.Label("Server Uptime: 00:00:00", "server_uptime"),
		UI.Label("Session Honey: 0?", "session_honey"),
		UI.Label("Honey Per Hour: 0?", "honey_per_hour"),
		UI.Label("Honey Last Hour: 0?", "honey_last_hour"),
		UI.Label("Farming: 00:00:00 (0%)", "time_farming"),
		UI.Label("Converting: 00:00:00 (0%)", "time_converting"),
		UI.Label("Travelling: 00:00:00 (0%)", "time_travelling"),
		UI.Label("Other: 00:00:00 (0%)", "time_other"),
		UI.Button("Reset stats", "reset_stats"),
	}, { Enabled = true }),

	UI.Folder("Credits", {
		UI.Label("Script by chris12089"),
		UI.Label("Dashboard by rosegoldisntgay"),
		UI.Label("Thanks to everyone who donated!"),
		UI.Button("Copy Discord", "discord_copy"),
	}, { Right = true, Enabled = true }),
})
