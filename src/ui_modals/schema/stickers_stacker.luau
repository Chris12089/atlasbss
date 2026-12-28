const UI = require("@s/ui_schema/builder")
const GetStickerNames = require("@s/utils/sticker_names")

return UI.Tab("Stacker Stickers", "", {
	UI.Folder("Stacker Stickers", {
		UI.Dropdown("Stacker Stickers", "stacker_stickers", GetStickerNames(), nil, { Multiple = true }),
	}),
}, "sticker_stacker_open")
