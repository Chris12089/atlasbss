const UI = require("@s/ui_schema/builder")
const Utils = require("@s/library/utils")

return UI.Tab("Settings", Utils.SettingsIcon, {
	UI.Folder("Movement", {
		UI.Switch("Use Red Cannon", "cannon", false),
		UI.Switch("Use Jump Shortcuts", "jump_shortcuts", false),
		UI.Switch("Use Glider", "glider", false),
	}, { Enabled = true }),

	UI.Folder("Settings", {
		UI.Switch("Anonymous Mode", "anonymous", false, {
			Tooltip = "This hides names at hives and alerts (client side)",
		}),
		UI.Switch("Enable Websocket", "enable_websocket", true, {
			Confirm = "This will disable graphs and live field updates when following other atlas players.",
			ConfirmOn = "Disable",
		}),
		UI.Button("Open Changelogs", "changelogs_open", { Local = true }),
	}, { Enabled_D = true }),

	UI.Folder("Auto Rejoin", {
		UI.Switch("Auto Rejoin", "auto_rejoin", false),
		UI.Switch("Public Server Fallback", "auto_rejoin_public_fallback", true, {
			Tooltip = "Join a public server if the private server is unavailable or the original server cannot be rejoined.",
		}),
		UI.TextBox("Private Server Link", "private_server_link", "", { Local = true }),
		UI.Button("Join Private Server", "private_server_join"),
	}, { Enabled_D = true }),

	UI.Folder("User Interface", {
		UI.Switch("Slider Text Boxes", "slider_text_boxes", false),
		UI.Switch("Mobile Toggle Button", "mobile_toggle", false),
		UI.Switch("Start Minimized", "start_minimized", false, { Indent = true, ShowIf = { Id = "mobile_toggle" } }),

		UI.TextBox("Window Title", "window_title", ""),
		UI.TextBox("Window Background", "window_background", ""),
		UI.TextBox("Window Scale", "window_scale", nil, { Number = true }),
		UI.ColorPicker("Configure Color", "color", `#{Utils.OriginalColor:ToHex()}`),
	}, { Enabled_D = true }),

	UI.Folder("Anti Lag", {
		UI.Switch("Hide Tokens", "hide_tokens", false),
		UI.Switch("Only Hide Honey Tokens", "hide_honey_tokens", false, {
			Indent = true,
			ShowIf = { Id = "hide_tokens" },
		}),

		UI.Switch("Hide Particles", "hide_particles", false),
		UI.Dropdown("Hidden Particles", "hide_particles_bl", {
			"Precise Targets",
			"Flames",
			"Combo Coconuts",
			"Coconuts",
			"Lobs",
			"Bubbles",
			"Showers",
			"Star Saw",
			"Petals",
			"Triangulate",
		}, nil, { Multiple = true, Blacklist = true, Width = 250 }),

		UI.Switch("Hide Duped Tokens", "hide_duped_tokens", false),
		UI.Switch("Hide Blooms", "hide_blooms", false),
		UI.Switch("Hide Marks", "hide_marks", false),
		UI.Switch("Destroy Bees", "hide_bees", false),
		UI.Switch("Destroy Flowers", "hide_flowers", false),
		UI.Switch("Destroy Balloons", "hide_balloons", false),
		UI.Switch("Destroy Textures", "hide_textures", false, {
			Confirm = "Turn this off and rejoin to restore textures. Press again within 4 seconds to confirm.",
			ConfirmOn = "Enable",
		}),
		UI.Switch("Destroy Decorations", "hide_decorations", false, {
			Confirm = "Turn this off and rejoin to restore decorations. Press again within 4 seconds to confirm.",
			ConfirmOn = "Enable",
		}),
		UI.Switch("Hide Other Players", "hide_other_players", false),
		UI.Switch("Hide BSS UI", "hide_bss_ui", false),
		UI.Switch("Disable 3D Rendering", "pause_rendering", false, {
			Tooltip = "Stops drawing the 3D world to improve performance, farming continues",
		}),
		UI.Switch("Anti Lag", "hide_main", false),
	}, { Right = true, Enabled_D = true }),
})
