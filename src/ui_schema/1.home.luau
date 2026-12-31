const UI = require("@s/ui_schema/builder")

return UI.Tab("Home", "rbxassetid://10723415903", {
	UI.Folder("Time Breakdown", {
		UI.Label("Farming: 0%", "time_farming"),
		UI.Label("Converting: 0%", "time_converting"),
		UI.Label("Traveling: 0%", "time_traveling"),
		UI.Label("Other tasks: 0%", "time_other"),
		UI.Label("Idle: 0%", "time_idle"),
	}, { SessionPanel = true, Enabled_D = true }),

	UI.Folder("Home", {
		UI.Label("Uptime: 00:00:00", "uptime"),
		UI.Label("Server Uptime: 00:00:00", "server_uptime"),
		UI.Label("Total Honey: 0?", "total_honey"),
		UI.Label("Session Honey: 0?", "session_honey"),
		UI.Label("Honey Per Hour: 0?", "honey_per_hour"),
		UI.Label("Honey Last Hour: 0?", "honey_last_hour"),
		UI.Button("Reset stats", "reset_stats"),
	}, { Enabled = true }),

	UI.Folder("Credits", {
		UI.Label("Script by chris12089"),
		UI.Label("Dashboard by rosegoldisntgay"),
		UI.Label("Thanks to everyone who donated!"),
		UI.Button("Copy Discord", "discord_copy"),
	}, { Right = true, Enabled = true }),
})
