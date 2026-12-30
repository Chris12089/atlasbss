const Types = require("@s/types")
const UI = require("@s/ui_schema/builder")
const GameTypes = require("@s/remotes").MemoryMatchGameTypes

const folders: { Types.SchemaFolder } = {}

for name: string, data: typeof(GameTypes.Basic) in GameTypes do
	const folder = UI.Folder(name, {
		UI.Dropdown("Blacklisted Items", `memorymatch_bl_{name}`, {}, nil, {
			Multiple = true,
			Width = 250,
		}),
		UI.Dropdown("Rare Hunt Items", `memorymatch_rare_{name}`, {}, nil, {
			Multiple = true,
			Width = 250,
		}),
	})

	table.insert(folders, folder)
end

return UI.Tab("Memory Match Items Blacklist", "", folders)
