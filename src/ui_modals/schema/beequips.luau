const Types = require("@s/types")
const UI = require("@s/ui_schema/builder")

const Beequips = require("@s/utils/constants/beequips")

const prefix = "bqdel_"
const folders: { Types.SchemaFolder } = {
	UI.Folder("Settings", {
		UI.Switch("Keep Waxed", "bqdel_keep_waxed", true),
	}),
}

for _, name in Beequips do
	const key = name:gsub(" ", "_"):lower()

	const controls: { Types.SchemaItem? } = {
		UI.Switch(name, prefix .. key, false),

		UI.Slider("Max Stars To Delete", prefix .. key .. "_stars", 0, 5, 2, {
			Indent = true,
			ShowIf = { Id = prefix .. key },
		}),
	}

	table.insert(folders, UI.Folder(name, controls))
end

return UI.Tab("Delete Beequips", "", folders)
