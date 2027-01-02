const EggTypes = require("@s/services").ReplicatedStorage.EggTypes

const Remotes = require("@s/remotes")
const GameTypes = Remotes.MemoryMatchGameTypes
const StickerTypes = Remotes.StickerTypes

const MemoryMatch = require("@s/utils/constants/memory_match")
const TitlesMap = MemoryMatch.Titles

const Utils = require("@s/library/utils")
const CreateFolder = require("@s/library/elements/folder")
const CreateToggle = require("@s/ui_modals/toggle")
const CreateSwitches = require("@s/ui_modals/switches")

return CreateToggle("Memory Match Items Blacklist", function(modal)
	const box = modal.Box
	const add_switch = CreateSwitches(box.TextBox)

	for name: string, data: typeof(GameTypes.Basic) in GameTypes do
		const title = TitlesMap[name]
		if not title then
			continue
		end

		const folder = CreateFolder(nil, title, box, nil, { Enabled = name == "Basic" })
		folder.Instance.BackgroundColor3 = Utils.ModalTabsBackColor
		folder.Instance.LayoutOrder = table.find(MemoryMatch.Order, name) or 10

		for _, pool in data.Pool do
			const text = `{pool.Name} {pool.Prize.Type} {name}`
			const switch = add_switch(folder.Box, `memorymatch_bl_{name}`, pool.Name, text)

			const cat = pool.Prize.Category
			const sticker_type = if cat == "Sticker" then StickerTypes[pool.Prize.Type :: any] else nil
			const egg_decal = if cat == "Eggs" then EggTypes:FindFirstChild(pool.Prize.Type .. "Icon") else nil

			const image = if sticker_type
				then sticker_type.Image
				elseif egg_decal and egg_decal:IsA("Decal") then egg_decal.Texture
				else nil

			if image then
				Utils.AddSwitchIcon(switch, image)
			end
		end
	end
end)
