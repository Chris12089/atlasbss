const Types = require("@s/types")
const Config = require("@s/core/config")
const Folders = require("@s/ui_modals/schema/token_priority").Children
const CreateModal = require("@s/library/elements/modal")
const CreateDropdown = require("@s/library/elements/dropdown")
const CreateSwitch = require("@s/library/elements/switch")
const CreateLabel = require("@s/library/elements/label")
const AddListLayout = require("@s/library/utils").AddListLayout

local modal_instance: Frame?

const function set_value(id: string, value: Types.ConfigValue, silent: boolean?)
	Config.Set(id, value, silent)
end

return function(library: Types.UI)
	if modal_instance then
		modal_instance:Destroy()
		modal_instance = nil
		return
	end
	const modal = CreateModal(library.Screen, library.Main, "Token Priority")
	modal_instance = modal.Instance
	const box = modal.Box
	box.TextBox:Destroy()
	const group = Instance.new("Frame")
	group.AutomaticSize = Enum.AutomaticSize.Y
	group.BackgroundTransparency = 1
	group.Size = UDim2.new(1, -20, 0, 0)
	AddListLayout(group, 4)
	group.Parent = box
	const label = CreateLabel(group, "Rainbow tokens are always prioritized. Token Link is handled separately.")
	label.AutomaticSize = Enum.AutomaticSize.Y
	label.TextWrapped = true
	for _, folder in Folders do
		for _, item in folder.Children or {} do
			if item.Kind == "dropdown" then
				const saved = Config.Values[item.ID]
				const element = CreateDropdown(group, item.Title, item.ID, item.Values, saved, set_value, item.Options)
				element.Size = UDim2.new(1, 0, 0, 20)
			elseif item.Kind == "switch" then
				const element =
					CreateSwitch(group, item.Title, item.ID, Config.Values[item.ID] == true, set_value, item.Options)
				element.Size = UDim2.new(1, 0, 0, 20)
			end
		end
	end
	modal.Instance.Destroying:Once(function()
		modal_instance = nil
	end)
end
