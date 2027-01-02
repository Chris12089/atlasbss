const Types = require("@s/types")
const Config = require("@s/core/config")
const ShowIf = require("@s/library/show_if")
const Utils = require("@s/library/utils")

local label_instance: TextLabel

return function(parent: Instance, text: string, id: string?, options: Types.LabelOptions?)
	if not label_instance then
		const label = Instance.new("TextLabel")
		label_instance = label

		label.BackgroundTransparency = 1
		label.Font = Enum.Font.GothamMedium
		label.TextColor3 = Color3.new(1, 1, 1)
		label.TextSize = 13
		label.TextXAlignment = Enum.TextXAlignment.Left
		label.Size = UDim2.new(1, 0, 0, 17)
	end

	const label = label_instance:Clone()
	label.Text = text

	if id then
		const events = Config.GetEvents(id)

		Config.BindUpdate(label, id, function(new_text)
			if type(new_text) == "string" then
				label.Text = new_text
			end
		end)

		const function get_text()
			return label.Text
		end

		events.GetText = get_text
		label.Destroying:Once(function()
			if events.GetText == get_text then
				events.GetText = nil
			end
		end)
	end

	local frame = label
	if options and options.Indent then
		frame = Instance.new("Frame")
		frame.BackgroundTransparency = 1
		frame.Size = label.Size

		const icon = Instance.new("ImageLabel")
		icon.BackgroundTransparency = 1
		icon.Image = Utils.IndentIcon
		icon.Position = UDim2.fromOffset(5, 2.5)
		icon.Size = UDim2.fromOffset(12, 12)
		icon.Parent = frame

		label.Position = UDim2.fromOffset(22, 0)
		label.Size = UDim2.new(1, -22, 1, 0)
		label.Parent = frame
	end

	ShowIf.Bind(frame, options and options.ShowIf)
	frame.Parent = parent
	return label
end
