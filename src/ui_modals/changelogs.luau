const Types = require("@s/types")
const CreateModal = require("@s/library/elements/modal")
const Releases = require("@s/ui_modals/schema/changelogs")

const function add_row(box: ScrollingFrame, text: string, heading: boolean)
	const label = Instance.new("TextLabel")
	label.AutomaticSize = Enum.AutomaticSize.Y
	label.BackgroundTransparency = 1
	label.Font = if heading then Enum.Font.GothamBold else Enum.Font.GothamMedium
	label.TextColor3 = Color3.new(1, 1, 1)
	label.TextSize = if heading then 14 else 13
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextWrapped = true
	label.Text = text
	label.Size = UDim2.new(1, 0, 0, if heading then 22 else 17)
	label.Parent = box
end

local modal_instance: Frame?

return function(library: Types.UI)
	if modal_instance then
		modal_instance:Destroy()
		modal_instance = nil
		return
	end

	const modal = CreateModal(library.Screen, library.Main, "Changelogs")
	const instance = modal.Instance
	modal_instance = instance
	instance.Destroying:Once(function()
		if modal_instance == instance then
			modal_instance = nil
		end
	end)

	const box = modal.Box
	box.TextBox:Destroy()

	for _, release in Releases do
		add_row(box, release.Version, true)

		for _, change in release.Changes do
			add_row(box, `• {change}`, false)
		end
	end
end
