const CreateToggle = require("@s/ui_modals/toggle")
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

return CreateToggle("Changelogs", function(modal)
	const box = modal.Box
	box.TextBox:Destroy()

	for _, release in Releases do
		add_row(box, release.Version, true)

		for _, change in release.Changes do
			add_row(box, `• {change}`, false)
		end
	end
end)
