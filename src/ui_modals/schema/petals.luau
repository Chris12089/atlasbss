const Types = require("@s/types")
const UI = require("@s/ui_schema/builder")
const Petals = require("@s/utils/constants/petals")

const folders: { Types.SchemaFolder } = {}
const prefix = "petals_"

for _, petal in Petals do
	const title = petal.Name
	const key = petal.Key

	const controls: { Types.SchemaItem? } = {
		UI.Switch(title, prefix .. "type_" .. key, true),
		-- stylua: ignore
		UI.Slider("Priority", prefix .. "prio_" .. key, 1, #Petals, 1, {
			Scale = true,
			Indent = true,
			ShowIf = { Id = prefix .. "type_" .. key },
		}),
	}

	table.insert(folders, UI.Folder(title, controls))
end

return UI.Tab("Petal Priorities", "", folders)
