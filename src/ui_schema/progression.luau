const UI = require("@s/ui_schema/builder")
return UI.Tab("Auto Progression", "rbxassetid://10709781824", {
	UI.Folder("Auto Progression", {
		UI.Switch(
			"Auto Progression",
			"prog",
			false,
			{ Tooltip = "Runs during Autofarm. Preview the route before enabling purchases." }
		),
		UI.Switch(
			"Preview Only",
			"prog_preview",
			true,
			{ Tooltip = "Show the plan without travelling or buying anything." }
		),
		UI.Switch(
			"Use Crafting Ingredients",
			"prog_materials",
			false,
			{ Tooltip = "Allow recipes that consume items as well as honey. Check the cost first." }
		),
		UI.Switch("Auto Blender", "prog_blender", false, {
			Tooltip = "Uses inventory for missing ingredients and sub-recipes, even before shop unlock. Up to 10 per batch. No tickets.",
			ShowIf = { Id = "prog_materials" },
		}),
		UI.TextBox("Honey Reserve", "prog_reserve", 0, { Number = true, Width = 122 }),
		UI.Space(6),
		UI.Switch(
			"Buy Hive Slots",
			"prog_slots",
			false,
			{ Tooltip = "Only buys a single slot when your hive is full. Does not hatch eggs." }
		),
		UI.Slider("Maximum Hive Slots", "prog_max_slots", 26, 50, 35, { ShowIf = { Id = "prog_slots" } }),
	}, { Enabled = true }),
	UI.Folder("Next Upgrade", {
		UI.Label("Loading route…", "prog_status"),
		UI.Label("Next item: —", "prog_next_item"),
		UI.Label("Shop: —", "prog_shop"),
		UI.Label("Cost: —", "prog_cost", { Lines = 5 }),
		UI.Label("Requirements: —", "prog_reqs", { Lines = 5 }),
		UI.Label("Shop unlock", "prog_gate", { Lines = 2 }),
		UI.Label("Blender", "prog_blend", { Lines = 2 }),
		UI.Label("Hive: —", "prog_next_slot"),
		UI.Label("Last purchase: —", "prog_last", { Lines = 2 }),
	}, { Right = true, Enabled = true }),
	UI.Folder("Upgrade Route", {
		UI.Label("Leave blank for the default blue route."),
		UI.Label("Use comma-separated names, e.g. Magnet, Jar."),
		UI.TextBox("Custom Route", "prog_route", "", { Width = 165 }),
		UI.Button("Copy Current Route", "prog_export"),
		UI.Button("Restore Blue Route", "prog_reset"),
		UI.Button("Copy Supported Items", "prog_catalog"),
		UI.Label("Editing the route turns preview on."),
	}, { Enabled = true }),
	UI.Folder("Upcoming", {
		UI.Label("—", "prog_future1"),
		UI.Label("—", "prog_future2"),
		UI.Label("—", "prog_future3"),
		UI.Label("—", "prog_future4"),
	}, { Right = true, Enabled = true }),
})
