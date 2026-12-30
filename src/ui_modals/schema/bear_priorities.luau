const UI = require("@s/ui_schema/builder")
const Default = require("@s/utils/bear_priorities").Default

return UI.Tab("Bear Priorities", "", {
	UI.Folder("Bear Priorities", {
		UI.TextBox("Bear Priorities", "quest_bear_order", Default),
	}),
})
