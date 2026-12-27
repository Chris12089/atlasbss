const UI = require("@s/ui_schema/builder")
const Priority = require("@s/features/token_priority")

return UI.Tab("Token Priority", "", {
	UI.Folder("Token Priority", {
		UI.Dropdown("Autofarm Priority", "priority", Priority.Options, nil, { Multiple = true, Width = 250 }),
		UI.Dropdown("Loot Priority", "priority_loot", Priority.Options, nil, { Multiple = true, Width = 250 }),
		UI.Switch("Ignore Honey Tokens", "ignore_honey_tokens", false),
	}),
})
