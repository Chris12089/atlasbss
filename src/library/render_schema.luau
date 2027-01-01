const Types = require("@s/types")
const Config = require("@s/core/config")
const Utils = require("@s/library/utils")

const Favorites = require("@s/library/features/favorites")
const Highlight = require("@s/library/features/search/highlight")
const CreateTab = require("@s/library/elements/tab")
const CreateFolder = require("@s/library/elements/folder")
const CreateSpace = require("@s/library/elements/space")
const CreateLabel = require("@s/library/elements/label")
const CreateSwitch = require("@s/library/elements/switch")
const CreateDropdown = require("@s/library/elements/dropdown")
const CreateSlider = require("@s/library/elements/slider")
const CreateTextBox = require("@s/library/elements/textbox")
const CreateButton = require("@s/library/elements/button")
const CreateColorPicker = require("@s/library/elements/colorpicker")

const function set_value(id: string, value: Types.ConfigValue, silent: boolean?)
	Config.Set(id, value, silent)
end

const function create_search_item(
	title: string,
	path: string,
	kind: Types.SearchKind,
	id: string?,
	blacklist: boolean,
	target: GuiObject,
	tab: Types.Tab,
	folder: Types.Folder2
): Types.SearchItem
	const function is_available(): boolean
		return target.Visible and not folder.IsHidden()
	end

	const function navigate_to()
		tab.Select()
		tab.SelectGroup(folder)
		folder.SetOpen(true)

		task.delay(0.12, function()
			local page = target.Parent
			while page and not page:IsA("ScrollingFrame") do
				page = page.Parent
			end

			if not page or not page:IsA("ScrollingFrame") then
				return
			end

			const target_y = target.AbsolutePosition.Y - page.AbsolutePosition.Y + page.CanvasPosition.Y - 12
			const max_y = math.max(0, page.AbsoluteCanvasSize.Y - page.AbsoluteWindowSize.Y)
			page.CanvasPosition = Vector2.new(0, math.clamp(target_y, 0, max_y))
			Highlight(target)
		end)
	end

	return {
		Title = title,
		Path = path,
		Kind = kind,
		ID = id,
		Blacklist = blacklist,
		SearchText = string.lower(`{title}{id or ""}`),
		IsAvailable = is_available,
		NavigateTo = navigate_to,
	}
end

return function(ui: Types.UI, schema: Types.Schema): { Types.SearchItem }
	const search_items: { Types.SearchItem } = {}

	for _, tab_data in schema do
		local has_nav = false
		local use_right = false

		const folders: { { Data: Types.SchemaFolder, Group: Types.SchemaNavBar? } } = {}
		const groups: { [Types.SchemaNavBar]: { Types.Folder2 } } = {}

		for _, child in tab_data.Children do
			if child.Kind == "navbar" then
				has_nav = true
				groups[child] = {}

				for _, folder in child.Children do
					table.insert(folders, {
						Data = folder,
						Group = child,
					})
				end
			else
				table.insert(folders, {
					Data = child,
				})
			end
		end

		for _, entry in folders do
			const options = entry.Data.Options
			if options and options.Right then
				use_right = true
				break
			end
		end

		-- stylua: ignore
		const tab = CreateTab(ui, tab_data.Title, tab_data.Icon, use_right, has_nav)

		for _, entry in folders do
			const folder_data = entry.Data
			const group = entry.Group

			const folder = CreateFolder(
				tab,
				folder_data.Title,
				tab.Left.Frame,
				if tab.Right then tab.Right.Frame else nil,
				folder_data.Options
			)

			if group then
				table.insert(groups[group], folder)
			end

			if not folder_data.Children then
				continue
			end

			const path = if group and group.Title ~= folder_data.Title
				then `{tab_data.Title} / {group.Title} / {folder_data.Title}`
				else `{tab_data.Title} / {folder_data.Title}`

			for _, item in folder_data.Children do
				local target: GuiObject
				local kind: Types.SearchKind
				local blacklist = false

				if item.Kind == "label" then
					CreateLabel(folder.Box, item.Text, item.ID, item.Options)
					continue
				elseif item.Kind == "space" then
					CreateSpace(folder.Box, item.Height)
					continue
				elseif item.Kind == "button" then
					target = CreateButton(folder.Box, item.Title, item.ID, item.Options)
					kind = "Button"
				elseif item.Kind == "switch" then
					const saved = Config.Values[item.ID]
					const initial_value = if type(saved) == "boolean" then saved else item.Default

					target = CreateSwitch(folder.Box, item.Title, item.ID, initial_value, set_value, item.Options)
					kind = "Switch"
				elseif item.Kind == "dropdown" then
					const saved = Config.Values[item.ID]
					const initial_value = if saved ~= nil then saved else item.Default

					const options = item.Options
					const on_change = if options and options.Clear then Config.RunAction else set_value
					blacklist = options ~= nil and options.Blacklist == true

					local values = item.Values
					if item.ID == "favorite_settings" then
						values = Favorites(folder.Box, search_items)
					end

					local dropdown: Frame
					dropdown = CreateDropdown(
						folder.Box,
						item.Title,
						item.ID,
						values,
						initial_value,
						on_change,
						options,
						function(height)
							folder.SetChildHeight(dropdown, height)
						end
					)

					target = dropdown
					kind = "Dropdown"
				elseif item.Kind == "slider" then
					kind = "Slider"
					const saved = Config.Values[item.ID]

					const initial_value = if type(saved) == "number"
							and saved <= item.Max
							and saved >= item.Min
						then saved
						else (item.Default or item.Min)

					target = CreateSlider(
						folder.Box,
						item.Title,
						item.ID,
						item.Min,
						item.Max,
						initial_value,
						set_value,
						item.Options
					)
				elseif item.Kind == "textbox" then
					const saved = Config.Values[item.ID]
					const initial_value = if saved ~= nil then saved else item.Default
					const options = item.Options

					const on_change: (string, string | number, boolean?) -> () = if options and options.Clear
						then Config.RunAction
						else set_value

					target = CreateTextBox(folder.Box, item.Title, item.ID, initial_value, on_change, options)
					kind = "TextBox"
				elseif item.Kind == "colorpicker" then
					const saved = Config.Values[item.ID]

					const initial_value = if type(saved) ~= "string"
						then (item.Default or `#{Utils.OriginalColor:ToHex()}`)
						else saved

					-- stylua: ignore
					target = CreateColorPicker(ui, folder.Box, item.Title, item.ID, initial_value, set_value, item.Options)
					kind = "ColorPicker"
				else
					warn(`Unknown item kind: {item.Kind}`)
					continue
				end

				table.insert(
					search_items,
					create_search_item(item.Title, path, kind, item.ID, blacklist, target, tab, folder)
				)
			end
		end

		for _, child in tab_data.Children do
			if child.Kind == "navbar" then
				tab.AddNavGroup(child.Title, groups[child])
			end
		end
	end

	return search_items
end
