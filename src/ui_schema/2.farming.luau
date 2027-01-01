const UI = require("@s/ui_schema/builder")
const Field = require("@s/movement/field")
const IsBeesmas = require("@s/remotes").IsBeesmas

const Services = require("@s/services")
const Players = Services.Players
const Player = Services.LocalPlayer

const function list_players(): { string }
	const names = {}
	for _, player in Players:GetPlayers() do
		if player ~= Player then
			table.insert(names, player.Name)
		end
	end
	return names
end

return UI.Tab("Farming", "rbxassetid://10723407389", {
	UI.NavBar("Features", {
		UI.Folder("Farming", {
			UI.Dropdown("Field", "field", nil, "Dandelion Field", {
				Field = true,
				Values = Field.List,
			}),
			UI.Switch("Autofarm", "autofarm", false),
		}, { Enabled = true }),

		UI.Folder("Face Settings", {
			UI.Switch("Face Balloons During Tidal Surge", "face_balloons", false),
			UI.Switch("Face Golden Balloons During Tidal Surge", "face_gballoons", false),

			UI.Switch("Face Bubbles", "face_bubbles", false),
			UI.Switch("Face Golden Bubbles", "face_gbubbles", false),

			UI.Switch("Face Blooms", "face_blooms", false),
			UI.Switch("Face Center", "face_center", false),

			UI.Switch("Face Direction", "face_direction", false),
			UI.Dropdown("Direction To Face", "face_direction_dir", { "North", "West", "South", "East" }, "North", {
				ShowIf = { Id = "face_direction" },
			}),

			UI.Switch("Face Fires", "face_fires", false),
			UI.Switch("Refresh Flames", "face_refresh", false, { Indent = true }),
			UI.Dropdown("Face Method", "face_method", { "Shift Lock", "BodyGyro" }, "Shift Lock"),
		}, { Right = true, Enabled_D = true }),

		UI.Folder("Guiding Star Settings", {
			UI.Switch("Farm Guiding Star", "guiding", false),
			UI.Dropdown(
				"Allowed Fields",
				"guidingfieldsbl",
				Field.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true, Width = 250 }
			),
		}, { Enabled_D = true }),

		UI.Folder("Follow Player", {
			UI.Label("This will not work if both are true:"), --todo remove label and use notification when enabling
			UI.Label("- Hide other players is enabled"),
			UI.Label("- Websocket is disabled"),

			UI.Dropdown("Follow Player", "follow", nil, "None", { Start = "None", Values = list_players }),
			UI.Dropdown(
				"Allowed Fields",
				"follow_fields_bl",
				Field.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true }
			),
			UI.Switch("Place Sprinkler Only", "follow_sprinkler_only", false),
		}),

		UI.Folder("Alt Accounts", {
			UI.Label("Requires Webhook > Dashboard and API key"),
			UI.Label("Enter Roblox user IDs separated by commas"),
			UI.TextBox("Alt User IDs", "alt_account_ids", ""),
			UI.Label("Selected accounts: 0", "alt_selected"),
			UI.Switch("Automatic Field Sync", "alt_field_sync", false),
			UI.Label("Pending field: --", "alt_pending"),
			UI.Label("Sync: Disabled", "alt_sync_status"),
			UI.Label("Last field accepted: --", "alt_sync_time"),
			UI.Button("Resync Field", "alt_resync", { ShowIf = { Id = "alt_field_sync" } }),
			UI.Button("Follow Main Account", "alt_follow_main"),
			UI.Label("Follow: Idle", "alt_follow_status"),
			UI.Label("Last API request: --", "alt_health"),
		}),

		UI.Folder("Badges", {
			UI.Switch("Farm Badges", "badges", false),
			UI.Dropdown(
				"Allowed Badges",
				"badges_bl",
				Field.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true }
			),
			UI.Dropdown("Priority", "badges_prio", {
				"Highest Level",
				"Lowest Level",
				"Lowest Pollen Needed",
			}, "Lowest Pollen Needed"),
			UI.Switch("Auto Claim Badges", "badges_claim", false),
		}),
	}),
	UI.NavBar("Tokens", {
		UI.Folder("Tokens", {
			UI.Switch("Farm Digital Smiley", "smiley", true, { Settings = "smiley_open" }),
			UI.Switch("Farm Digital Duped Tokens", "duped_tokens", false, { Settings = "duped_tokens_open" }),

			UI.Switch("Farm Honey Tokens", "honey_tokens", false),
			UI.Button("Priority Tokens", "priority_tokens_open"),
		}, { Enabled = true }),

		UI.Folder("Farm Settings", {
			UI.Button("Farming Priorities", "farm_priorities_open"),
			UI.Switch("Auto Gummy Star", "gummy_star", true),

			UI.Switch("Farm Blooms", "blooms", false, { Settings = "blooms_open" }),
			UI.Switch("Farm Petals", "petals", true, { Settings = "petals_open" }),
			UI.Switch("Farm Lobs", "lobs", true, { Settings = "lobs_open" }),

			UI.Switch("Farm Fuzz Bombs", "fuzz_bombs", false),
			UI.Switch("Farm Leaves", "leaves", false),
			UI.Switch("Farm Marks", "marks", false),

			UI.Switch("Farm Under Clouds", "clouds", true),
			UI.Switch("Farm Under Balloons", "balloons", false),
		}, { Right = true, Enabled_D = true }),

		UI.Folder("Red", {
			UI.Switch("Auto Scorching Star (0 = no limit)", "scorching", true),
			UI.Slider("Maximum Scorching Score", "scorching_score", 0, 250, 250, {
				Indent = true,
				ShowIf = { Id = "scorching" },
			}),

			UI.Switch("Auto Line Up X-Flame (When >= 18)", "xflame", false),
			UI.Slider("Minimum Scorching Tokens To Line Up", "xflame_tokens", 0, 29, 25, {
				Indent = true,
				ShowIf = { Id = "xflame" },
			}),

			UI.Switch("Farm Fires", "flames", false),
			UI.Switch("Farm Precise", "precise", true),

			UI.Switch("Farm Precise Mark", "precise_mark", true, {
				Indent = true,
				ShowIf = { Id = "precise" },
			}),
			UI.Switch("Stand In Mark To Build Scorching Boost Tokens", "precise_mark_stand", false, {
				Indent = true,
				ShowIf = { Id = "precise" },
			}),
		}, { Enabled_D = true }),

		UI.Folder("Blue", {
			UI.Switch("Auto Pop Star", "pop_star", true),
			UI.Switch("Farm Bubbles", "bubbles", false),
		}, { Enabled_D = true }),

		UI.Folder("Coconuts & Showers", {
			UI.Switch("Farm Combo Coconuts", "combo", true),
			UI.Switch("Change Field (Alt)", "combo_field", false, { Indent = true }),
			UI.Slider("Maximum Combo Amount", "combo_amount", 1, 100, 100),
			UI.Label("Set this to 100 to always farm"),

			UI.Switch("Farm Coconuts", "coconuts", true),
			UI.Switch("Farm Showers", "showers", true),
		}, { Right = true, Enabled_D = true }),
	}),

	UI.NavBar("Convert", {
		UI.Folder("Convert Settings", {
			UI.Switch("Convert Honey", "convert_honey", true),
			UI.Slider("Convert Honey At", "convert_honey_at", 1, 100, 100, {
				Indent = true,
				ShowIf = { Id = "convert_honey" },
			}),

			UI.Switch("Wait Before Converting", "convert_wait", false),
			UI.Slider("Time To Wait (seconds)", "convert_wait_time", 1, 60, 15, {
				Indent = true,
				ShowIf = { Id = "convert_wait" },
			}),

			UI.Switch("Stand In Precise Crosshair", "convert_precise_stand", true),
			UI.Slider("Stand In Precise Crosshair At", "convert_precise_stand_at", 1, 100, 75, {
				Indent = true,
				ShowIf = { Id = "convert_precise_stand" },
			}),

			UI.Switch("Stand In Coconut To Convert", "convert_coconut_stand", false),
			UI.Slider("Stand In Coconut At", "convert_coconut_stand_at", 1, 100, 85, {
				Indent = true,
				ShowIf = { Id = "convert_coconut_stand" },
			}),
			UI.Switch("Use Coconuts", "convert_coconut_use", false, {
				Indent = true,
				ShowIf = { Id = "convert_coconut_stand" },
			}),
			UI.Slider("Use Coconut At", "convert_coconut_use_at", 1, 100, 85, {
				Indent = true,
				ShowIf = { Id = "convert_coconut_stand" },
			}),

			UI.Switch("Instant Convert", "convert_instant", false),
			UI.Dropdown("Instant Convert Type", "convert_allowed_instants", {
				"Honey Wreath",
				"Micro Converter",
				"Ticket Converters",
				"Whirligig",
			}, nil, { Multiple = true, Width = 250, Indent = true, ShowIf = { Id = "convert_instant" } }),

			UI.Switch("Collect Festive Blessing", "convert_festive_gift", false),
			UI.Switch("Convert Only When In Field", "convert_field", false),
			UI.Switch("Reset When Converting", "convert_reset", false),
		}, { Enabled = true }),

		UI.Folder("Balloon Settings", {
			UI.Switch("Convert Hive Balloon", "convert_balloon", false),
			UI.Slider(
				"Convert Balloon At (blessing minutes)",
				"convert_balloon_at",
				5,
				55,
				30,
				{ Indent = true, ShowIf = { Id = "convert_balloon" } }
			),
			UI.Switch("Use Enzymes For Converting Balloon", "convert_enzymes", false),

			UI.Switch("Convert Balloon When Bag Full", "convert_balloon_bag", false),
			UI.Switch("Require Max Bubble Bloat", "convert_balloon_bloat", false, {
				Indent = true,
				ShowIf = { Id = "convert_balloon_bag" },
			}),

			UI.Switch("Auto Honey Mask For Balloon", "convert_honey_mask", false),
			UI.Switch("Auto Honey Mask For Honey Wreath", "convert_honey_mask_wreath", false, {
				Tooltip = "Instant Convert also needs to be enabled with Honey Wreath selected",
				ShowIf = { Id = IsBeesmas },
			}),

			--todo move this to settings after adding back demon mask, and add default as none with warning when enabling any auto mask
			--also move honey wreath mask to beesmas settings
			UI.Dropdown("Default Mask", "convert_default_mask", {
				"Demon Mask",
				"Diamond Mask",
				"Gummy Mask",
				"Bubble Mask",
				"Fire Mask",
			}, "Diamond Mask", { Width = 250 }),
		}, { Right = true, Enabled_D = true }),

		UI.Folder("Beesmas Settings", {
			UI.Switch("Maintain Cool Breeze When Converting", "convert_cool_breeze", false),
			UI.Switch("Use Snowflake To Convert", "convert_snowflake", false),
			UI.Slider("Use Snowflake At", "convert_snowflake_at", 1, 100, 95, {
				Indent = true,
				ShowIf = { Id = "convert_snowflake" },
			}),
		}, { Right = true, Enabled_D = true, ShowIf = { Id = IsBeesmas } }),
	}),

	UI.NavBar("Sprouts & Puffs", {
		UI.Folder("Sprout Settings", {
			UI.Switch("Farm Sprouts", "sprouts_enabled", false),
			UI.Dropdown(
				"Allowed Fields",
				"sprouts_fields_bl",
				Field.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true }
			),
			UI.Dropdown("Sprout Rarity", "sprouts_rarity_bl", {
				"Basic",
				"Rare",
				"Moon",
				"Gummy",
				"Epic+",
			}, nil, { Multiple = true, Blacklist = true }),

			UI.Switch("Auto Plant Sprouts", "sprouts_plant", false),
			UI.Switch("Day Only", "sprouts_plant_day", false, { Indent = true, ShowIf = { Id = "sprouts_plant" } }),
			UI.Switch("Night Only", "sprouts_plant_night", false, { Indent = true, ShowIf = { Id = "sprouts_plant" } }),
			UI.Switch("Collect Tokens", "sprouts_collect", true, { Indent = true, ShowIf = { Id = "sprouts_plant" } }),
			UI.TextBox("Amount To Plant", "sprouts_amount", nil, {
				Number = true,
				Clear = true,
				Width = 178,
				Indent = true,
				ShowIf = { Id = "sprouts_plant" },
			}),
			UI.Label("Amount Left: 0?", "sprouts_left", { Indent = true, ShowIf = { Id = "sprouts_plant" } }),
		}, { Enabled = true }),

		UI.Folder("Puffshrooms", {
			UI.Switch("Farm Puffshrooms", "puffs_enabled", false),
			UI.Switch("High Level Priority", "puffs_high_lvl_priority", false),
			UI.Switch("Maintain 100x Blessing", "puffs_maintain", false),
			UI.Slider("Minimum Level", "puffs_min_lvl", 1, 30, 1),
			UI.Slider("Maximum Level", "puffs_max_lvl", 1, 30, 15),
			UI.Slider("Minimum Time (seconds)", "puffs_min_time", 1, 60, 30),

			UI.Dropdown("Minimum Rarity", "puffs_min_rarity", {
				"Common",
				"Rare",
				"Epic",
			}, "Common"),

			UI.Dropdown(
				"Allowed Fields",
				"puffs_fields_bl",
				Field.AllFields,
				nil,
				{ Field = true, Multiple = true, Blacklist = true }
			),
			UI.Dropdown(
				"Priority Fields",
				"puffs_priority_fields",
				Field.AllFields,
				nil,
				{ Field = true, Multiple = true }
			),
		}, { Right = true, Enabled_D = true }),
	}),
})
