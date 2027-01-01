const Types = require("@s/types")
const UI = require("@s/ui_schema/builder")

const Lobs = require("@s/utils/constants/lobs")
const Total = #Lobs

const folders: { Types.SchemaFolder } = {}
const prefix = "lobs_"

for _, lob in Lobs do
	const name = lob.Name
	const key = name:gsub(" ", "_"):lower()

	const controls: { Types.SchemaItem? } = {
		UI.Switch(name, prefix .. key, true),

		UI.Slider("Priority", prefix .. key .. "_prio", 1, Total, 1, {
			Scale = true,
			Indent = true,
			ShowIf = { Id = prefix .. key },
		}),
	}

	table.insert(folders, UI.Folder(name, controls))
end

return UI.Tab("Lob Priorities", "", folders, "lobs_open")
