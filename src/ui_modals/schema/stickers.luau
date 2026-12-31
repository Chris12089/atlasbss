const UI = require("@s/ui_schema/builder")

return UI.Tab("Stickers", "", {
	UI.Folder("Stickers", {
		UI.Dropdown("Stacker Stickers", "stacker_stickers", {}, nil, { Multiple = true }),
		UI.Dropdown("Discard Stickers", "discard_stickers", {}, nil, { Multiple = true }),
	}),
})
