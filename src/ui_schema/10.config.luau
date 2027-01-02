const UI = require("@s/ui_schema/builder")
const State = require("@s/state")

const Autoload = require("@s/features/config/autoload")
const Utils = require("@s/features/config/files")

return UI.Tab("Config", "rbxassetid://10747372167", {
	UI.Folder("Config", {
		UI.Label("Loaded config: ?", "config_loaded"),
		UI.Dropdown("Select config", "config_select", nil, nil, { Values = Utils.ListConfigs }),
		UI.Button("Load config", "config_load"),
		UI.Button("Duplicate config", "config_duplicate"),
		UI.Button("Save to config", "config_save", {
			Confirm = function()
				return `Press again to save to {State.SelectedConfig}`
			end,
		}),
		UI.Button("Delete config", "config_delete", {
			Confirm = function()
				return `Press again to delete {State.SelectedConfig}`
			end,
		}),
	}, { Enabled = true }),

	UI.Folder("Create & Rename", {
		UI.TextBox("Create new config", "config_create", nil, { Clear = true }),
		UI.TextBox("Rename selected config", "config_rename", nil, { Clear = true }),
	}, { Enabled = true }),

	UI.Folder("Autoload", {
		UI.Label("Autoload profile: ?", "profile_current"),
		UI.Dropdown("Select profile", "profile_select", nil, nil, { Values = Autoload.GetMap, Width = 280 }),
		UI.TextBox("Add profile (username)", "profile_add", nil, { Clear = true }),
		UI.Button("Set config for profile", "profile_set"),
		UI.Button("Delete profile", "profile_delete", {
			Confirm = function()
				return `Press again to delete {State.SelectedProfile.Username}`
			end,
		}),
	}, { Right = true, Enabled_D = true }),

	UI.Folder("Import & Export", {
		UI.Label("Not saved/imported:"),
		UI.Label("- Webhook URL, Dashboard API key"),
		UI.Label("- Sticker discard and bq discard"),
		UI.Button("Export config to clipboard", "config_export", { Local = true }),
		UI.Label("This will replace your loaded config"),
		UI.TextBox("Import config", "config_import", nil, { Clear = true }),
	}, { Right = true, Enabled_D = true }),
})
