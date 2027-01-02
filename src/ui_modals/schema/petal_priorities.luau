const Types = require("@s/types")
const UI = require("@s/ui_schema/builder")

const Petals = require("@s/utils/constants/petals")
const Total = #Petals

const function create(title: string, prefix: string, id: string): Types.SchemaTab
	const folders: { Types.SchemaFolder } = {}

	for _, petal in Petals do
		const key = string.lower(petal)

		const controls: { Types.SchemaItem? } = {
			UI.Switch(petal, prefix .. key, true),

			UI.Slider("Priority", prefix .. key .. "_prio", 1, Total, 1, {
				Scale = true,
				Indent = true,
				ShowIf = { Id = prefix .. key },
			}),
		}

		table.insert(folders, UI.Folder(petal, controls))
	end

	return UI.Tab(title, "", folders, id)
end

return {
	create("Bloom Priorities", "blooms_", "blooms_open"),
	create("Petal Priorities", "petals_", "petals_open"),
}
