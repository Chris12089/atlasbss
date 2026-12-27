const Types = require("@s/types")
const Config = require("@s/core/config")
const Folders = require("@s/ui_modals/schema/quest_priority").Children
const CreateModal = require("@s/library/elements/modal")
const CreateSlider = require("@s/library/elements/slider")
const CreateLabel = require("@s/library/elements/label")
const AddListLayout = require("@s/library/utils").AddListLayout

local current: Frame?

return function(library: Types.UI)
	if current then
		current:Destroy()
		current = nil
		return
	end
	const modal = CreateModal(library.Screen, library.Main, "Bear Priority")
	current = modal.Instance
	const box = modal.Box
	box.TextBox:Destroy()
	const group = Instance.new("Frame")
	group.AutomaticSize = Enum.AutomaticSize.Y
	group.BackgroundTransparency = 1
	group.Size = UDim2.new(1, -20, 0, 0)
	AddListLayout(group, 4)
	group.Parent = box
	CreateLabel(group, "Lower numbers are completed first.")
	for _, folder in Folders do
		for _, item in folder.Children or {} do
			if item.Kind == "slider" then
				const saved = Config.Values[item.ID]
				const initial = if type(saved) == "number" then saved else item.Default or item.Min
				const slider = CreateSlider(
					group,
					item.Title,
					item.ID,
					item.Min,
					item.Max,
					initial,
					function(id, value, silent)
						Config.Set(id, value, silent)
					end,
					item.Options
				)
				slider.Size = UDim2.new(1, 0, 0, 20)
			end
		end
	end
	modal.Instance.Destroying:Once(function()
		current = nil
	end)
end
