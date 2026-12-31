const UI = require("@s/ui_schema/builder")

return UI.Tab("Stats", "rbxassetid://10709790644", {
	UI.Folder("Live", {
		UI.Label("Activity: ...", "stats_activity"),
		UI.Label("Current Field: ...", "stats_field"),
		UI.Space(4),
		UI.Label("Backpack: ...", "stats_backpack"),
		UI.Label("", "stats_fill", { ProgressBar = true }),
	}, { Enabled = true }),

	UI.Folder("Session", {
		UI.Label("Uptime: ...", "stats_uptime"),
		UI.Label("Total Honey: ...", "stats_balance"),
		UI.Label("Session Honey: ...", "stats_earned"),
		UI.Label("Honey Spent: ...", "stats_spent"),
		UI.Label("Honey Per Hour: ...", "stats_rate"),
		UI.Label("Honey Last Hour: ...", "stats_hour"),
		UI.Space(4),
		UI.Button("Copy Session Stats", "stats_copy"),
		UI.Button("Reset stats", "stats_reset", { Confirm = "Press again to reset session stats" }),
	}, { Right = true, Enabled = true }),
})
