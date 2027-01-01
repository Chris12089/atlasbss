const Types = require("@s/types")
const UI = require("@s/ui_schema/builder")
const StickerNames = require("@s/utils/sticker_names")

const function create(title: string, id: string, open_id: string): Types.SchemaTab
	return UI.Tab(title, "", {
		UI.Folder(title, {
			UI.Dropdown(title, id, StickerNames, nil, { Multiple = true }),
		}),
	}, open_id)
end

return {
	create("Stacker Stickers", "stacker_stickers", "sticker_stacker_open"),
	create("Discard Stickers", "discard_stickers", "sticker_discard_open"),
}
