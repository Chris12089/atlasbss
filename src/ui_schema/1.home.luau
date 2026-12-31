const UI = require("@s/ui_schema/builder")

return UI.Tab("Home", "rbxassetid://10723415903", {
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

	UI.Folder("Items Collected", {
		UI.Label("No gains yet", "items_page"),
		UI.Label("", "item_gain_1"),
		UI.Label("", "item_gain_2"),
		UI.Label("", "item_gain_3"),
		UI.Label("", "item_gain_4"),
		UI.Label("", "item_gain_5"),
		UI.Button("Previous", "items_previous"),
		UI.Button("Next", "items_next"),
	}, { SessionPanel = true, Right = true, Enabled_D = true }),
})
