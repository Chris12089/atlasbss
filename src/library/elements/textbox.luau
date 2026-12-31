const Types = require("@s/types")
const Config = require("@s/core/config")

const ShowIf = require("@s/library/show_if")
const Utils = require("@s/library/utils")
const AddCorner = Utils.AddCorner
local textbox_instance: Frame?

const function clone_textbox()
	if not textbox_instance then
		const frame = Instance.new("Frame")
		textbox_instance = frame

		frame.BackgroundColor3 = Utils.ObjectColor
		frame.BorderSizePixel = 0
		frame.Size = UDim2.new(1, -15, 0, 20)
		AddCorner(frame, 4)

		const textbox = Instance.new("TextBox")
		textbox.BackgroundTransparency = 1
		textbox.ClearTextOnFocus = false
		textbox.Font = Enum.Font.GothamBold
		textbox.MultiLine = false
		textbox.PlaceholderColor3 = Color3.fromRGB(200, 200, 200)
		textbox.TextColor3 = Color3.fromRGB(200, 200, 200)
		textbox.TextSize = 13
		textbox.TextXAlignment = Enum.TextXAlignment.Left
		textbox.Text = ""
		textbox.Position = UDim2.fromOffset(10, 0)
		textbox.Size = UDim2.new(1, -10, 1, 0)
		textbox.Parent = frame
	end

	return (textbox_instance :: Frame & {
		read UICorner: UICorner,
		read TextBox: TextBox,
	}):Clone()
end

return function(
	parent: Instance,
	placeholder: string,
	id: string,
	initial_value: unknown,
	on_changed: ((string, string | number, boolean?) -> ())?,
	options: Types.TextBoxOptions?
)
	const instance = clone_textbox()
	const textbox = instance.TextBox

	const width = if options then options.Width else nil
	const number_mode = if options then options.Number else nil
	const clear_mode = if options then options.Clear else nil
	const clear_after_submit = options and options.ClearAfterSubmit
	if clear_after_submit then
		textbox.PlaceholderText = placeholder
	end

	if width then
		instance.Size = UDim2.fromOffset(width, 20)
	end

	local text = if initial_value == nil then "" else tostring(initial_value)

	const function render_text(editing: boolean)
		if clear_after_submit then
			textbox.Text = ""
			return
		end

		textbox.Text = if editing
			then text
			elseif text == "" then placeholder
			elseif Config.IsPrivate(id) then `{placeholder}: [hidden]`
			else `{placeholder}: {text}`
	end

	-- stylua: ignore start
	render_text(false)
	textbox.Focused:Connect(function() render_text(true) end)
	-- stylua: ignore end

	textbox.FocusLost:Connect(function(entered: boolean)
		-- An untouched field keeps the saved value. Submit an empty field to reset it.
		if clear_after_submit and not entered and textbox.Text == "" then
			return
		end

		const value = if number_mode then tonumber(textbox.Text) else textbox.Text
		if value then
			text = tostring(value)
			if on_changed then
				on_changed(id, value)
			end
		end

		-- stylua: ignore
		if clear_mode then text = "" end
		render_text(false)
	end)

	Config.BindUpdate(instance, id, function(new_value)
		if clear_mode or clear_after_submit then
			return
		end

		if new_value == nil then
			text = ""
		elseif number_mode then
			const parsed = tonumber(new_value)
			text = if parsed then tostring(parsed) else ""
		else
			text = tostring(new_value)
		end

		render_text(textbox:IsFocused())
	end)

	local frame = instance
	if options and options.Indent then
		frame = Instance.new("Frame")
		frame.BackgroundTransparency = 1
		frame.Size = if width then UDim2.fromOffset(width + 22, 20) else instance.Size

		const icon = Instance.new("ImageLabel")
		icon.BackgroundTransparency = 1
		icon.Image = Utils.IndentIcon
		icon.Position = UDim2.fromOffset(5, 4)
		icon.Size = UDim2.fromOffset(12, 12)
		icon.Parent = frame

		instance.Position = UDim2.fromOffset(22, 0)
		instance.Size = UDim2.new(1, -22, 1, 0)
		instance.Parent = frame
	end

	ShowIf.Bind(frame, options and options.ShowIf)
	frame.Parent = parent
	return frame
end
