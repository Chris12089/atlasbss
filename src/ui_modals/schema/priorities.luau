const Types = require("@s/types")
const UI = require("@s/ui_schema/builder")

const Petals = require("@s/utils/constants/petals")
const Lobs = require("@s/utils/constants/lobs")

const lob_names: { string } = {}
for _, lob in Lobs do
	table.insert(lob_names, lob.Name)
end

const function create(title: string, prefix: string, id: string, names: { string }): Types.SchemaTab
	const folders: { Types.SchemaFolder } = {}

	for _, name in names do
		const key = prefix .. name:gsub(" ", "_"):lower()

		const controls: { Types.SchemaItem? } = {
			UI.Switch(name, key, true),

			UI.Slider("Priority", key .. "_prio", 1, #names, 1, {
				Scale = true,
				Indent = true,
				ShowIf = { Id = key },
			}),
		}

		table.insert(folders, UI.Folder(name, controls))
	end

	return UI.Tab(title, "", folders, id)
end

return {
	create("Bloom Priorities", "blooms_", "blooms_open", Petals),
	create("Petal Priorities", "petals_", "petals_open", Petals),
	create("Lob Priorities", "lobs_", "lobs_open", lob_names),
}
