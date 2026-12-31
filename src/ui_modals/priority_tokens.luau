const Types = require("@s/types")
const Config = require("@s/core/config")

const ShowIf = require("@s/library/show_if")
const Utils = require("@s/library/utils")

const CreateButton = require("@s/library/elements/button")
const CreateModal = require("@s/library/elements/modal")
const CreateFolder = require("@s/library/elements/folder")
const CreateSwitch = require("@s/library/elements/switch")

const DupedTokens = require("@s/utils/constants/priority/duped")
const Tokens = require("@s/utils/constants/priority/tokens")

const folders = {
	{ Title = "Ability Tokens", Lists = { DupedTokens, Tokens.Ability }, Icons = true },
	{ Title = "Loot", Lists = { Tokens.Loot }, Icons = true },
	{ Title = "Treats", Lists = { Tokens.Treats }, Icons = true },
}

local modal_instance: Frame?

const function create_buttons(parent: Instance, lists: typeof(folders[1].Lists))
	const row = Instance.new("Frame")
	row.BackgroundTransparency = 1
	row.Size = UDim2.new(1, 0, 0, 20)
	Utils.AddListLayout(row, 4).FillDirection = Enum.FillDirection.Horizontal
	row.Parent = parent

	const function add(title: string, get_value: (default: boolean?) -> boolean?)
		CreateButton(row, title).Activated:Connect(function()
			const updated = table.clone(Config.State.priority_tokens)

			for _, list in lists do
				for _, token in list do
					updated[token.Name] = get_value(token.Default)
				end
			end

			Config.Set("priority_tokens", updated)
		end)
	end

	-- stylua: ignore start
	add("Enable All", function() return true end)
	add("Disable All", function() return nil end)
	add("Reset", function(default) return default end)
	-- stylua: ignore end
end

return function(library: Types.UI)
	if modal_instance then
		modal_instance:Destroy()
		modal_instance = nil
		return
	end

	const saved = Config.State.priority_tokens
	const modal = CreateModal(library.Screen, library.Main, "Priority Tokens", Vector2.new(270, 200))
	modal_instance = modal.Instance

	const box = modal.Box
	const search = box.TextBox

	const switches: { [GuiObject]: string } = {}
	const updates: { [string]: (Types.ConfigValue) -> () } = {}

	for i, data in folders do
		const folder = CreateFolder(nil, data.Title, box, nil, { Enabled = true })
		folder.Instance.BackgroundColor3 = Utils.ModalTabsBackColor
		create_buttons(folder.Box, data.Lists)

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
					icon.BackgroundTransparency = if token.Color then 0 else 1
					icon.Image = `rbxassetid://{token.DisplayIcon or token.Icon}`
					icon.Position = UDim2.fromOffset(25, 0)
					icon.Size = UDim2.fromOffset(20, 20)
					icon.Parent = switch

					if token.Color then
						icon.BackgroundColor3 = token.Color
					end

					if token.IconColor then
						icon.ImageColor3 = token.IconColor
					end

					const corner = Instance.new("UICorner")
					corner.CornerRadius = UDim.new(0.5, 0)
					corner.Parent = icon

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
