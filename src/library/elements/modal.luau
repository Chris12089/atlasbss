const Services = require("@s/services")
const GuiService = Services.GuiService

const Utils = require("@s/library/utils")
const AddCorner = Utils.AddCorner
const AddPadding = Utils.AddPadding
const AddListLayout = Utils.AddListLayout

const SetupWindow = require("@s/library/elements/window")
const CreateBarButton = require("@s/library/elements/button_bar")

const GAP = 8
local modal_instance: Frame?

const function clone_modal()
	if not modal_instance then
		const frame = Instance.new("Frame")
		frame.Name = "Modal"
		frame.Active = true
		frame.BackgroundColor3 = Utils.ModalBackgroundColor
		frame.BorderSizePixel = 0
		frame.ClipsDescendants = true
		AddCorner(frame, 4)

		const box = Instance.new("ScrollingFrame")
		box.AutomaticCanvasSize = Enum.AutomaticSize.Y
		box.BackgroundTransparency = 1
		box.BorderSizePixel = 0
		box.CanvasSize = UDim2.new()
		box.ScrollBarThickness = 6
		box.ScrollingDirection = Enum.ScrollingDirection.Y
		box.Size = UDim2.fromScale(1, 1)

		const layout = AddListLayout(box, 4)
		layout.HorizontalAlignment = Enum.HorizontalAlignment.Center

		AddPadding(box, { Left = 10, Right = 10, Top = 35, Bottom = 10 })
		box.Parent = frame

		const search = Instance.new("TextBox")
		search.BackgroundColor3 = Utils.ObjectColor
		search.BorderSizePixel = 0
		search.ClearTextOnFocus = true
		search.Font = Enum.Font.GothamBold
		search.TextColor3 = Color3.new(1, 1, 1)
		search.TextSize = 13
		search.PlaceholderText = "Search"
		search.Text = ""
		search.Size = UDim2.fromOffset(150, 20)
		AddCorner(search, 4)
		AddPadding(search, { Bottom = 4 })
		search.Parent = box

		modal_instance = frame
	end

	return (modal_instance :: Frame & {
		read UICorner: UICorner,
		read ScrollingFrame: ScrollingFrame & {
			read TextBox: TextBox,
			read UIListLayout: UIListLayout,
			read UIPadding: UIPadding,
		},
	}):Clone()
end

--- Default min_size is 300x200
return function(parent: ScreenGui, main_window: GuiObject?, title: string, min_size: Vector2?)
	const main = clone_modal()
	const box = main.ScrollingFrame

	const size = Vector2.new(300, if main_window then main_window.AbsoluteSize.Y else 520)
	const window = SetupWindow(main, title, parent, size, min_size or Vector2.new(300, 200))
	const expanded = window.GetExpandedSize()

	-- clamp within viewport
	const viewport = parent.AbsoluteSize
	const preferred_x = if main_window then main_window.AbsolutePosition.X + main_window.AbsoluteSize.X + GAP else GAP
	const x = math.clamp(preferred_x, GAP, math.max(GAP, viewport.X - expanded.X - GAP))
	const preferred_y = if main_window then main_window.AbsolutePosition.Y + GuiService:GetGuiInset().Y else GAP
	const y = math.clamp(preferred_y, GAP, math.max(GAP, viewport.Y - expanded.Y - GAP))
	main.Position = UDim2.fromOffset(x, y)
	main.Parent = parent

	const close_btn = CreateBarButton(window.Bar, "Close", UDim2.new(1, -90, 0, 3.5))
	close_btn.Activated:Once(function()
		main:Destroy()
	end)

	return {
		Instance = main,
		Box = box,
		Bar = window.Bar,
	}
end
