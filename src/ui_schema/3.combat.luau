const UI = require("@s/ui_schema/builder")
const IsBeesmas = require("@s/remotes").IsBeesmas

return UI.Tab("Combat", "rbxassetid://10734975692", {
	UI.Folder("Combat", {
		--todo demon mask pathfinding
		--[[ UI.Switch("Auto Demon Mask", "demon_mask", false, { Tooltip = "Default mask is located in convert settings" }),
		UI.Dropdown("Demon Mask Whitelist", "demon_mask_wl", {
			"Ant Challenge",
			"Coconut Crab",
			"Commando Chick",
			"King Beetle",
			"Mondo Chick",
			"Robo Party",
			"Snowbear",
			"Stick Bug",
			"Stump Snail",
			"Tunnel Bear",
		}, nil, { Multiple = true, Indent = true, ShowIf = { Id = "demon_mask" } }), ]]

		UI.Switch("Auto Stingers", "stingers", false),
		UI.Dropdown("Stingers Whitelist", "stingers_wl", {
			"Ant Challenge",
			"Coconut Crab",
			"Commando Chick",
			"King Beetle",
			"Mondo Chick",
			"Robo Party",
			"Snowbear",
			"Stick Bug",
			"Stump Snail",
			"Tunnel Bear",
		}, nil, { Multiple = true, Indent = true, ShowIf = { Id = "stingers" } }),

		UI.Switch("Auto Star Saw", "starsaw", false),
		UI.Dropdown("Star Saw Whitelist", "starsaw_wl", {
			"Ant Challenge",
			"Commando Chick",
			"Mondo Chick",
			"Robo Party",
			"Snowbear",
			"Stick Bug",
			"Stump Snail",
		}, nil, { Multiple = true, Indent = true, ShowIf = { Id = "starsaw" } }),
	}, { Enabled = true }),

	UI.Folder("Boss Timers", {
		UI.Label("Commando Chick: 0?", "boss_timer_commando"),
		UI.Label("Coconut Crab: 0?", "boss_timer_crab"),
		UI.Label("Tunnel Bear: 0?", "boss_timer_tunnel"),
		UI.Label("King Beetle: 0?", "boss_timer_kb"),
		UI.Label("Stump Snail: 0?", "boss_timer_snail"),
	}, { Right = true, Enabled_D = true }),

	UI.Folder("Runes", {
		UI.Label("Sunflower Field: ?", "rune_sunflower"),
		UI.Label("Rose Field: ?", "rune_rose"),
		UI.Label("Bamboo Field: ?", "rune_bamboo"),

		UI.Switch("Rune Alerts", "rune_alerts", false),
		UI.Switch("Auto Activate Runes", "runes", false),
		UI.Switch("Change Shape If No Match", "runes_change_shape", false, {
			Tooltip = "Changes the shape of runes you don't have a Hive Combo for (every 2 hours)",
			Indent = true,
			ShowIf = { Id = "runes" },
		}),
		UI.Dropdown("Allowed Fields", "runes_fields_bl", {
			"Sunflower Field",
			"Rose Field",
			"Bamboo Field",
		}, nil, { Field = true, Multiple = true, Blacklist = true, Indent = true, ShowIf = { Id = "runes" } }),
	}, { Right = true }),

	UI.Folder("Anomalies", {
		UI.Switch("Auto Sunflower Beams", "sunflower_beams", false),
		UI.Switch("Auto Brambles", "brambles", false),
		UI.Switch("Auto Bamboo Shoots", "bamboo_shoots", false),
	}, { Right = true }),

	UI.Folder("Bosses", {
		UI.Switch("Wait For Baby Love", "baby_love", false),
		UI.Switch("Farm Baby Love", "baby_love_farm", false, { Indent = true, ShowIf = { Id = "baby_love" } }),
		UI.Switch("Auto Kill Tunnel Bear", "tunnel_bear", false),
		UI.Switch("Auto Kill King Beetle", "king_beetle", false),
		UI.Switch("Auto King Beetle Amulet", "amulet_kb", false),
		UI.Switch("Auto Keep Old", "amulet_kb_old", false),
		UI.Button("Configure Amulet", "amulet_kb_open"),
	}),

	UI.Folder("Monsters", {
		UI.Switch("Auto Avoid Mobs", "avoid_mobs", true),
		UI.Switch("Auto Kill Aphid", "aphid", true),
		UI.Switch("Auto Kill Ladybug", "ladybug", false),
		UI.Switch("Auto Kill Rhino Beetle", "beetle", false),
		UI.Switch("Auto Kill Spider", "spider", false),
		UI.Switch("Auto Kill Mantis", "mantis", false),
		UI.Switch("Auto Kill Scorpion", "scorpion", false),
		UI.Switch("Auto Kill Werewolf", "werewolf", false),
	}),

	UI.Folder("Vicious Bee", {
		UI.Switch("Auto Kill Vicious Bee", "vicious", false),
		UI.Switch("Daily Reward Only", "vicious_daily", false, { Indent = true }),
		UI.Switch("Gifted Vicious Only", "vicious_gifted", false, { Indent = true }),
		UI.Switch("Ignore Daily If Gifted", "vicious_ignore", false, { Indent = true }),
		UI.Slider("Min Level", "vicious_min", 1, 12, 1, { Indent = true }),
		UI.Slider("Max Level", "vicious_max", 1, 12, 12, { Indent = true }),
	}),

	UI.Folder("Windy Bee", {
		UI.Label("This is not done yet"),
		UI.Switch("Auto Kill Windy Bee", "windy", false),
		UI.Slider("Min Level", "windy_min", 1, 25, 1, { Indent = true }),
		UI.Slider("Max Level", "windy_max", 1, 25, 25, { Indent = true }),
		UI.Switch("Stop Farming Degraded Loot", "windy_degrade", false, { Indent = true }),
		UI.Slider("Max Daily Kills", "windy_max_kills", 1, 20, 5, { Indent = true, ShowIf = { Id = "windy_degrade" } }),
		UI.Switch("Auto Donate Cloud Vials", "vials_donate", false, {
			Indent = true,
			Tooltip = "Auto toys also needs to be enabled",
		}),
		UI.Slider("Min Amount To Donate", "vials_min", 1, 10, 5, { Indent = true, ShowIf = { Id = "vials_donate" } }),
	}, { Right = true }),

	UI.Folder("Coconut Crab", {
		UI.Switch("Auto Kill Coconut Crab", "crab", false),
		UI.Switch("Auto Oil", "crab_oil", false, { Indent = true }),
	}),

	UI.Folder("Commando Chick", {
		UI.Switch("Auto Kill Commando Chick", "commando", false),
		UI.Switch("Stand On Edge", "commando_edge", true, {
			Indent = true,
			Tooltip = "Fights from the edge of the hideout, out of its reach, instead of dodging",
		}),
		UI.Switch("Respawn When Shell", "commando_shell", true, {
			Indent = true,
			Tooltip = "Leaves the hideout and comes back when it hides in its shell",
		}),
	}),

	UI.Folder("Mondo Chick", {
		UI.Switch("Auto Kill Mondo Chick", "mondo", false),
		UI.Switch("Collect Mondo Chick Loot", "mondo_loot", false),
		UI.Slider("Time To Kill Mondo Chick At (minutes)", "mondo_time", 1, 15, 15),
		UI.Switch("Prepare To Kill Mondo Chick", "mondo_prep", false),
		UI.Slider("Time Before Spawning (seconds)", "mondo_prep_time", 1, 60, 20, {
			Indent = true,
			ShowIf = { Id = "mondo_prep" },
		}),
	}),

	UI.Folder("Stump Snail", {
		UI.Switch("Train Stump Snail", "snail", false),
		UI.Switch("Auto Shell Amulet", "amulet_snail", false),
		UI.Switch("Auto Keep Old", "amulet_snail_old", false),
		UI.Button("Configure Amulet", "amulet_snail_open"),
	}, { Right = true }),

	UI.Folder("Ant Challenge", {
		UI.Switch("Auto Ant Challenge", "ant", false),
		UI.Switch("Auto Buy Ant Pass", "ant_buy_pass", false),
		UI.Switch("Auto Ant Amulet", "amulet_ant", false),
		UI.Switch("Auto Keep Old", "amulet_ant_old", false),
		UI.Button("Configure Amulet", "amulet_ant_open"),
	}, { Right = true }),

	UI.Folder("Beesmas", {
		UI.Switch("Auto Snowbear", "snowbear", false),
		UI.Switch("Auto Robo Party", "roboparty", false),
		UI.Switch("Auto Spawn Robo Party", "roboparty_spawn", false, {
			Indent = true,
			ShowIf = { Id = "roboparty" },
		}),
		UI.Dropdown("Mobs To Kill", "roboparty_mobs_bl", {
			"Party Cogmower",
			"Party Cogturret",
			"Party Mechsquito",
			"Party Mega Mechsquito",
		}, nil, { Multiple = true, Blacklist = true, Indent = true, ShowIf = { Id = "roboparty" } }),
	}, { Right = true, ShowIf = { Id = IsBeesmas } }),
})
