const Types = require("@s/types")
const State = require("@s/state")

const Config = require("@s/core/config")
const StateConfig = Config.Values

const UserInputService = require("@s/services").UserInputService
const Listeners = require("@s/core/listeners")

const CreateTab = require("@s/library/elements/tab")
const CreateFolder = require("@s/library/elements/folder")

const Utils = require("@s/library/utils")
const Prefabs = require("@s/library/features/search/prefabs")

const MAX_RESULTS = 50
export type SearchKind = "Button" | "Switch" | "Dropdown" | "Slider" | "TextBox" | "ColorPicker"

export type SearchItem = {
	read Title: string,
	read Path: string,
	read Kind: SearchKind,
	read ID: string?,
	read Blacklist: boolean,
	read SearchText: string,
	read IsAvailable: () -> boolean,
	read NavigateTo: () -> (),
}

export type Search = {
	read TextBox: TextBox,
	read IsOpen: () -> boolean,
	read Close: () -> (),
	read Toggle: (InputObject?, number?) -> (),
	read SetItems: (items: { SearchItem }) -> (),
}

const function is_open(): boolean
	const sel = State.SelectedTab
	return sel ~= nil and sel.Name == "Search"
end

return function(ui: Types.UI): Search
	const search_tab = CreateTab(ui, "Search")
	search_tab.Button:Destroy()

	const page = search_tab.Left
	const search_folder = CreateFolder(search_tab, "Search Results", page.Frame, nil, { Enabled = true })

	const results_box = search_folder.Box
	const contents = Prefabs.CreateContents(results_box)
	const result_count = contents.TextLabel
	const text_box = contents.TextBox

	const result_buttons: { typeof(Prefabs.CloneResult()) } = {}
	const button_items: { SearchItem? } = {}
	local items: { SearchItem } = {}

	local previous_tab: Types.Tab?
	local search_query, selected_slot = "", 0
	local shown = 0

	const function select_result(slot: number)
		const old = selected_slot
		selected_slot = slot

		if old ~= 0 then
			result_buttons[old].SelectionOutline.Enabled = false
		end

		if slot ~= 0 then
			const button = result_buttons[slot]
			button.SelectionOutline.Color = Utils.MainColor()
			button.SelectionOutline.Enabled = true

			const window_height = page.AbsoluteWindowSize.Y
			const top = button.AbsolutePosition.Y - page.AbsolutePosition.Y
			const bottom = top + button.AbsoluteSize.Y

			if top < 0 or bottom > window_height then
				const offset = if top < 0 or button.AbsoluteSize.Y >= window_height then top else bottom - window_height
				const max_y = math.max(0, page.AbsoluteCanvasSize.Y - window_height)

				const position = page.CanvasPosition
				page.CanvasPosition = Vector2.new(position.X, math.clamp(position.Y + offset, 0, max_y))
			end
		end
	end

	const function navigate_to(slot: number)
		const item = button_items[slot]
		if item and item.IsAvailable() then
			text_box:ReleaseFocus()
			item.NavigateTo()
		end
	end

	const function refresh()
		select_result(0)
		page.CanvasPosition = Vector2.new()

		const old_shown = shown
		shown = 0

		if search_query == "" then
			result_count.Text = "Search settings by name or section"
		else
			const matches: { SearchItem } = {}
			const section_matches: { SearchItem } = {}

			for _, item in items do
				if not item.IsAvailable() then
					continue
				elseif item.SearchText:find(search_query, 1, true) then
					table.insert(matches, item)
				elseif item.Path:lower():find(search_query, 1, true) then
					table.insert(section_matches, item)
				end
			end

			table.move(section_matches, 1, #section_matches, #matches + 1, matches)
			local total = 0

			for _, item in matches do
				total += 1
				if total > MAX_RESULTS then
					continue
				end

				shown = total
				const slot = shown
				local button = result_buttons[slot]

				if not button then
					const btn = Prefabs.CloneResult()
					button = btn

					btn.LayoutOrder = slot + 2
					btn.Parent = results_box
					result_buttons[slot] = btn

					const function activate()
						navigate_to(slot)
					end

					btn.Activated:Connect(activate)
					btn.Back.Activated:Connect(activate)

					btn.MouseEnter:Connect(function()
						btn.BackgroundTransparency = 0.4
					end)
					btn.MouseLeave:Connect(function()
						btn.BackgroundTransparency = 0
					end)
				end

				if button_items[slot] ~= item then
					button_items[slot] = item
					button.Visible = true
					button.Path.Text = item.Path
					button.Title.Text = item.Title
				end

				const id = item.ID
				const value = if id then StateConfig[id] else nil

				if id and Config.IsPrivate(id) then
					button.Value.Text = "Hidden"
				elseif value == nil then
					button.Value.Text = item.Kind
				elseif type(value) == "boolean" then
					button.Value.Text = if value then "On" else "Off"
				elseif type(value) == "table" then
					const selected = {}
					for key, enabled in value do
						if enabled then
							table.insert(selected, key)
						end
					end

					table.sort(selected)
					const text = table.concat(selected, ", ")

					if item.Blacklist then
						button.Value.Text = if text == "" then "All" else `All except {text}`
					else
						button.Value.Text = if text == "" then "None" else text
					end
				else
					button.Value.Text = tostring(value)
				end
			end

			result_count.Text = if shown == 0
				then "No matching pages or settings"
				elseif total > shown then `{shown} of {total} result(s)`
				else `{total} result(s) across the menu`
		end

		for slot = shown + 1, old_shown do
			result_buttons[slot].Visible = false
			button_items[slot] = nil
		end
	end

	const function close()
		text_box:ReleaseFocus()
		if is_open() and previous_tab then
			const tab = previous_tab
			previous_tab = nil
			tab.Select()
		end
	end

	text_box.FocusLost:Connect(function(entered)
		const slot = if selected_slot == 0 then 1 else selected_slot
		select_result(0)

		if entered and is_open() then
			navigate_to(slot)
		end
	end)

	-- stylua: ignore
	Listeners.Add("search_navigation", UserInputService.InputBegan:Connect(function(input: InputObject)
		if input.KeyCode == Enum.KeyCode.Tab and is_open() and text_box:IsFocused() then
			const count = shown

			if count > 0 then
				const back = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)
					or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)

				if back then
					select_result(if selected_slot <= 1 then count else selected_slot - 1)
				else
					select_result(selected_slot % count + 1)
				end
			end
		end
	end))

	text_box:GetPropertyChangedSignal("Text"):Connect(function()
		const text = text_box.Text
		const cleaned, tabs = text:gsub("\t", "")

		if tabs > 0 then
			const cursor = text_box.CursorPosition
			text_box.Text = cleaned

			if cursor > 0 then
				const _, tabs_before_cursor = text:sub(1, cursor - 1):gsub("\t", "")
				text_box.CursorPosition = cursor - tabs_before_cursor
			end
		end

		const query = string.lower(cleaned:match("^%s*(.-)%s*$") or "")
		if query ~= search_query then
			search_query = query
			refresh()
		end
	end)

	const function Toggle()
		if is_open() then
			close()
		else
			const sel = State.SelectedTab
			previous_tab = if sel then ui.Tabs[sel.Index] else nil
			search_tab.Select()

			text_box.Text = ""
			text_box:CaptureFocus()
		end
	end

	const function SetItems(new_items: { SearchItem })
		items = new_items
		refresh()
	end

	return {
		TextBox = text_box,
		IsOpen = is_open,
		Close = close,

		Toggle = Toggle,
		SetItems = SetItems,
	}
end
