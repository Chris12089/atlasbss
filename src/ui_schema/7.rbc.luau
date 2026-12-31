const UI = require("@s/ui_schema/builder")
const Field = require("@s/movement/field")

return UI.Tab("RBC", "rbxassetid://113324128574355", {
	UI.Folder("Robo Bear Challenge", {
		UI.Switch("Auto RBC", "rbc_enabled", false),
		UI.Dropdown("Preset", "rbc_preset", {
			"Blue",
			"Red",
			"White",
		}, "Red"),
		UI.Dropdown("Drives To Buy", "rbc_buy_drives", {
			"Blue",
			"Red",
			"White",
			"Glitched",
		}, nil, { Drives = true, Multiple = true }),
		UI.Switch("Quit When Reached Round", "rbc_quit_at_round", false),
		UI.Switch(
			"Disable RBC When Reached Round",
			"rbc_disable_at_round",
			false,
			{ Tooltip = "This is useful for when you want to do the next round manually" }
		),
		UI.Slider("Minimum Round", "rbc_disable_at_round_min", 4, 25, 15),
		UI.Switch("Auto Buy Robo Pass", "rbc_buy_pass", false),
		UI.Slider("Purchase Cooldown (mins)", "rbc_pass_cooldown", 0, 120, 0),
		UI.Switch("Maintain 10x Precision", "rbc_precise", false, { Remote = true }),
		UI.Slider("Minimum Round (Precision)", "rbc_precise_min", 1, 15, 5),
		UI.Switch("Reroll Bees For Digital", "rbc_reroll_bees", false),
		UI.Slider("Maximum Rerolls (Bees)", "rbc_reroll_bees_max", 0, 5, 2),
		UI.Switch("Kill Gold Cogmowers", "rbc_gold_cog", true),
		UI.Slider("Maximum Round (Gold Cog)", "rbc_gold_cog_max", 1, 22, 6),
		UI.Switch(
			"Avoid Cogmowers And Cogturrets",
			"rbc_avoid_mobs",
			true,
			{ Tooltip = "Walks around the cogs while farming, except the gold cogmower it is hunting" }
		),
		UI.Switch("Auto Use Materials", "rbc_materials", false),
		UI.Button("Configure Materials (RBC)", "rbc_materials_open"),
		UI.Button("Configure Bee Priority", "rbc_beepriority_open"),
	}, { Enabled = true }),

	UI.Folder("Toys", {
		UI.Switch("Auto Boosters", "rbc_boosters", false),
		UI.Switch("Only Use Boosters During RBC", "rbc_booster_srbc", false, { Indent = true }), --todo check what this was
		UI.Slider("Minimum Round (Boosters)", "rbc_boosters_round", 1, 25, 20),
		UI.Switch("Auto Sticker Stacker", "rbc_stacker", false),
		UI.Switch("Only Use Stacker During RBC", "rbc_stacker_rbc", false, { Indent = true }), --todo check what this was
		UI.Slider("Minimum Round (Stacker)", "rbc_stacker_round", 1, 25, 20),
	}, { Enabled_D = true }),

	UI.Folder("Quest Settings", {
		UI.Dropdown(
			"Best Blue Field",
			"rbc_best_blue_field",
			nil,
			"None",
			{ Field = true, Start = "None", Width = 250, Values = Field.ListBlue }
		),
		UI.Dropdown(
			"Best Red Field",
			"rbc_best_red_field",
			nil,
			"None",
			{ Field = true, Start = "None", Width = 250, Values = Field.ListRed }
		),
		UI.Dropdown(
			"Best White Field",
			"rbc_best_white_field",
			nil,
			"None",
			{ Field = true, Start = "None", Width = 250, Values = Field.ListWhite }
		),
		UI.Dropdown("Goo Method", "rbc_goo_method", { "Passive", "Gumdrops" }, "Gumdrops"),
		UI.Switch("Auto Homepage", "rbc_homepage", false),
		UI.Slider("Minimum Level (Homepage)", "rbc_homepage_min", 1, 10, 1),
		UI.Switch("Choose Highest Cog Quest", "rbc_highest_cog", false),
		UI.Switch("Allow Convert Quests", "rbc_cog_convert", false, { Indent = true }),
		UI.Slider("Maximum Round For Cog Quest", "rbc_cog_max_round", 1, 15, 9),

		UI.Switch("Reroll If Hive Color Not Met", "rbc_reroll_quests", false),
		UI.Slider("Minimum Round For Reroll", "rbc_reroll_quests_min", 4, 25, 10),
	}, { Right = true, Enabled_D = true }),

	UI.Folder("Upgrade Settings", {
		UI.Switch("Buy Cog Upgrades", "rbc_cog_upgrades", true),
		UI.Switch("Reroll After Buying", "rbc_reroll_upgrades", false),
		UI.Slider("Maximum Rerolls (Upgrades)", "rbc_reroll_upgrades_max", 0, 5, 2),
		UI.Switch("Buy Custom Upgrades", "rbc_upgrades", false),
		UI.Button("Configure Upgrades", "rbc_upgrades_open"),
	}, { Right = true }),

	UI.Folder("Equipment Settings", {
		UI.Switch("Auto Equip Mask", "rbc_mask", false),
		UI.Slider("Minimum Round (Mask)", "rbc_mask_min_round", 4, 25, 5),
		UI.Dropdown(
			"Best Blue Mask",
			"rbc_blue_mask",
			{ "Diamond Mask", "Bubble Mask", "Demon Mask", "Fire Mask", "Gummy Mask", "Honey Mask" },
			"Diamond Mask",
			{ Width = 250 }
		),
		UI.Dropdown(
			"Best Red Mask",
			"rbc_red_mask",
			{ "Diamond Mask", "Bubble Mask", "Demon Mask", "Fire Mask", "Gummy Mask", "Honey Mask" },
			"Demon Mask",
			{ Width = 250 }
		),
		UI.Dropdown(
			"Best White Mask",
			"rbc_white_mask",
			{ "Diamond Mask", "Bubble Mask", "Demon Mask", "Fire Mask", "Gummy Mask", "Honey Mask" },
			"Gummy Mask",
			{ Width = 250 }
		),
		UI.Switch("Auto Equip Tool", "rbc_tool", false),
		UI.Slider("Minimum Round (Tool)", "rbc_tool_min_round", 4, 25, 4),
		UI.Dropdown(
			"Best Blue Tool",
			"rbc_blue_tool",
			{ "Dark Scythe", "Gummyballer", "Tide Popper", "Petal Wand" },
			"Tide Popper",
			{ Width = 250 }
		),
		UI.Dropdown(
			"Best Red Tool",
			"rbc_red_tool",
			{ "Dark Scythe", "Gummyballer", "Tide Popper", "Petal Wand" },
			"Dark Scythe",
			{ Width = 250 }
		),
		UI.Dropdown(
			"Best White Tool",
			"rbc_white_tool",
			{ "Dark Scythe", "Gummyballer", "Tide Popper", "Petal Wand" },
			"Gummyballer",
			{ Width = 250 }
		),
	}, { Right = true }),

	UI.Folder("Amulet Settings", {
		UI.Switch("Auto Cog Amulet", "amulet_cog", false),
		UI.Switch("Auto Keep Old", "amulet_cog_old", false),
		UI.Button("Configure Amulet (Cog)", "amulet_cog_open"),
	}, { Right = true }),
})
