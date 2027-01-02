const Config = require("@s/core/config")
const Utils = require("@s/library/utils")

const CreateButton = require("@s/library/elements/button")
const CreateFolder = require("@s/library/elements/folder")
const CreateToggle = require("@s/ui_modals/toggle")
const CreateSwitches = require("@s/ui_modals/switches")

const DupedTokens = require("@s/utils/constants/priority/duped")
const Tokens = require("@s/utils/constants/priority/tokens")

const folders = {
	{ Title = "Ability Tokens", Lists = { DupedTokens, Tokens.Ability } },
	{ Title = "Loot", Lists = { Tokens.Loot } },
	{ Title = "Treats", Lists = { Tokens.Treats } },
}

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

return CreateToggle("Priority Tokens", function(modal)
	const box = modal.Box
	const add_switch = CreateSwitches(box.TextBox)

	for i, data in folders do
		const folder = CreateFolder(nil, data.Title, box, nil, { Enabled = true })
		folder.Instance.BackgroundColor3 = Utils.ModalTabsBackColor
		create_buttons(folder.Box, data.Lists)

		for _, list in data.Lists do
			for _, token in list do
				const switch = add_switch(folder.Box, "priority_tokens", token.Name)
				const icon = Utils.AddSwitchIcon(switch, `rbxassetid://{token.DisplayIcon or token.Icon}`)
				if i == 1 then
					if token.Color then
						icon.BackgroundTransparency = 0
						icon.BackgroundColor3 = token.Color
					end

					if token.IconColor then
						icon.ImageColor3 = token.IconColor
					end

					const corner = Instance.new("UICorner")
					corner.CornerRadius = UDim.new(0.5, 0)
					corner.Parent = icon
				end
			end
		end
	end
end, Vector2.new(270, 200))
