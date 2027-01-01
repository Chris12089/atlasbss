const Utils = require("@s/library/utils")
const AddCorner = Utils.AddCorner

const Services = require("@s/services")
const TweenService = Services.TweenService
const PreRender = Services.RunService.PreRender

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
	title.TextTruncate = Enum.TextTruncate.AtEnd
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

return function(parent: GuiObject, title: string, on_toggle: (boolean) -> Tween?)
	const Bar = clone_bar()
	Utils.BindMainColor(Bar)

	const title_label = Bar.TextLabel
	title_label.Text = title

	do -- Drag
		const drag = Instance.new("UIDragDetector")
		drag.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
		drag.Parent = Bar

		local drag_start: Vector2?
		local position_start: UDim2?
		local next_position: UDim2?

		const function get_position(position: Vector2): UDim2?
			if drag_start and position_start then
				const delta = position - drag_start
				return position_start + UDim2.fromOffset(delta.X, delta.Y)
			end
			return nil
		end

		const function apply_position()
			if next_position then
				parent.Position = next_position
				next_position = nil
			end
		end

		drag.DragStart:Connect(function(position: Vector2)
			drag_start = position
			position_start = parent.Position
			next_position = nil
		end)

		drag.DragContinue:Connect(function(position: Vector2)
			const scheduled = next_position ~= nil
			next_position = get_position(position)

			if next_position and not scheduled then
				PreRender:Once(apply_position)
			end
		end)

		drag.DragEnd:Connect(function(position: Vector2)
			next_position = get_position(position)
			apply_position()

			drag_start = nil
			position_start = nil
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
