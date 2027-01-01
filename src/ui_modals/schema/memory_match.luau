const Types = require("@s/types")
const UI = require("@s/ui_schema/builder")
const MemoryMatch = require("@s/utils/constants/memory_match")
const GameTypes = require("@s/remotes").MemoryMatchGameTypes

const folders: { Types.SchemaFolder } = {}

for _, name in MemoryMatch.Order do
	const title = MemoryMatch.Titles[name]
	const data = GameTypes[name] :: typeof(GameTypes.Basic)?

	if not title or not data then
		continue
	end

	const items: { string } = {}
	for _, pool in data.Pool do
		table.insert(items, pool.Name)
	end

	const folder = UI.Folder(title, {
		UI.Dropdown("Blacklisted Items", `memorymatch_bl_{name}`, items, nil, {
			Multiple = true,
			Width = 250,
		}),
	})

	table.insert(folders, folder)
end

return UI.Tab("Memory Match Items Blacklist", "", folders, "memorymatch_bl_open")
