const Utils = require("@s/library/utils")
const AddCorner = Utils.AddCorner

const TweenService = require("@s/services").TweenService
local bar_instance: BarInstance?

export type BarInstance = Frame & {
	read UICorner: UICorner,
	read UIDragDetector: UIDragDetector,
	read TextLabel: TextLabel,
	read ImageButton: ImageButton,
}

const function clone_bar()
	if bar_instance then
		return bar_instance:Clone()
	end

	const bar = Instance.new("Frame") :: BarInstance
	bar.Name = "Bar"
	bar.Active = true
	bar.BorderSizePixel = 0
	bar.ClipsDescendants = true
	const corner = AddCorner(bar, 4)
	corner.BottomLeftRadius = UDim.new(0, 0)
	corner.BottomRightRadius = UDim.new(0, 0)
	bar.Size = UDim2.new(1, 0, 0, 25)

	const title = Instance.new("TextLabel")
	title.BackgroundTransparency = 1
	title.Font = Enum.Font.GothamBold
	title.TextColor3 = Color3.new(1, 1, 1)
	title.TextSize = 14
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Position = UDim2.fromOffset(10, -1.5)
	title.Size = UDim2.new(1, -45, 1, 0)
	title.Parent = bar

	const indicator = Instance.new("ImageButton")
	indicator.BackgroundTransparency = 1
	indicator.Image = Utils.Indicator
	indicator.Rotation = 90
	indicator.Position = UDim2.new(1, -25, 0, 2.5)
	indicator.Size = UDim2.fromOffset(20, 20)
	indicator.Parent = bar

	bar_instance = bar
	return bar:Clone()
end

return function(parent: GuiObject, title: string, on_toggle: (boolean) -> Tween?, preview_screen: ScreenGui?)
	const Bar = clone_bar()
	Utils.BindMainColor(Bar)

	const title_label = Bar.TextLabel
	title_label.Text = title

	do -- Drag
		const drag = Instance.new("UIDragDetector")
		drag.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
		drag.Parent = Bar

		local drag_start, position_start
		local preview: Frame?

		const function clear_drag()
			drag_start = nil
			position_start = nil

			if preview then
				preview:Destroy()
				preview = nil
			end
		end

		if preview_screen then
			parent:GetPropertyChangedSignal("Visible"):Connect(function()
				if not parent.Visible then
					clear_drag()
				end
			end)

			preview_screen:GetPropertyChangedSignal("Enabled"):Connect(function()
				if not preview_screen.Enabled then
					clear_drag()
				end
			end)

			Bar.Destroying:Once(clear_drag)
		end

		const function get_position(position: Vector2): UDim2?
			if drag_start and position_start then
				const delta = position - drag_start
				return position_start + UDim2.fromOffset(delta.X, delta.Y)
			end
			return nil
		end

		drag.DragStart:Connect(function(position: Vector2)
			clear_drag()
			drag_start = position
			position_start = parent.Position

			if preview_screen then
				const outline = Instance.new("Frame")
				outline.BackgroundTransparency = 1
				outline.AnchorPoint = parent.AnchorPoint
				outline.Position = parent.Position
				outline.Size = parent.Size
				AddCorner(outline, 5)

				const stroke = Instance.new("UIStroke")
				stroke.Color = Color3.fromRGB(170, 195, 235)
				stroke.Thickness = 2
				stroke.Parent = outline

				outline.Parent = preview_screen
				preview = outline
			end
		end)

		drag.DragContinue:Connect(function(position: Vector2)
			const next_position = get_position(position)
			const target = preview or parent

			if next_position and target.Position ~= next_position then
				target.Position = next_position
			end
		end)

		drag.DragEnd:Connect(function(position: Vector2)
			const next_position = get_position(position)
			clear_drag()

			if next_position then
				parent.Position = next_position
			end
		end)
	end

	local collapsed = false
	const ui_corner = Bar.UICorner
	const indicator = Bar.ImageButton

	const function SetCollapsed(value: boolean)
		-- stylua: ignore start
		if collapsed == value then return end
		collapsed = value
		-- stylua: ignore end

		TweenService:Create(indicator, Utils.Tween12, {
			Rotation = if collapsed then 180 else 90,
		}):Play()

		ui_corner.BottomLeftRadius = UDim.new(0, if collapsed then 4 else 0)
		ui_corner.BottomRightRadius = UDim.new(0, if collapsed then 4 else 0)
		on_toggle(collapsed)
	end

	indicator.Activated:Connect(function()
		SetCollapsed(not collapsed)
	end)

	Bar.Parent = parent
	return Bar, SetCollapsed
end
