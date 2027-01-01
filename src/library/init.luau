const Types = require("@s/types")
const State = require("@s/state")
const Listeners = require("@s/core/listeners")

const Services = require("@s/services")
const CoreGui = Services.CoreGui
const UserInputService = Services.UserInputService
const WaitWhile = Services.WaitWhile

const Utils = require("@s/library/utils")
const AddCorner = Utils.AddCorner
const AddPadding = Utils.AddPadding
const AddListLayout = Utils.AddListLayout

const CreateBarButton = require("@s/library/elements/button_bar")
const CreateNotification = require("@s/library/features/notification")
const CreateConsole = require("@s/library/features/console")
const CreateSearch = require("@s/library/features/search")
const CreateMobileToggle = require("@s/library/features/mobile_toggle")

const SetupWindow = require("@s/library/elements/window")
const RenderSchema = require("@s/library/render_schema")

return function(title_text: string): Types.UI
	if _G.atlas then
		_G.atlas:Destroy()

		WaitWhile(function()
			return _G.atlas ~= nil
		end, 3)
	end

	const screen = Instance.new("ScreenGui")
	screen.DisplayOrder = -1
	screen.ScreenInsets = Enum.ScreenInsets.None
	screen.Parent = if not _G.dev and gethui then gethui() else CoreGui
	_G.atlas = screen

	const desktop = screen.AbsoluteSize.X >= 850 and screen.AbsoluteSize.Y >= 500
	State.Desktop = desktop

	const initial_size = if desktop then Vector2.new(750, 407) else Vector2.new(450, 280)
	const tabs: { Types.Tab? } = {}

	export type UIMainFrame = Frame & {
		read Bar: Types.BarInstance,
	}

	const main = Instance.new("Frame") :: UIMainFrame
	main.Active = true
	main.BackgroundColor3 = Utils.BackgroundColor
	main.BorderSizePixel = 0
	main.ClipsDescendants = true
	AddCorner(main, 5)
	main.Parent = screen
	Utils.BindTransparency(main)

	const main_scale = Instance.new("UIScale")
	main_scale.Scale = 1
	main_scale.Parent = main

	const tabs_frame = Instance.new("Frame")
	tabs_frame.BackgroundColor3 = Utils.TabsBackColor
	tabs_frame.BorderSizePixel = 0
	tabs_frame.Position = UDim2.fromOffset(0, 25)
	tabs_frame.Size = UDim2.new(0, 90, 1, -25)
	AddCorner(tabs_frame, 5)
	tabs_frame.Parent = main
	Utils.BindTransparency(tabs_frame)

	const tab_buttons = Instance.new("ScrollingFrame")
	tab_buttons.AutomaticCanvasSize = Enum.AutomaticSize.Y
	tab_buttons.BackgroundTransparency = 1
	tab_buttons.BorderSizePixel = 0
	tab_buttons.CanvasSize = UDim2.new()
	tab_buttons.ScrollBarThickness = 0
	tab_buttons.ScrollingDirection = Enum.ScrollingDirection.Y
	tab_buttons.Position = UDim2.fromOffset(5, 5)
	tab_buttons.Size = UDim2.new(1, -5, 1, -10)
	AddPadding(tab_buttons, { Right = 5 })
	AddListLayout(tab_buttons, 4)
	tab_buttons.Parent = tabs_frame

	const function update_layout_mode(size: Vector2)
		const new_desktop = size.X >= 700 and size.Y >= 350

		if new_desktop ~= State.Desktop then
			State.Desktop = new_desktop

			const selected = State.SelectedTab
			const tab = if selected then tabs[selected.Index] else nil

			if tab then
				tab.SetLayout(new_desktop)
			end
		end
	end

	const window = SetupWindow(main, title_text, screen, initial_size, Vector2.new(450, 280), {
		OnSizeChanged = update_layout_mode,
		GetScale = function()
			return main_scale.Scale
		end,
	})

	const title_bar = window.Bar
	const title_label = title_bar.TextLabel

	const function SetTitle(value: string?)
		--%S is non whitespace
		const custom_title = if value and value:match("%S") then value else nil
		title_label.Text = custom_title or title_text
	end

	const function SetBackground(value: string?)
		local color: Color3? = nil

		if value then
			const cleaned = string.gsub(value, "%s+", "")
			const hex = if string.sub(cleaned, 1, 1) == "#" then string.sub(cleaned, 2) else cleaned

			if #hex == 6 and string.match(hex, "^%x%x%x%x%x%x$") then
				const ok, parsed = pcall(Color3.fromHex, hex)
				if ok then
					color = parsed :: Color3
				end
			end
		end

		main.BackgroundColor3 = color or Utils.BackgroundColor
		tabs_frame.BackgroundColor3 = color or Utils.TabsBackColor
	end

	const function SetTransparency(value: number)
		Utils.SetTransparency(math.clamp(value, 0, 1))
	end

	const function SetScale(value: number)
		const viewport = screen.AbsoluteSize
		const expanded = window.GetExpandedSize()
		const max_fit_scale = math.min(1.5, (viewport.X - 16) / expanded.X, (viewport.Y - 16) / expanded.Y)
		const scale = math.clamp(value, 0.5, math.max(0.5, max_fit_scale))

		if scale == main_scale.Scale then
			return
		end

		const local_size = Vector2.new(main.Size.X.Offset, main.Size.Y.Offset)
		const center = main.AbsolutePosition + main.AbsoluteSize / 2
		main_scale.Scale = scale

		const scaled_size = local_size * scale
		const position = Vector2.new(
			math.clamp(center.X - scaled_size.X / 2, 8, math.max(8, viewport.X - scaled_size.X - 8)),
			math.clamp(center.Y - scaled_size.Y / 2, 8, math.max(8, viewport.Y - scaled_size.Y - 8))
		)

		main.Position = UDim2.fromOffset(position.X, position.Y)
		update_layout_mode(expanded * scale)
	end

	main.Position = Utils.CenteredPosition(screen.AbsoluteSize, window.GetExpandedSize())
	const SetMobileToggle = CreateMobileToggle(screen, main)

	State.Notify = CreateNotification(screen)
	local search: Types.Search?

	const console = CreateConsole(screen, main)
	const console_btn = CreateBarButton(title_bar, "Console", UDim.new(1, -90))
	console_btn.Activated:Connect(console.Toggle)
	State.Console = console

	-- stylua: ignore
	Listeners.Add("keybinds", UserInputService.InputBegan:Connect(function(input: InputObject)
		if input.KeyCode == Enum.KeyCode.Semicolon then
			if UserInputService:GetFocusedTextBox() then
				return
			end

			main.Visible = not main.Visible
			return
		end

		if search then
			if input.KeyCode == Enum.KeyCode.Escape and search.IsOpen() then
				search.Close()
				return
			end

			if input.KeyCode == Enum.KeyCode.F and (
				UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)
				or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)
			) then
				const focused = UserInputService:GetFocusedTextBox()
				if not focused or focused == search.TextBox then
					main.Visible = true
					window.SetCollapsed(false)
					search.Toggle()
				end
			end
		end
	end))

	export type UI = {
		read Screen: ScreenGui,
		read Main: UIMainFrame,
		read TabButtons: ScrollingFrame,
		read Tabs: { Types.Tab? },
		read SetTitle: (string?) -> (),
		read SetBackground: (string?) -> (),
		read SetTransparency: (number) -> (),
		read SetScale: (number) -> (),
		read SetMobileToggle: (boolean) -> (),
		read Load: (self: UI, schema: Types.Schema) -> (),
	}

	const Load: index<UI, "Load"> = function(self, schema)
		search = CreateSearch(self)
		const search_btn = CreateBarButton(title_bar, "Search", UDim.new(1, -155))
		search_btn.Activated:Connect(search.Toggle)

		const search_items = RenderSchema(self, schema)
		search.SetItems(search_items)
	end

	return {
		Screen = screen,
		Main = main,
		TabButtons = tab_buttons,
		Tabs = tabs,

		SetTitle = SetTitle,
		SetBackground = SetBackground,
		SetTransparency = SetTransparency,
		SetScale = SetScale,
		SetMobileToggle = SetMobileToggle,
		Load = Load,
	}
end
