const UI = require("@s/ui_schema/builder")

return UI.Tab("Favorites", "rbxassetid://10734966248", {
	UI.Folder("Pinned Settings", {
		UI.Label("Select settings, then tap a shortcut to open one."),
		UI.Dropdown("Pin Settings", "favorite_settings", nil, nil, { Multiple = true, Full = true }),
	}, { Enabled = true }),
})
