const Types = require("@s/types")
const State = require("@s/state")
const TweenService = require("@s/services").TweenService

const Utils = require("@s/library/utils")
const AddCorner = Utils.AddCorner
const AddPadding = Utils.AddPadding
const AddListLayout = Utils.AddListLayout

const PAGE_LEFT = 95
const PAGE_TOP = 30
const NAV_HEIGHT = 23

export type NavGroup = {
	Button: TextButton,
	Folders: { Types.Folder2 },
}

export type TabButtonInstance = TextButton & {
	read UICorner: UICorner,
	read ImageLabel: ImageLabel,
	read TextLabel: TextLabel,
}

export type TabPageInstance = ScrollingFrame & {
	read UIPadding: UIPadding,
	read Frame: Frame & {
		read UIListLayout: UIListLayout,
	},
}

local tab_btn_instance: TabButtonInstance?
local tab_page_instance: TabPageInstance?

local nav_row_instance: Frame?
local nav_button_instance: TextButton?

const function clone_tab_button()
	if tab_btn_instance then
		return tab_btn_instance:Clone()
	end

	const button = Instance.new("TextButton") :: TabButtonInstance
	button.AutoButtonColor = false
	button.BackgroundColor3 = Color3.new(1, 1, 1)
	button.BackgroundTransparency = 0.96
	button.BorderSizePixel = 0
	button.Text = ""
	button.Size = UDim2.new(1, 0, 0, 23)
	AddCorner(button, 4)

	const icon = Instance.new("ImageLabel")
	icon.BackgroundTransparency = 1
	icon.AnchorPoint = Vector2.new(0, 0.5)
	icon.Position = UDim2.new(0, 6, 0.5, 0)
	icon.Size = UDim2.fromOffset(12, 12)
	icon.Parent = button

	const title = Instance.new("TextLabel")
	title.BackgroundTransparency = 1
	title.Font = Enum.Font.GothamBold
	title.TextColor3 = Color3.fromRGB(237, 237, 237)
	title.TextSize = 11.5
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Position = UDim2.fromOffset(22, 0)
	title.Size = UDim2.new(1, -24, 1, 0)
	title.Parent = button

	tab_btn_instance = button
	return button:Clone()
end

const function clone_tab_page()
	if tab_page_instance then
		return tab_page_instance:Clone()
	end

	const tab = Instance.new("ScrollingFrame") :: TabPageInstance
	tab.AutomaticCanvasSize = Enum.AutomaticSize.Y
	tab.BackgroundTransparency = 1
	tab.BorderSizePixel = 0
	tab.CanvasSize = UDim2.new()
	tab.ScrollBarThickness = 5
	tab.ScrollBarImageTransparency = 1
	tab.ScrollingDirection = Enum.ScrollingDirection.Y
	tab.VerticalScrollBarInset = Enum.ScrollBarInset.None
	tab.Position = UDim2.fromOffset(PAGE_LEFT, PAGE_TOP)
	tab.Size = UDim2.new(1, -PAGE_LEFT, 1, -PAGE_TOP)
	AddPadding(tab, { Bottom = 5 })

	const box = Instance.new("Frame")
	box.BackgroundTransparency = 1
	box.BorderSizePixel = 0
	box.Size = UDim2.new(1, -5, 1, 0)
	AddListLayout(box, 5)
	box.Parent = tab

	tab_page_instance = tab
	return tab:Clone()
end

const function clone_nav_row(): Frame
	if nav_row_instance then
		return nav_row_instance:Clone()
	end

	const row = Instance.new("Frame")
	row.BackgroundTransparency = 1
	row.BorderSizePixel = 0
	row.ClipsDescendants = true
	row.Position = UDim2.fromOffset(PAGE_LEFT, PAGE_TOP)
	row.Size = UDim2.new(1, -PAGE_LEFT - 5, 0, NAV_HEIGHT)
	row.Visible = false
	AddListLayout(row, 4).FillDirection = Enum.FillDirection.Horizontal

	nav_row_instance = row
	return row:Clone()
end

const function clone_nav_button(): TextButton
	if nav_button_instance then
		return nav_button_instance:Clone()
	end

	const button = Instance.new("TextButton")
	button.AutoButtonColor = false
	button.AutomaticSize = Enum.AutomaticSize.X
	button.BackgroundColor3 = Utils.FolderColor
	button.BorderSizePixel = 0
	button.Font = Enum.Font.GothamBold
	button.TextColor3 = Color3.fromRGB(237, 237, 237)
	button.TextSize = 12
	button.Size = UDim2.fromOffset(0, NAV_HEIGHT)
	AddCorner(button, 4)
	AddPadding(button, { Left = 9, Right = 9 })

	nav_button_instance = button
	return button:Clone()
end

const function tween_button(target: TextButton, transparency: number)
	-- Search has no sidebar button
	if not target.Parent then
		return
	end

	TweenService:Create(target, Utils.Tween16, {
		BackgroundTransparency = transparency,
	}):Play()
end

const function set_page_visible(page: TabPageInstance, parent: Instance, visible: boolean)
	page.Visible = visible
	page.Parent = if visible then parent else nil
end

return function(ui: Types.UI, title: string, icon: string?, use_right: boolean?, use_nav_bar: boolean?)
	const button = clone_tab_button()
	button.TextLabel.Text = title
	button.ImageLabel.Image = icon or ""
	button.Parent = ui.TabButtons

	const tabs = ui.Tabs
	const tab_num = #tabs + 1

	const row = if use_nav_bar then clone_nav_row() else nil
	const page_top = if row then PAGE_TOP + NAV_HEIGHT + 4 else PAGE_TOP

	if row then
		row.Parent = ui.Main
	end

	const folders: { Types.Folder2? } = {}
	const folder_groups: { [Types.Folder2]: NavGroup? } = {}
	const nav_groups: { NavGroup } = {}
	local selected_group: NavGroup?

	const left_page = clone_tab_page()
	left_page.Position = UDim2.fromOffset(PAGE_LEFT, page_top)
	left_page.Size = UDim2.new(1, -PAGE_LEFT, 1, -page_top)
	left_page.Visible = false
	local right_page: TabPageInstance?

	if use_right then
		const page = clone_tab_page()
		page.Visible = false
		right_page = page
	end

	-- If pages dont have a parent they wont be destroyed
	ui.Main.Destroying:Once(function()
		left_page:Destroy()
		if right_page then
			right_page:Destroy()
		end
	end)

	button.MouseEnter:Connect(function()
		const sel = State.SelectedTab
		if not sel or sel.Index ~= tab_num then
			tween_button(button, 0.9)
		end
	end)

	button.MouseLeave:Connect(function()
		const sel = State.SelectedTab
		if not sel or sel.Index ~= tab_num then
			tween_button(button, 0.96)
		end
	end)

	const function SetLayout(desktop: boolean?)
		if not right_page then
			return
		end

		const use_columns = desktop == true
		const half_sidebar = PAGE_LEFT / 2
		left_page.Size = if use_columns
			then UDim2.new(0.5, -half_sidebar, 1, -page_top)
			else UDim2.new(1, -PAGE_LEFT, 1, -page_top)

		right_page.Position = UDim2.new(0.5, half_sidebar, 0, page_top)
		right_page.Size = UDim2.new(0.5, -half_sidebar, 1, -page_top)
		set_page_visible(right_page, ui.Main, left_page.Visible and use_columns)

		for _, folder in folders do
			folder.SetLayout(use_columns)
		end
	end

	const function select_group(group: NavGroup?)
		-- stylua: ignore start
		if selected_group == group then return end
		selected_group = group
		-- stylua: ignore end

		for _, grp in nav_groups do
			const selected = group == grp
			grp.Button.BackgroundColor3 = if selected then Utils.ObjectLightColor else Utils.FolderColor
			grp.Button.BackgroundTransparency = 0

			for _, folder in grp.Folders do
				folder.SetFiltered(not selected)
			end
		end

		left_page.CanvasPosition = Vector2.new()
		if right_page then
			right_page.CanvasPosition = Vector2.new()
		end
	end

	const function select_first_available()
		for _, group in nav_groups do
			if group.Button.Visible then
				select_group(group)
				return
			end
		end

		select_group(nil)
	end

	const function AddNavGroup(group_title: string, group_folders: { Types.Folder2 })
		const button = clone_nav_button()
		button.Text = group_title
		button.Parent = row

		const group: NavGroup = { Button = button, Folders = group_folders }
		table.insert(nav_groups, group)

		button.MouseEnter:Connect(function()
			if selected_group ~= group then
				TweenService:Create(button, Utils.Tween16, {
					BackgroundColor3 = Utils.ObjectLightColor,
					BackgroundTransparency = 0.3,
				}):Play()
			end
		end)

		button.MouseLeave:Connect(function()
			if selected_group ~= group then
				TweenService:Create(button, Utils.Tween16, {
					BackgroundColor3 = Utils.FolderColor,
					BackgroundTransparency = 0,
				}):Play()
			end
		end)

		const function refresh_group()
			local available = false
			for _, folder in group_folders do
				if not folder.IsHidden() then
					available = true
					break
				end
			end

			button.Visible = available
			if (not available and selected_group == group) or (available and not selected_group) then
				select_first_available()
			end
		end

		for _, folder in group_folders do
			folder_groups[folder] = group
			folder.SetFiltered(true)
			folder.OnAvailabilityChanged(refresh_group)
		end
		refresh_group()

		button.Activated:Connect(function()
			select_group(group)
		end)
	end

	const function SelectGroup(folder: Types.Folder2)
		const group = folder_groups[folder]

		if group and not folder.IsHidden() then
			select_group(group)
		end
	end

	const function SetVisible(visible: boolean)
		if row then
			row.Visible = visible
		end

		if right_page then
			set_page_visible(right_page, ui.Main, visible and State.Desktop == true)
		end

		set_page_visible(left_page, ui.Main, visible)
		tween_button(button, if visible then 0.85 else 0.96)
	end

	const function Select()
		const sel = State.SelectedTab
		SetLayout(State.Desktop)

		if sel then
			if sel.Index ~= tab_num then
				const prev_tab = tabs[sel.Index]

				if prev_tab then
					prev_tab.SetVisible(false)
				end
			end

			sel.Name = title
			sel.Index = tab_num
		else
			State.SelectedTab = {
				Name = title,
				Index = tab_num,
			}
		end

		SetVisible(true)
	end

	-- stylua: ignore
	-- 1 instead of 0 to skip search tab
	if #tabs == 1 then Select() end
	button.Activated:Connect(Select)

	export type Tab = {
		read Folders: { Types.Folder2? },
		read Button: TabButtonInstance,
		read Left: TabPageInstance,
		read Right: TabPageInstance?,

		read AddNavGroup: (string, { Types.Folder2 }) -> (),
		read SelectGroup: (Types.Folder2) -> (),

		read SetVisible: (boolean) -> (),
		read SetLayout: (desktop: boolean?) -> (),
		read Select: (InputObject?, number?) -> (),
	}

	const Tab: Tab = {
		Folders = folders,
		Button = button,
		Left = left_page,
		Right = right_page,

		AddNavGroup = AddNavGroup,
		SelectGroup = SelectGroup,

		SetVisible = SetVisible,
		SetLayout = SetLayout,
		Select = Select,
	}

	SetLayout(State.Desktop)
	table.insert(tabs, Tab)
	return Tab
end
