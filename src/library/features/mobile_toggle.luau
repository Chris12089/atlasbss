const Utils = require("@s/library/utils")

return function(parent: ScreenGui, main: GuiObject): (boolean) -> ()
	const button = Instance.new("ImageButton")
	button.BackgroundTransparency = 1
	button.Image = "rbxasset://textures/ui/TopBar/iconBase.png"
	button.Position = UDim2.new(0.5, -22, 0, 12)
	button.Size = UDim2.fromOffset(44, 44)
	button.Visible = false
	Utils.AddCorner(button, 6)

	const icon = Instance.new("ImageLabel")
	icon.BackgroundTransparency = 1
	icon.Image = "rbxassetid://120901539385431"
	icon.Position = UDim2.fromOffset(8, 8)
	icon.Size = UDim2.fromOffset(28, 28)
	icon.Parent = button

	const drag = Instance.new("UIDragDetector")
	drag.Parent = button

	local drag_start: Vector2?

	drag.DragStart:Connect(function(position: Vector2)
		drag_start = position
	end)

	drag.DragEnd:Connect(function(position: Vector2)
		if drag_start and (position - drag_start).Magnitude < 4 then
			for _, child in parent:GetChildren() do
				if child:IsA("GuiObject") and child ~= button then
					child.Visible = not child.Visible
				end
			end
		end

		drag_start = nil
	end)

	button.Parent = parent

	return function(enabled: boolean)
		-- without the button there would be no way to reopen the window on mobile
		if not enabled then
			for _, child in parent:GetChildren() do
				if child:IsA("GuiObject") and child ~= button then
					child.Visible = not child.Visible
				end
			end
		end

		button.Visible = enabled
	end
end
