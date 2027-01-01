const Utils = require("@s/library/utils")
local button_instance: TextButton

return function(parent: GuiObject, text: string, x: UDim)
	if not button_instance then
		const button = Instance.new("TextButton")
		button_instance = button

		button.AutoButtonColor = true
		button.BackgroundColor3 = Utils.ObjectColor
		button.BackgroundTransparency = 0.35
		button.BorderSizePixel = 0
		button.Font = Enum.Font.GothamBold
		button.TextColor3 = Color3.new(1, 1, 1)
		button.TextSize = 12
		button.AnchorPoint = Vector2.new(0, 0.5)
		button.Size = UDim2.fromOffset(60, 20)
		Utils.AddCorner(button, 4)
	end

	const button = button_instance:Clone()
	button.Text = text
	button.Position = UDim2.new(x, UDim.new(0.5, 0))

	const title = parent:FindFirstChildOfClass("TextLabel")
	if title and x.Scale == 1 then
		const limit = x.Offset - title.Position.X.Offset - 5
		title.Size = UDim2.new(1, math.min(title.Size.X.Offset, limit), 1, 0)
	end

	button.Parent = parent
	return button
end
