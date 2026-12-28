const UI = require("@s/ui_schema/builder")
const GetStickerNames = require("@s/utils/sticker_names")

return UI.Tab("Discard Stickers", "", {
	UI.Folder("Discard Stickers", {
		UI.Dropdown("Discard Stickers", "discard_stickers", GetStickerNames(), nil, { Multiple = true }),
	}),
}, "sticker_discard_open")
