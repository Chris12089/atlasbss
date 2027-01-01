const UI = require("@s/ui_schema/builder")
const Default = require("@s/utils/farm_priorities").Default

return UI.Tab("Farming Priorities", "", {
	UI.Folder("Farming Priorities", {
		UI.TextBox("Farming Priorities", "farm_priorities", Default),
	}),
}, "farm_priorities_open")
