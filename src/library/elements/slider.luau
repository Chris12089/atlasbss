const Types = require("@s/types")
const Config = require("@s/core/config")
const GetSliderValue = Config.GetSliderValue

const ShowIf = require("@s/library/show_if")
const Utils = require("@s/library/utils")
const AddCorner = Utils.AddCorner

const TEXT_BOX_WIDTH = 56
local slider_instance: Frame?

const function clone_slider()
	if not slider_instance then
		const frame = Instance.new("Frame")
		slider_instance = frame

		frame.BackgroundColor3 = Utils.ObjectColor
		frame.BorderSizePixel = 0
		frame.Size = UDim2.new(1, 0, 0, 20)
		AddCorner(frame, 4)

		const indicator = Instance.new("Frame")
		indicator.BackgroundColor3 = Utils.ObjectLightColor
		indicator.BorderSizePixel = 0
		indicator.Size = UDim2.fromOffset(0, 20)
		AddCorner(indicator, 4)
		indicator.Parent = frame

		const title = Instance.new("TextLabel")
		title.Name = "Title"
		title.BackgroundTransparency = 1
		title.Font = Enum.Font.GothamBold
		title.TextColor3 = Color3.fromRGB(200, 200, 200)
		title.TextSize = 13
		title.TextXAlignment = Enum.TextXAlignment.Left
		title.Position = UDim2.fromOffset(10, 0)
		title.Size = UDim2.new(1, -10 - TEXT_BOX_WIDTH - 6, 0, 20)
		title.Parent = frame

		const value = title:Clone()
		value.Name = "Value"
		value.TextXAlignment = Enum.TextXAlignment.Right
		value.Text = "0"
		value.Position = UDim2.new(1, -TEXT_BOX_WIDTH, 0, 0)
		value.Size = UDim2.fromOffset(TEXT_BOX_WIDTH - 10, 20)
		value.Parent = frame
		title.TextTruncate = Enum.TextTruncate.AtEnd

		const drag_frame = Instance.new("Frame")
		drag_frame.Name = "Drag"
		drag_frame.BackgroundTransparency = 1
		drag_frame.Size = UDim2.fromScale(1, 1)
		drag_frame.Parent = frame

		const drag = Instance.new("UIDragDetector")
		drag.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
		drag.DragStyle = Enum.UIDragDetectorDragStyle.TranslateLine
		drag.Parent = drag_frame

		const input = Instance.new("TextBox")
		input.BackgroundColor3 = Utils.ObjectLightColor
		input.BorderSizePixel = 0
		input.ClearTextOnFocus = false
		input.Font = title.Font
		input.TextColor3 = title.TextColor3
		input.TextSize = title.TextSize
		input.Size = UDim2.fromOffset(TEXT_BOX_WIDTH - 4, 16)
		input.Position = UDim2.new(1, -TEXT_BOX_WIDTH + 2, 0, 2)
		AddCorner(input, 4)
		input.Parent = frame
	end

	return (slider_instance :: Frame & {
		read UICorner: UICorner,
		read Drag: Frame & {
			read UIDragDetector: UIDragDetector,
		},
		read Frame: Frame & {
			read UICorner: UICorner,
		},
		read Title: TextLabel,
		read Value: TextLabel,
		read TextBox: TextBox,
	}):Clone()
end

return function(
	parent: Instance,
	title: string,
	id: string,
	min: number,
	max: number,
	initial_value: number,
	on_changed: ((string, number, boolean?) -> ())?,
	options: Types.SliderOptions?
)
	const instance = clone_slider()
	const indicator = instance.Frame
	const value_label = instance.Value

	const drag_frame = instance.Drag
	const text_box = instance.TextBox

	instance.Title.Text = title

	const indent = if options then options.Indent else nil
	const scale = if options then options.Scale else nil
	const step = if options then options.Step else nil
	const release = if options then options.Release else nil

	local current_value: number? = nil
	local current_ratio = 0

	const function apply_indicator_size()
		if scale then
			indicator.Size = UDim2.new(current_ratio, drag_frame.Size.X.Offset * current_ratio, 0, 20)
		else
			indicator.Size = UDim2.fromOffset(current_ratio * drag_frame.AbsoluteSize.X, 20)
		end
	end

	const function set_value(value: number, notify: boolean?)
		-- stylua: ignore start
		const rounded = GetSliderValue(value, min, max, step)
		if rounded == current_value then return end
		-- stylua: ignore end

		current_value = rounded
		value_label.Text = tostring(rounded)
		text_box.Text = value_label.Text

		current_ratio = if rounded == max then 1 else math.clamp((rounded - min) / (max - min), 0, 1)
		apply_indicator_size()

		if notify and on_changed then
			on_changed(id, rounded)
		end
	end

	const drag = drag_frame.UIDragDetector
	local drag_start, size_start

	drag.DragStart:Connect(function()
		drag_start = drag_frame.AbsolutePosition.X
		size_start = drag_frame.AbsoluteSize.X
	end)

	drag.DragContinue:Connect(function(position: Vector2)
		if drag_start and size_start and size_start > 0 then
			const progress = math.clamp((position.X - drag_start) / size_start, 0, 1)
			set_value(min + progress * (max - min), not release)
		end
	end)

	if release and on_changed then
		drag.DragEnd:Connect(function()
			on_changed(id, current_value or min)
		end)
	end

	text_box.FocusLost:Connect(function()
		const value = tonumber(text_box.Text)
		if value and math.abs(value) < math.huge then
			set_value(value, true)
		end
		text_box.Text = value_label.Text
	end)

	if not scale then
		drag_frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(apply_indicator_size)
	end
	set_value(initial_value)

	if not (options and options.NoTextBox) then
		const function update_textbox(new_value)
			const show = new_value == true
			drag_frame.Size = UDim2.new(1, if show then -TEXT_BOX_WIDTH - 2 else 0, 1, 0)

			value_label.Visible = not show
			text_box.Visible = show
			apply_indicator_size()
		end

		update_textbox(Config.State.slider_text_boxes)
		instance.Destroying:Once(Config.Subscribe("slider_text_boxes", update_textbox))
	end

	Config.BindUpdate(instance, id, function(new_value)
		if type(new_value) == "number" then
			set_value(new_value)
		end
	end)

	local row: Frame = instance
	if indent then
		row = Instance.new("Frame")
		row.BackgroundTransparency = 1
		row.Size = instance.Size

		const icon = Instance.new("ImageLabel")
		icon.BackgroundTransparency = 1
		icon.Image = Utils.IndentIcon
		icon.Position = UDim2.fromOffset(5, 4)
		icon.Size = UDim2.fromOffset(12, 12)
		icon.Parent = row

		instance.Position = UDim2.fromOffset(22, 0)
		instance.Size = UDim2.new(1, -22, 1, 0)
		instance.Parent = row
	end

	ShowIf.Bind(row, options and options.ShowIf)
	row.Parent = parent
	return row
end
