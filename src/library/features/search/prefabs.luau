const Utils = require("@s/library/utils")
const AddCorner = Utils.AddCorner
const AddPadding = Utils.AddPadding
local result_instance: any?

const function CreateContents(parent: Frame)
	const text_box = Instance.new("TextBox")
	text_box.BackgroundColor3 = Utils.ObjectColor
	text_box.BorderSizePixel = 0
	text_box.ClearTextOnFocus = false
	text_box.Font = Enum.Font.GothamMedium
	text_box.PlaceholderColor3 = Color3.fromRGB(200, 200, 200)
	text_box.PlaceholderText = "Search"
	text_box.TextColor3 = Color3.fromRGB(200, 200, 200)
	text_box.TextSize = 13
	text_box.TextXAlignment = Enum.TextXAlignment.Left
	text_box.Size = UDim2.new(1, -15, 0, 30)
	AddCorner(text_box, 4)
	AddPadding(text_box, { Left = 10, Right = 10 })
	text_box.Parent = parent

	const result_count = Instance.new("TextLabel")
	result_count.BackgroundTransparency = 1
	result_count.Font = Enum.Font.GothamMedium
	result_count.TextColor3 = Color3.fromRGB(200, 200, 200)
	result_count.TextSize = 13
	result_count.TextXAlignment = Enum.TextXAlignment.Left
	result_count.Text = "Search settings by name or section."
	result_count.Size = UDim2.new(1, -15, 0, 16)
	AddPadding(result_count, { Left = 10, Right = 10 })
	result_count.Parent = parent

	return {
		TextBox = text_box,
		TextLabel = result_count,
	}
end

const function CloneResult()
	if not result_instance then
		const button = Instance.new("TextButton")
		button.AutoButtonColor = false
		button.BackgroundColor3 = Utils.FolderColor
		button.BackgroundTransparency = 0
		button.BorderSizePixel = 0
		button.Text = ""
		button.Size = UDim2.new(1, -15, 0, 48)
		AddCorner(button, 4)

		const outline = Instance.new("UIStroke")
		outline.Name = "SelectionOutline"
		outline.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		outline.Thickness = 2
		outline.Enabled = false
		outline.Parent = button

		const title = Instance.new("TextLabel")
		title.Name = "Title"
		title.BackgroundTransparency = 1
		title.Font = Enum.Font.GothamMedium
		title.TextColor3 = Color3.fromRGB(200, 200, 200)
		title.TextSize = 15
		title.TextTruncate = Enum.TextTruncate.AtEnd
		title.TextXAlignment = Enum.TextXAlignment.Left
		title.Position = UDim2.fromOffset(10, 6)
		title.Size = UDim2.new(1, -202, 0, 18)
		title.Parent = button

		const path = Instance.new("TextLabel")
		path.Name = "Path"
		path.BackgroundTransparency = 1
		path.Font = Enum.Font.Gotham
		path.TextColor3 = Color3.fromRGB(165, 165, 165)
		path.TextTransparency = 0.1
		path.TextSize = 13
		path.TextTruncate = Enum.TextTruncate.AtEnd
		path.TextXAlignment = Enum.TextXAlignment.Left
		path.Position = UDim2.fromOffset(10, 26)
		path.Size = UDim2.new(1, -202, 0, 16)
		path.Parent = button

		const value = Instance.new("TextLabel")
		value.Name = "Value"
		value.BackgroundColor3 = Utils.ObjectLightColor
		value.BorderSizePixel = 0
		value.Font = Enum.Font.GothamMedium
		value.TextColor3 = Color3.fromRGB(200, 200, 200)
		value.TextSize = 14
		value.TextTruncate = Enum.TextTruncate.AtEnd
		value.Position = UDim2.new(1, -182, 0.25, 0)
		value.Size = UDim2.new(0, 146, 0.5, 0)
		AddPadding(value, { Left = 6, Right = 6 })
		AddCorner(value, 4)
		value.Parent = button

		const arrow = Instance.new("TextButton")
		arrow.Name = "Back"
		arrow.AutoButtonColor = false
		arrow.BackgroundTransparency = 1
		arrow.Text = ""
		arrow.Position = UDim2.new(1, -26, 0.5, -8)
		arrow.Size = UDim2.fromOffset(16, 16)
		arrow.Parent = button

		for i = 1, 2 do
			const stroke = Instance.new("Frame")
			stroke.Name = "Stroke"
			stroke.AnchorPoint = Vector2.new(0.5, 0.5)
			stroke.BackgroundColor3 = Color3.fromRGB(165, 170, 178)
			stroke.BorderSizePixel = 0
			stroke.Rotation = if i == 1 then 231 else 129
			stroke.Position = UDim2.fromOffset(8, if i == 1 then 6 else 10)
			stroke.Size = UDim2.fromOffset(6, 1)
			stroke.Parent = arrow
		end

		result_instance = button
	end

	return (result_instance :: TextButton & {
		read SelectionOutline: UIStroke,
		read Title: TextLabel,
		read Path: TextLabel,
		read Value: TextLabel,
		read Back: TextButton,
	}):Clone()
end

return {
	CreateContents = CreateContents,
	CloneResult = CloneResult,
}
