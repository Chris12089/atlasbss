const Types = require("@s/types")
const Config = require("@s/core/config")

const ShowIf = require("@s/library/show_if")
const Utils = require("@s/library/utils")
const CreateModal = require("@s/library/elements/modal")
const CreateFolder = require("@s/library/elements/folder")
const CreateSwitch = require("@s/library/elements/switch")

const DupedTokens = require("@s/utils/constants/priority/duped")
const Tokens = require("@s/utils/constants/priority/tokens")

const folders = {
	{ Title = "Ability Tokens", Lists = { DupedTokens, Tokens.Ability }, Icons = false },
	{ Title = "Loot", Lists = { Tokens.Loot }, Icons = true },
	{ Title = "Treats", Lists = { Tokens.Treats }, Icons = true },
}

local modal_instance: Frame?

return function(library: Types.UI)
	if modal_instance then
		modal_instance:Destroy()
		modal_instance = nil
		return
	end

	const saved = Config.State.priority_tokens
	const modal = CreateModal(library.Screen, library.Main, "Priority Tokens")
	modal_instance = modal.Instance

	const box = modal.Box
	const search = box.TextBox

	const switches: { [GuiObject]: string } = {}
	const updates: { [string]: (Types.ConfigValue) -> () } = {}

	for i, data in folders do
		const folder = CreateFolder(nil, data.Title, box, nil, { Enabled = true })
		folder.Instance.BackgroundColor3 = Utils.ModalTabsBackColor
		folder.Instance.LayoutOrder = i

		for _, list in data.Lists do
			for _, token in list do
				const name = token.Name
				const id = `priority_tokens_{name}`
				const enabled = type(saved) == "table" and saved[name] == true

				const switch = CreateSwitch(folder.Box, name, id, enabled, function(_id, value)
					const updated = table.clone(Config.State.priority_tokens)
					updated[name] = if value then true else nil
					Config.Set("priority_tokens", updated)
				end)

				if data.Icons then
					const icon = Instance.new("ImageLabel")
					icon.BackgroundTransparency = 1
					icon.Image = `rbxassetid://{token.Icon}`
					icon.Position = UDim2.fromOffset(25, 0)
					icon.Size = UDim2.fromOffset(20, 20)
					icon.Parent = switch

					const label = switch.TextButton.TextLabel
					label.Position = UDim2.fromOffset(50, 0)
				end

				updates[name] = Config.GetUpdateEvent(id)
				switches[switch] = string.lower(name)
			end
		end
	end

	search:GetPropertyChangedSignal("Text"):Connect(function()
		const text = string.lower(search.Text)

		for switch, name in switches do
			ShowIf.SetVisible(switch, string.find(name, text, 1, true) ~= nil, false)
		end
	end)

	const unsubscribe = Config.Subscribe("priority_tokens", function(value)
		if type(value) == "table" then
			for name, update in updates do
				update(value[name] == true)
			end
		end
	end)

	modal.Instance.Destroying:Once(function()
		modal_instance = nil
		unsubscribe()
	end)
end
