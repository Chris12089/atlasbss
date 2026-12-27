const Utils = require("@s/library/utils")

--- Button that shows and hides the window, for devices without a keyboard
return function(parent: ScreenGui, main: GuiObject): (boolean) -> ()
	const button = Instance.new("TextButton")
	button.Name = "MobileToggle"
	button.AnchorPoint = Vector2.new(0.5, 0)
	button.BorderSizePixel = 0
	button.Font = Enum.Font.GothamBold
	button.Text = "Atlas"
	button.TextColor3 = Color3.new(1, 1, 1)
	button.TextSize = 14
	button.Position = UDim2.new(0.5, 0, 0, 8)
	button.Size = UDim2.fromOffset(70, 30)
	button.Visible = false
	button.ZIndex = 10
	Utils.AddCorner(button, 5)
	Utils.BindMainColor(button)

	button.Activated:Connect(function()
		main.Visible = not main.Visible
	end)

	button.Parent = parent

	return function(enabled: boolean)
		-- without the button there would be no way to reopen the window on mobile
		if button.Visible and not enabled then
			main.Visible = true
		end

		button.Visible = enabled
	end
end
