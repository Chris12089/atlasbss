const Types = require("@s/types")
const UI = require("@s/ui_schema/builder")
const Titles = require("@s/utils/constants/memory_match")
const GameTypes = require("@s/remotes").MemoryMatchGameTypes

const folders: { Types.SchemaFolder } = {}

for name: string, data: typeof(GameTypes.Basic) in GameTypes do
	const names: { string } = {}
	for _, pool in data.Pool do
		table.insert(names, pool.Name)
	end

	const folder = UI.Folder(Titles[name] or name, {
		UI.Dropdown("Blacklisted Items", `memorymatch_bl_{name}`, names, nil, {
			Multiple = true,
			Width = 250,
		}),
	})

	table.insert(folders, folder)
end

table.sort(folders, function(a: Types.SchemaFolder, b: Types.SchemaFolder)
	return a.Title < b.Title
end)

return UI.Tab("Memory Match Items Blacklist", "", folders, "memorymatch_bl_open")
