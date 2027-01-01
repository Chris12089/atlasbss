const Types = require("@s/types")
const StickerTypes = require("@s/remotes").StickerTypes

const names: { Types.StickerName } = {}

for name, def in StickerTypes do
	if
		def.CosmeticType == "Sticker"
		and not (def.Test or def.System or def.HiddenFromIndex)
		and not string.find(name, "Star Sign", 1, true)
	then
		table.insert(names, name)
	end
end

table.sort(names, function(a: Types.StickerName, b: Types.StickerName)
	const first = StickerTypes[a].SortID or math.huge
	const second = StickerTypes[b].SortID or math.huge
	return if first == second then a < b else first < second
end)

return names
