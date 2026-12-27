const Types = require("@s/types")
const Config = require("@s/core/config")
const EggTypes = require("@s/services").ReplicatedStorage.EggTypes

const Remotes = require("@s/remotes")
const GameTypes = Remotes.MemoryMatchGameTypes
const StickerTypes = Remotes.StickerTypes

const ShowIf = require("@s/library/show_if")
const Utils = require("@s/library/utils")
const CreateModal = require("@s/library/elements/modal")
const CreateFolder = require("@s/library/elements/folder")
const CreateSwitch = require("@s/library/elements/switch")

const map = {
	Basic = "Memory Match",
	BadgeGuild = "Mega Memory Match",
	Night = "Night Memory Match",
	["35Zone"] = "Extreme Memory Match",
	Winter = "Winter Memory Match",
}

const order = {
	"Basic",
	"BadgeGuild",
	"Night",
	"35Zone",
	"Winter",
}

local modal_instance: Frame?

return function(library: Types.UI)
	if modal_instance then
		modal_instance:Destroy()
		modal_instance = nil
		return
	end

	const modal = CreateModal(library.Screen, library.Main, "Memory Match Items Blacklist")
	modal_instance = modal.Instance

	const box = modal.Box
	const search = box.TextBox

	const switches: { [GuiObject]: string } = {}
	const unsubscribes: { () -> () } = {}

	for name: string, data: typeof(GameTypes.Basic) in GameTypes do
		const display_name = map[name]
		if not display_name then
			continue
		end

		--idk how to format this 😭
		const folder = CreateFolder(
			nil,
			display_name,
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
		folder.Instance.LayoutOrder = table.find(order, name) or 10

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
				const icon = Instance.new("ImageLabel")
				icon.BackgroundTransparency = 1
				icon.Image = image
				icon.Position = UDim2.fromOffset(25, 0)
				icon.Size = UDim2.fromOffset(20, 20)
				icon.Parent = switch

				const label = switch.TextButton.TextLabel
				label.Position = UDim2.fromOffset(50, 0)
			end

			switches[switch] = string.lower(`{item_name} {pool.Prize.Type} {display_name} {name}`)
			const update = Config.GetUpdateEvent(item_id)
			if update then
				updates[item_name] = update
			end
		end

		const unsubscribe = Config.Subscribe(id, function(value)
			if type(value) == "table" then
				for item_name, update in updates do
					update(value[item_name] == true)
				end
			end
		end)

		table.insert(unsubscribes, unsubscribe)
	end

	search:GetPropertyChangedSignal("Text"):Connect(function()
		const text = string.lower(search.Text)

		for switch, name in switches do
			ShowIf.SetVisible(switch, string.find(name, text, 1, true) ~= nil, false)
		end
	end)

	modal.Instance.Destroying:Once(function()
		modal_instance = nil
		for _, unsubscribe in unsubscribes do
			unsubscribe()
		end
	end)
end
