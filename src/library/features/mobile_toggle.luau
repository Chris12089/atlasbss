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
	const hidden: { GuiObject } = {}

	const function show()
		for _, child in hidden do
			child.Visible = true
		end

		table.clear(hidden)
		main.Visible = true
	end

	const function hide()
		for _, child in parent:GetChildren() do
			if child:IsA("GuiObject") and child ~= button and child.Visible then
				child.Visible = false
				table.insert(hidden, child)
			end
		end
	end

	--the keybinds only show the main window
	main:GetPropertyChangedSignal("Visible"):Connect(function()
		if main.Visible then
			show()
		end
	end)

	drag.DragStart:Connect(function(position: Vector2)
		drag_start = position
	end)

	drag.DragEnd:Connect(function(position: Vector2)
		if drag_start and (position - drag_start).Magnitude < 4 then
			if main.Visible then
				hide()
			else
				show()
			end
		end

		drag_start = nil
	end)

	button.Parent = parent

	return function(enabled: boolean)
		-- without the button there would be no way to reopen the window on mobile
		if button.Visible and not enabled then
			show()
		end

		button.Visible = enabled
	end
end
