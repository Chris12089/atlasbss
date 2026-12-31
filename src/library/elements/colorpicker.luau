const Types = require("@s/types")
const Config = require("@s/core/config")

const Services = require("@s/services")
const GuiService = Services.GuiService

const CreateBarButton = require("@s/library/elements/button_bar")
const CreateButton = require("@s/library/elements/button")
const CreateModal = require("@s/library/elements/modal")
const CreateSlider = require("@s/library/elements/slider")
const CreateSpace = require("@s/library/elements/space")
const CreateTextBox = require("@s/library/elements/textbox")

const ShowIf = require("@s/library/show_if")
const Utils = require("@s/library/utils")
const ORIGINAL = Utils.OriginalColor
local colorpicker_instance: Frame?

const function format_rgb(color: Color3): string
	return string.format("%d, %d, %d", math.round(color.R * 255), math.round(color.G * 255), math.round(color.B * 255))
end

const function clone_colorpicker()
	if not colorpicker_instance then
		const palette = Instance.new("Frame")
		colorpicker_instance = palette

		palette.BackgroundTransparency = 1
		palette.BorderSizePixel = 0
		palette.Size = UDim2.fromOffset(180, 180)

		const drag = Instance.new("UIDragDetector")
		drag.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
		drag.Parent = palette

		const circle = Instance.new("ImageLabel")
		circle.BackgroundTransparency = 1
		circle.Image = "rbxassetid://102199950536953"
		circle.Size = UDim2.fromScale(1, 1)
		circle.Parent = palette

		const selector = Instance.new("ImageLabel")
		selector.AnchorPoint = Vector2.new(0.5, 0.5)
		selector.BackgroundTransparency = 1
		selector.Image = "rbxassetid://93079291196574"
		selector.Size = UDim2.fromOffset(20, 20)
		selector.Parent = circle
	end

	return (colorpicker_instance :: Frame & {
		read UIDragDetector: UIDragDetector,
		read ImageLabel: ImageLabel & {
			read ImageLabel: ImageLabel,
		},
	}):Clone()
end

return function(
	ui: Types.UI,
	parent: Instance,
	title: string,
	id: string,
	initial_value: string,
	on_changed: ((string, string, boolean?) -> ())?,
	options: Types.ColorPickerOptions?
)
	const ok, parsed_color = pcall(Color3.fromHex, initial_value)
	const initial_color = if ok then parsed_color else Utils.MainColor()

	const instance = CreateButton(parent, title)
	ShowIf.Bind(instance, options and options.ShowIf)

	local update_from_hsv: ((number, number, number, boolean?) -> ())?
	local modal_frame: Frame?

	local current_color = initial_color
	local current_h, current_s, current_v = initial_color:ToHSV()

	const brightness_id = `colorpicker:{id}:brightness`
	const hex_id = `colorpicker:{id}:hex`
	const rgb_id = `colorpicker:{id}:rgb`

	instance.Activated:Connect(function()
		if modal_frame then
			modal_frame:Destroy()
			modal_frame = nil

			update_from_hsv = nil
			return
		end

		const modal = CreateModal(ui.Screen, ui.Main, "Color Picker")
		modal_frame = modal.Instance

		modal.Box.TextBox:Destroy()
		CreateSpace(modal.Box, 10)

		modal.Instance.Destroying:Once(function()
			modal_frame = nil
			update_from_hsv = nil
		end)

		const inset = GuiService:GetGuiInset()
		local hex_update: (Types.ConfigValue) -> ()
		local rgb_update: (Types.ConfigValue) -> ()

		const picker = clone_colorpicker()
		const pointer = picker.ImageLabel.ImageLabel
		picker.Parent = modal.Box

		const slider = CreateSlider(modal.Box, "", brightness_id, 0, 1, current_v, function(_id, value)
			if update_from_hsv then
				update_from_hsv(current_h, current_s, value, true)
			end
		end, { Step = 0.01, NoTextBox = true })

		const update_brightness = Config.GetUpdateEvent(brightness_id)
		slider.BackgroundColor3 = Color3.new(1, 1, 1)

		for _, child in slider:GetChildren() do
			if child:IsA("GuiObject") and child.Name ~= "Drag" then
				child.Visible = false
			end
		end

		CreateTextBox(modal.Box, "Hex", hex_id, "", function(_id, value)
			if update_from_hsv and type(value) == "string" then
				const ok, parsed_color = pcall(Color3.fromHex, value)

				if ok then
					const h, s, v = parsed_color:ToHSV()
					update_from_hsv(h, s, v, true)
				else
					hex_update(`#{current_color:ToHex()}`)
				end
			end
		end)

		CreateTextBox(modal.Box, "RGB", rgb_id, "", function(_id, value)
			if update_from_hsv and type(value) == "string" then
				local r, g, b = value:match("^(%d+),%s*(%d+),%s*(%d+)$")
				r, g, b = tonumber(r), tonumber(g), tonumber(b)

				if r and g and b and r <= 255 and g <= 255 and b <= 255 then
					const color = Color3.fromRGB(r, g, b)
					const h, s, v = color:ToHSV()
					update_from_hsv(h, s, v, true)
				else
					rgb_update(format_rgb(current_color))
				end
			end
		end)

		hex_update = assert(Config.GetUpdateEvent(hex_id))
		rgb_update = assert(Config.GetUpdateEvent(rgb_id))

		Config.Events[brightness_id] = nil
		Config.Events[hex_id] = nil
		Config.Events[rgb_id] = nil

		const bright_pointer = Instance.new("ImageLabel")
		bright_pointer.AnchorPoint = Vector2.new(0.5, 0.5)
		bright_pointer.BackgroundTransparency = 1
		bright_pointer.Image = "rbxassetid://15702060640"
		bright_pointer.Size = UDim2.fromOffset(20, 20)
		bright_pointer.Parent = slider

		const uigradient = Instance.new("UIGradient")
		uigradient.Parent = slider

		local rendered_h: number?
		local rendered_s: number?
		update_from_hsv = function(h: number, s: number, v: number, notify: boolean?)
			current_h, current_s, current_v = h, s, v
			const color = Color3.fromHSV(h, s, v)
			current_color = color

			if h ~= rendered_h or s ~= rendered_s then
				rendered_h, rendered_s = h, s
				uigradient.Color = ColorSequence.new(Color3.new(), Color3.fromHSV(h, s, 1))

				const radius = s / 2
				const angle = h * 2 * math.pi - math.pi
				pointer.Position = UDim2.fromScale(0.5 + math.cos(angle) * radius, 0.5 - math.sin(angle) * radius)
			end
			bright_pointer.Position = UDim2.fromScale(v, 0.5)

			if update_brightness then
				update_brightness(v)
			end

			const hex = `#{color:ToHex()}`
			hex_update(hex)
			rgb_update(format_rgb(color))

			if notify and on_changed then
				on_changed(id, hex)
			end
		end

		picker.UIDragDetector.DragContinue:Connect(function(pos)
			if update_from_hsv then
				const rel = (pos - inset - picker.AbsolutePosition) / picker.AbsoluteSize - Vector2.new(0.5, 0.5)
				const v = rel * Vector2.new(1, -1)

				const h = (math.atan2(v.Y, v.X) + math.pi) / (2 * math.pi)
				const s = math.min(v.Magnitude * 2, 1)
				update_from_hsv(h, s, current_v, true)
			end
		end)

		update_from_hsv(current_h, current_s, current_v)
		const reset_btn = CreateBarButton(modal.Bar, "Reset", UDim2.new(1, -155, 0, 3.5))

		reset_btn.Activated:Connect(function()
			if update_from_hsv then
				const h, s, v = ORIGINAL:ToHSV()
				update_from_hsv(h, s, v, true)
			end
		end)
	end)

	Config.GetEvents(id).Update = function(new_value)
		if type(new_value) == "string" then
			const ok, parsed_color = pcall(Color3.fromHex, new_value)

			if ok and parsed_color:ToHex() ~= current_color:ToHex() then
				current_color = parsed_color
				current_h, current_s, current_v = parsed_color:ToHSV()

				if update_from_hsv then
					update_from_hsv(current_h, current_s, current_v)
				end
			end
		end
	end

	return instance
end
