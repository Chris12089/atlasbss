const UI = require("@s/ui_schema/builder")
const Field = require("@s/movement/field")
const QuestPlanters = require("@s/utils/constants/planters/quest_planters")
const IsBeesmas = require("@s/remotes").IsBeesmas

return UI.Tab("Quests", "rbxassetid://10709781824", {
	UI.Folder("Quests", {
		UI.Switch("Auto Complete Quests", "quest_enabled", false),
		UI.Dropdown("Auto Claim Quests", "quest_claim", {
			"Bee Bear",
			"Black Bear",
			"Brown Bear",
			"Bucko Bee",
			"Dapper Bear",
			"Honey Bee",
			"Mother Bear",
			"Onett",
			"Panda Bear",
			"Polar Bear",
			"Riley Bee",
			"Science Bear",
			"Spirit Bear",
		}, nil, { Multiple = true }),
	}, { Enabled = true }),

	UI.Folder("Quest Settings", {
		UI.Dropdown("Best Blue Field", "quest_best_blue_field", nil, "Auto", {
			Field = true,
			Start = "Auto",
			Width = 250,
			Values = Field.ListBlue,
		}),
		UI.Dropdown("Best Red Field", "quest_best_red_field", nil, "Auto", {
			Field = true,
			Start = "Auto",
			Width = 250,
			Values = Field.ListRed,
		}),
		UI.Dropdown("Best White Field", "quest_best_white_field", nil, "Auto", {
			Field = true,
			Start = "Auto",
			Width = 250,
			Values = Field.ListWhite,
		}),

		UI.Dropdown("Goo Method", "quest_goo_method", {
			"Passive",
			"Gumdrops",
		}, "Gumdrops"),

		UI.Switch("Do Xmas Quests", "quest_xmas", false, { ShowIf = { Id = IsBeesmas } }),
		UI.Switch("Prioritise Xmas Quests", "quest_xmas_prio", false, { ShowIf = { Id = IsBeesmas } }),
		UI.Switch("Farm Pollen", "quest_pollen", true),
		UI.Switch("Farm Goo", "quest_goo", true),
		UI.Switch("Farm Mobs", "quest_mobs", true),
		UI.Switch("Farm Ants", "quest_ants", false, { Tooltip = "This uses the settings in Combat > Ant Challenge" }),
		UI.Switch("Farm Rage Tokens", "quest_rage_tokens", true),
		UI.Switch("Farm Puffshrooms", "quest_puffs", true),

		UI.Switch("Farm Petals", "quest_petals", false),
		UI.Switch("Farm Near Blooms", "quest_near_blooms", false, { Indent = true, ShowIf = { Id = "quest_petals" } }),

		UI.Switch("Do Duped Tokens", "quest_duped_tokens", false),
		UI.Switch("Do Wind Shrine", "quest_windshrine", false),
		UI.Switch("Do Memory Match", "quest_memory_match", true),
		UI.Switch("Share Jelly Beans", "quest_share_beans", false),
		UI.Switch("Jelly Bean Sync", "bean_sync", false, {
			Indent = true,
			ShowIf = { Id = "quest_share_beans" },
			Tooltip = "Both need Autofarm. Reserves beans for Sunflower sharing. Toggle to reset the 3-use limit.",
		}),
		UI.TextBox("Partner User ID", "bean_partner", "", {
			Indent = true,
			ShowIf = { Id = "bean_sync" },
		}),
		UI.Label("Sync: Waiting for alt", "bean_sync_status", {
			Indent = true,
			ShowIf = { Id = "bean_sync" },
		}),
		UI.Label("Session: 0 used • 0 credits", "bean_sync_session", {
			Indent = true,
			ShowIf = { Id = "bean_sync" },
		}),
		UI.Label("Shared: No active quest", "bean_sync_progress", {
			Indent = true,
			ShowIf = { Id = "bean_sync" },
		}),
		UI.Switch("Craft Items", "quest_craft", false),
		UI.Switch("Use Items", "quest_items", false),
		UI.Switch("Use Toys", "quest_toys", false),
		UI.Switch("Use Tools", "quest_tools", false),

		UI.Switch("Plant Planters", "quest_planters", false),
		UI.Dropdown("Allowed Planters", "quest_allowed_planters", QuestPlanters, nil, {
			ShowIf = { Id = "quest_planters" },
			Planter = true,
			Multiple = true,
			Width = 250,
		}),
		UI.Switch("Don't Harvest Smoking", "quest_planters_ignore_smoking", false, {
			ShowIf = { Id = "quest_planters" },
		}),

		UI.Switch("Prioritise Bears", "quest_bear_priority", false),
		UI.Button("Configure Bear Priority", "quest_bear_priority_open"),
	}, { Right = true, Enabled_D = true }),

	UI.Folder("Main Quest Toggles", {
		UI.Switch("Auto Bee Bear", "quest_beebear", false, { ShowIf = { Id = IsBeesmas } }),
		UI.Switch("Auto Gummy Bear", "quest_gummybear", false, { ShowIf = { Id = IsBeesmas } }),
		--todo pathfinding stick bug
		--UI.Switch("Auto Stick Bug", "quest_stickbug", false, { ShowIf = { Id = IsBeesmas } }),
		UI.Switch("Auto Black Bear", "quest_blackbear", false),
		UI.Switch("Auto Mother Bear", "quest_motherbear", false),
		UI.Switch("Auto Panda Bear", "quest_pandabear", false),
		UI.Switch("Auto Science Bear", "quest_sciencebear", false),
		UI.Switch("Auto Dapper Bear", "quest_dapperbear", false),
		UI.Switch("Auto Onett", "quest_onett", false),
		UI.Switch("Auto Spirit Bear", "quest_spiritbear", false),
	}),

	UI.Folder("Repeatable Quest Toggles", {
		UI.Switch("Auto Black Bear", "quest_blackbear2", false),
		UI.Switch("Auto Brown Bear", "quest_brownbear", false),
		UI.Switch("Auto Bucko Bee", "quest_buckobee", false),
		UI.Switch("Auto Riley Bee", "quest_rileybee", false),
		UI.Switch("Auto Honey Bee", "quest_honeybee", false),
		UI.Switch("Auto Polar Bear", "quest_polarbear", false),
	}),

	UI.Folder("Feed Settings", {
		UI.Switch("Feed Bees", "quest_feed_bees", false),
		UI.Switch("Level Up Bees", "quest_level_bees", false),
		UI.Switch("Purchase Treats To Level Up", "quest_treats", false),
		UI.Switch("Use Royal Jelly", "quest_rj", false),

		UI.Dropdown("Allowed Bees To RJ", "quest_rj_bee_bl", {
			"BasicBee",
			"BomberBee",
			"BraveBee",
			"BumbleBee",
			"CoolBee",
			"HastyBee",
			"LookerBee",
			"RadBee",
			"RascalBee",
			"StubbornBee",
		}, nil, { Multiple = true, Blacklist = true }),
	}, { Right = true }),
})
