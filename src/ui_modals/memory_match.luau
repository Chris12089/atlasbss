const Types = require("@s/types")
const Config = require("@s/core/config")
const EggTypes = require("@s/services").ReplicatedStorage.EggTypes

const Remotes = require("@s/remotes")
const GameTypes = Remotes.MemoryMatchGameTypes
const StickerTypes = Remotes.StickerTypes

const MemoryMatch = require("@s/utils/constants/memory_match")
const TitlesMap = MemoryMatch.Titles

const ShowIf = require("@s/library/show_if")

const Utils = require("@s/library/utils")
const CreateFolder = require("@s/library/elements/folder")
const CreateSwitch = require("@s/library/elements/switch")
const CreateToggle = require("@s/ui_modals/toggle")

return CreateToggle("Memory Match Items Blacklist", function(modal)
	const box = modal.Box
	const search = box.TextBox

	const switches: { [GuiObject]: string } = {}

	for name: string, data: typeof(GameTypes.Basic) in GameTypes do
		const title = TitlesMap[name]
		if not title then
			continue
		end

		--idk how to format this 😭
		const folder = CreateFolder(
			nil,
			title,
			box,
			nil,
			if name == "Basic"
				then {
					Enabled = true,
				}
				else nil
		)

		const folder_box = folder.Box
		folder.Instance.BackgroundColor3 = Utils.ModalTabsBackColor
		folder.Instance.LayoutOrder = table.find(MemoryMatch.Order, name) or 10

		const id = `memorymatch_bl_{name}`
		const saved = Config.Values[id]
		const updates: { [string]: (Types.ConfigValue) -> () } = {}

		for _, pool in data.Pool do
			const item_name = pool.Name
			const item_id = `memorymatch_bl_{name}_{item_name}`
			const enabled = type(saved) == "table" and saved[item_name] == true

			const switch = CreateSwitch(folder_box, item_name, item_id, enabled, function(_id, value)
				const config = Config.Values[id]
				assert(type(config) == "table")

				const updated = table.clone(config)
				updated[item_name] = if value then true else nil
				Config.Set(id, updated)
			end)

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

			switches[switch] = string.lower(pool.Prize.Type) .. string.lower(name)
			updates[item_name] = Config.GetUpdateEvent(item_id)
		end

		modal.Instance.Destroying:Once(Config.Subscribe(id, function(value)
			if type(value) == "table" then
				for item_name, update in updates do
					update(value[item_name] == true)
				end
			end
		end))
	end

	search:GetPropertyChangedSignal("Text"):Connect(function()
		const text = string.lower(search.Text)

		for switch, name in switches do
			ShowIf.SetVisible(switch, string.find(name, text, 1, true) ~= nil, false)
		end
	end)
end)
