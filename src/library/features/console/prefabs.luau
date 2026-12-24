const Utils = require("@s/library/utils")
const CreateBarButton = require("@s/library/elements/button_bar")

local log_label_instance: TextLabel?

const function create_action_button(parent: GuiObject, name: string, x: number): TextButton
	const button = CreateBarButton(parent, name, UDim2.fromOffset(x, 2))
	button.Name = name .. "Button"
	button.BackgroundTransparency = 0
	button.Size = UDim2.fromOffset(60, 20)
	return button
end

const function CreateConsole()
	const main = Instance.new("Frame")
	main.Active = true
	main.BackgroundColor3 = Utils.BackgroundColor
	main.BackgroundTransparency = 0.05
	main.BorderSizePixel = 0
	main.ClipsDescendants = true
	main.Visible = false
	Utils.AddCorner(main, 5)

	const controls = Instance.new("Frame")
	controls.Name = "Controls"
	controls.BackgroundTransparency = 1
	controls.Position = UDim2.fromOffset(5, 29)
	controls.Size = UDim2.new(1, -10, 0, 24)
	controls.Parent = main

	const box = Instance.new("ScrollingFrame")
	box.AutomaticCanvasSize = Enum.AutomaticSize.XY
	box.BackgroundTransparency = 1
	box.BorderSizePixel = 0
	box.CanvasSize = UDim2.new()
	box.ElasticBehavior = Enum.ElasticBehavior.Never
	box.ScrollBarThickness = 6
	box.ScrollingDirection = Enum.ScrollingDirection.XY
	box.Position = UDim2.fromOffset(5, 58)
	box.Size = UDim2.new(1, -10, 1, -63)
	const layout = Utils.AddListLayout(box, 4)
	box.Parent = main

	return {
		Main = main,
		Box = box,
		Layout = layout,
		CopyButton = create_action_button(controls, "Copy", 0),
		ClearButton = create_action_button(controls, "Clear", 64),
	}
end

const function CloneLogLabel(): TextLabel
	-- stylua: ignore start
	const instance = log_label_instance
	if instance then return instance:Clone() end
	-- stylua: ignore end

	const label = Instance.new("TextLabel")
	label.AutomaticSize = Enum.AutomaticSize.X
	label.BackgroundTransparency = 1
	label.Font = Enum.Font.Ubuntu
	label.RichText = true
	label.TextSize = 14
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Size = UDim2.fromOffset(0, 15)

	log_label_instance = label
	return label:Clone()
end

return {
	CreateConsole = CreateConsole,
	CloneLogLabel = CloneLogLabel,
}
