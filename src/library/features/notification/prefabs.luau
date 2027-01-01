const Utils = require("@s/library/utils")

const BUTTON = Color3.fromRGB(44, 47, 61)
const MUTED = Color3.fromRGB(167, 174, 187)
const GAP = 8

const function label(parent: Instance, name: string, font: Enum.Font, size: number): TextLabel
	const text = Instance.new("TextLabel")
	text.Name = name
	text.BackgroundTransparency = 1
	text.Font = font
	text.TextColor3 = Color3.new(1, 1, 1)
	text.TextSize = size
	text.TextXAlignment = Enum.TextXAlignment.Left
	text.TextYAlignment = Enum.TextYAlignment.Top
	text.Text = ""
	text.Parent = parent
	return text
end

const function row(parent: Instance, name: string, height: number): Frame
	const frame = Instance.new("Frame")
	frame.Name = name
	frame.BackgroundTransparency = 1
	frame.BorderSizePixel = 0
	frame.Size = UDim2.new(1, 0, 0, height)
	frame.Parent = parent
	return frame
end

local notification_instance: Frame?
const function clone_notification()
	if not notification_instance then
		const frame = Instance.new("Frame")
		notification_instance = frame

		frame.Active = true
		frame.AutomaticSize = Enum.AutomaticSize.Y
		frame.BackgroundColor3 = Utils.BackgroundColor
		frame.BackgroundTransparency = 0.05
		frame.BorderSizePixel = 0
		frame.Size = UDim2.fromScale(1, 0)
		Utils.AddCorner(frame, 10)
		Utils.AddPadding(frame, { Top = 14, Bottom = 14, Left = 14, Right = 14 })
		Utils.AddListLayout(frame, 10)

		const outline = Instance.new("UIStroke")
		outline.Color = Color3.new(1, 1, 1)
		outline.Transparency = 0.9
		outline.Parent = frame

		const message = row(frame, "Message", 0)
		message.AutomaticSize = Enum.AutomaticSize.Y
		Utils.AddListLayout(message, 5)

		const header = row(message, "Header", 18)
		header.AutomaticSize = Enum.AutomaticSize.Y

		const status = row(header, "Status", 8)
		status.Size = UDim2.fromOffset(8, 8)
		status.Position = UDim2.fromOffset(0, 5)
		status.BackgroundTransparency = 0
		Utils.AddCorner(status, 4)

		const title = label(header, "Title", Enum.Font.GothamBold, 14)
		title.AutomaticSize = Enum.AutomaticSize.Y
		title.Position = UDim2.fromOffset(15, 0)
		title.TextYAlignment = Enum.TextYAlignment.Center
		title.TextWrapped = true

		const countdown = label(header, "Countdown", Enum.Font.GothamMedium, 11)
		countdown.AnchorPoint = Vector2.new(1, 0)
		countdown.TextXAlignment = Enum.TextXAlignment.Right
		countdown.TextYAlignment = Enum.TextYAlignment.Center
		countdown.TextColor3 = MUTED
		countdown.Position = UDim2.new(1, -26, 0, 0)
		countdown.Size = UDim2.fromOffset(56, 18)

		const close = Instance.new("TextButton")
		close.Name = "Close"
		close.AnchorPoint = Vector2.new(1, 0)
		close.BackgroundTransparency = 1
		close.Font = Enum.Font.Arial
		close.Text = "×"
		close.TextSize = 22
		close.TextColor3 = MUTED
		close.Position = UDim2.new(1, 4, 0, -3)
		close.Size = UDim2.fromOffset(24, 24)
		close.Parent = header

		const description = label(message, "Description", Enum.Font.Gotham, 13)
		description.TextColor3 = Color3.fromRGB(206, 211, 221)
		description.AutomaticSize = Enum.AutomaticSize.Y
		description.Size = UDim2.fromScale(1, 0)
		description.TextWrapped = true

		const actions = row(frame, "Actions", 32)
		Utils.AddListLayout(actions, GAP).FillDirection = Enum.FillDirection.Horizontal

		const progress = row(frame, "Progress", 3)
		progress.BackgroundColor3 = BUTTON
		progress.BackgroundTransparency = 0
		Utils.AddCorner(progress, 2)

		const fill = row(progress, "Fill", 3)
		fill.BackgroundTransparency = 0
		Utils.AddCorner(fill, 2)
	end

	return (notification_instance :: Frame & {
		read Message: Frame & {
			read Header: Frame & {
				read Title: TextLabel,
				read Countdown: TextLabel,
				read Status: Frame,
				read Close: TextButton,
			},
			read Description: TextLabel,
		},
		read Actions: Frame,
		read Progress: Frame & { read Fill: Frame },
	}):Clone()
end

const function create_action(text: string, order: number, count: number): TextButton
	const button = Instance.new("TextButton")
	button.AutoButtonColor = true
	button.BackgroundColor3 = if order == 1 then Utils.OriginalColor else BUTTON
	button.BorderSizePixel = 0
	button.Font = Enum.Font.GothamMedium
	button.TextColor3 = Color3.new(1, 1, 1)
	button.TextSize = 13
	button.Text = text
	button.TextTruncate = Enum.TextTruncate.AtEnd

	const total_gap = GAP * (count - 1)
	button.Size = UDim2.new(1 / count, -total_gap / count, 1, 0)
	Utils.AddCorner(button, 6)
	return button
end

return {
	CloneNotification = clone_notification,
	CreateAction = create_action,
}
