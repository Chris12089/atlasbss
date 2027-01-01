const Types = require("@s/types")
const Config = require("@s/core/config")

const Services = require("@s/services")
const TweenService = Services.TweenService

const ShowIf = require("@s/library/show_if")
const Utils = require("@s/library/utils")
const AddCorner = Utils.AddCorner
const AddPadding = Utils.AddPadding
const AddListLayout = Utils.AddListLayout

local dropdown_instance: Frame?
type OptionButton = TextButton & {
	read Check: TextLabel,
	read Caption: TextLabel,
}
local option_instance: OptionButton?

const function add_caption(button: TextButton, left: number, right: number)
	const caption = Instance.new("TextLabel")
	caption.Name = "Caption"
	caption.BackgroundTransparency = 1
	caption.Font = button.Font
	caption.TextSize = button.TextSize
	caption.TextColor3 = button.TextColor3
	caption.TextXAlignment = Enum.TextXAlignment.Left
	caption.TextTruncate = Enum.TextTruncate.AtEnd
	caption.Position = UDim2.fromOffset(left, 0)
	caption.Size = UDim2.new(1, -left - right, 1, 0)
	caption.Text = ""
	caption.Parent = button
end

--todo move these
const FIELD_TEXTURES = {
	["Dandelion Field"] = "rbxassetid://2908769047",
	["Sunflower Field"] = "rbxassetid://2908769405",
	["Mushroom Field"] = "rbxassetid://2908769124",
	["Clover Field"] = "rbxassetid://2908768973",
	["Blue Flower Field"] = "rbxassetid://2908768899",
	["Bamboo Field"] = "rbxassetid://2908768829",
	["Spider Field"] = "rbxassetid://2908769301",
	["Strawberry Field"] = "rbxassetid://2908769330",
	["Pineapple Patch"] = "rbxassetid://2908769153",
	["Stump Field"] = "rbxassetid://2908769372",
	["Cactus Field"] = "rbxassetid://2908768937",
	["Pumpkin Patch"] = "rbxassetid://2908769220",
	["Pine Tree Forest"] = "rbxassetid://2908769190",
	["Rose Field"] = "rbxassetid://2908818982",
	["Mountain Top Field"] = "rbxassetid://2908769086",
	["Coconut Field"] = "rbxassetid://2908769010",
	["Pepper Patch"] = "http://www.roblox.com/asset/?id=3835712489",
	None = "rbxassetid://10747384394",
}

const PLANTER_TEXTURES = {
	["Paper Planter"] = "rbxassetid://8310368347",
	["Ticket Planter"] = "rbxassetid://8346910600",
	["Sticker Planter"] = "rbxassetid://15742519363",
	["Festive Planter"] = "rbxassetid://8310370747",
	["Plastic Planter"] = "rbxassetid://8284642158",
	["Candy Planter"] = "rbxassetid://8284643507",
	["Red Clay Planter"] = "rbxassetid://8284644329",
	["Blue Clay Planter"] = "rbxassetid://8284645953",
	["Tacky Planter"] = "rbxassetid://8284648621",
	["Pesticide Planter"] = "rbxassetid://8284650236",
	["Petal Planter"] = "rbxassetid://8284657454",
	["Heat-Treated Planter"] = "rbxassetid://8284652694",
	["Hydroponic Planter"] = "rbxassetid://8284655951",
	["The Planter Of Plenty"] = "rbxassetid://8310373847",
	None = "rbxassetid://10747384394",
}

const DRIVES_TEXTURES = {
	Blue = "rbxassetid://11782096305",
	Red = "rbxassetid://11782094454",
	White = "rbxassetid://11782092199",
	Glitched = "rbxassetid://11782097887",
}

const function clone_dropdown()
	if not dropdown_instance then
		const frame = Instance.new("Frame")
		dropdown_instance = frame

		frame.BackgroundTransparency = 1
		frame.ClipsDescendants = false
		frame.Size = UDim2.fromOffset(200, 20)

		const button = Instance.new("TextButton")
		button.AutoButtonColor = false
		button.BackgroundColor3 = Utils.ObjectColor
		button.BorderSizePixel = 0
		button.Font = Enum.Font.GothamBold
		button.TextColor3 = Color3.fromRGB(200, 200, 200)
		button.TextSize = 13
		button.Text = ""
		add_caption(button, 10, 25)
		button.Size = UDim2.new(1, 0, 0, 20)
		AddCorner(button, 4)
		button.Parent = frame

		const indicator = Instance.new("ImageLabel")
		indicator.BackgroundTransparency = 1
		indicator.Image = Utils.Indicator
		indicator.Rotation = 180
		indicator.Position = UDim2.new(1, -20, 0.5, -7.5)
		indicator.Size = UDim2.fromOffset(15, 15)
		indicator.Parent = button

		const badge = Instance.new("Frame")
		badge.AnchorPoint = Vector2.new(1, 0.5)
		badge.AutomaticSize = Enum.AutomaticSize.X
		badge.BackgroundColor3 = Utils.ObjectLightColor
		badge.BorderSizePixel = 0
		badge.Position = UDim2.new(1, -25, 0.5, 0)
		badge.Size = UDim2.fromOffset(0, 14)
		badge.Visible = false
		AddCorner(badge, 4)
		AddPadding(badge, { Left = 5, Right = 5 })
		badge.Parent = button

		const badge_label = Instance.new("TextLabel")
		badge_label.AutomaticSize = Enum.AutomaticSize.X
		badge_label.BackgroundTransparency = 1
		badge_label.Font = Enum.Font.GothamBold
		badge_label.TextColor3 = Color3.fromRGB(200, 200, 200)
		badge_label.TextSize = 11
		badge_label.Text = "0/0"
		badge_label.Size = UDim2.new(1, 0, 1, 0)
		badge_label.Parent = badge

		const box = Instance.new("Frame")
		box.BackgroundColor3 = Utils.ObjectColor
		box.BorderSizePixel = 0
		box.Position = UDim2.fromOffset(0, 24)
		box.Size = UDim2.new(1, 0, 1, -20)
		AddCorner(box, 4)
		box.Parent = frame

		const search_box = Instance.new("TextBox")
		search_box.BackgroundColor3 = Utils.ObjectLightColor
		search_box.BorderSizePixel = 0
		search_box.Font = Enum.Font.GothamMedium
		search_box.PlaceholderColor3 = Color3.fromRGB(165, 165, 165)
		search_box.PlaceholderText = "Search..."
		search_box.TextColor3 = Color3.fromRGB(200, 200, 200)
		search_box.TextSize = 13
		search_box.TextXAlignment = Enum.TextXAlignment.Left
		search_box.Text = ""
		search_box.Position = UDim2.fromOffset(4, 4)
		search_box.Size = UDim2.new(1, -8, 0, 20)
		search_box.Visible = false
		AddCorner(search_box, 4)
		AddPadding(search_box, { Left = 6, Right = 6 })
		search_box.Parent = box

		const list = Instance.new("ScrollingFrame")
		list.BackgroundTransparency = 1
		list.BorderSizePixel = 0
		list.CanvasSize = UDim2.new()
		list.ScrollBarThickness = 6
		list.ScrollingDirection = Enum.ScrollingDirection.Y
		list.ScrollingEnabled = false
		list.Size = UDim2.fromScale(1, 1)
		list.Visible = false
		AddCorner(list, 4)
		AddListLayout(list, 0)
		list.Parent = box
	end

	return (dropdown_instance :: Frame & {
		read TextButton: TextButton & {
			read Caption: TextLabel,
			read UICorner: UICorner,
			read ImageLabel: ImageLabel,
			read Frame: Frame & {
				read UICorner: UICorner,
				read UIPadding: UIPadding,
				read TextLabel: TextLabel,
			},
		},
		read Frame: Frame & {
			read UICorner: UICorner,
			read TextBox: TextBox,
			read ScrollingFrame: ScrollingFrame & {
				read UICorner: UICorner,
				read UIListLayout: UIListLayout,
			},
		},
	}):Clone()
end

const function clone_option()
	if option_instance then
		return option_instance:Clone()
	end

	const button = Instance.new("TextButton")
	button.AutoButtonColor = false
	button.BackgroundTransparency = 1
	button.BorderSizePixel = 0
	button.Font = Enum.Font.GothamBold
	button.TextColor3 = Color3.fromRGB(200, 200, 200)
	button.TextSize = 14
	button.Text = ""
	add_caption(button, 24, 10)
	const check = Instance.new("TextLabel")
	check.Name = "Check"
	check.BackgroundTransparency = 1
	check.Font = button.Font
	check.TextSize = button.TextSize
	check.TextColor3 = button.TextColor3
	check.Text = utf8.char(10003)
	check.Position = UDim2.fromOffset(4, 0)
	check.Size = UDim2.fromOffset(16, 20)
	check.Parent = button
	button.Size = UDim2.new(1, 0, 0, 20)
	AddCorner(button, 4)

	const template = button :: OptionButton
	option_instance = template
	return template:Clone()
end

const function get_values(values: unknown, start_value: string?): { string }
	const seen: { [string]: boolean? } = {}
	const result = {}

	if type(values) == "table" then
		const is_array = #values > 0

		for key, value in values do
			const choice = if is_array then value else key
			if type(choice) == "string" and not seen[choice] then
				seen[choice] = true
				table.insert(result, choice)
			end
		end

		if not is_array then
			table.sort(result)
		end
	end

	if start_value and not seen[start_value] then
		table.insert(result, 1, start_value)
	end

	return result
end

return function(
	parent: Instance,
	title: string,
	id: string,
	values: unknown,
	initial_value: Types.ConfigValue?,
	on_changed: ((string, Types.ConfigValue, boolean?) -> ())?,
	options: Types.DropdownOptions?,
	on_height_changed: ((height: number) -> ())?
)
	const settings: Types.DropdownOptions = options or {}
	local choices = get_values(values, settings.Start)

	if #choices == (settings.Start and 1 or 0) and settings.Values then
		choices = get_values(settings.Values(), settings.Start)
	end

	const indent = settings.Indent == true
	const multiple = settings.Multiple == true or settings.Blacklist == true
	const blacklist = settings.Blacklist == true
	const clear = settings.Clear == true
	const has_icons = settings.Field or settings.Planter or settings.Drives

	const instance = clone_dropdown()
	ShowIf.Bind(instance, settings.ShowIf)

	const button = instance.TextButton
	const indicator = button.ImageLabel
	const badge = button.Frame
	const badge_label = badge.TextLabel

	const box = instance.Frame
	const list = box.ScrollingFrame

	const search_box = box.TextBox

	if settings.Full then
		instance.Size = UDim2.new(1, 0, 0, 20)
	elseif settings.Width then
		instance.Size = UDim2.fromOffset(settings.Width, 20)
	end

	if indent then
		const icon = Instance.new("ImageLabel")
		icon.BackgroundTransparency = 1
		icon.Image = Utils.IndentIcon
		icon.Position = UDim2.fromOffset(5, 4)
		icon.Size = UDim2.fromOffset(12, 12)
		icon.Parent = instance

		box.Position = UDim2.fromOffset(22, 24)
		button.Position = UDim2.fromOffset(22, 0)
		button.Size = UDim2.new(1, -22, 0, 20)
		if not settings.Full then
			instance.Size = UDim2.fromOffset(instance.Size.X.Offset + 22, 20)
		end
	end

	local is_open = false
	local search_query = ""
	local current_value = if clear then nil else initial_value

	const option_buttons: { OptionButton } = {}
	const search_labels: { string } = {}

	const function is_selected(value: string): boolean
		if multiple then
			const selected = type(current_value) == "table" and current_value[value] == true
			return if blacklist then not selected else selected
		end

		return current_value == value
	end

	const function render()
		if multiple then
			local count = 0
			for _, value in choices do
				if is_selected(value) then
					count += 1
				end
			end

			badge.Visible = true
			badge_label.Text = `{count}/{#choices}`
			button.Caption.Text = title
			const width =
				Services.TextService:GetTextSize(badge_label.Text, 11, badge_label.Font, Vector2.new(500, 20)).X
			button.Caption.Size = UDim2.new(1, -50 - width, 1, 0)
		else
			const selected = if type(current_value) == "string" then current_value else nil
			button.Caption.Text = if selected then `{title}: {selected}` else title
		end

		for _, option_btn in option_buttons do
			option_btn.Check.Visible = is_selected(option_btn.Name)
		end
	end

	local visible_count = 0
	const function apply_filter()
		visible_count = 0

		for index, option_btn in option_buttons do
			const show = search_query == "" or string.find(search_labels[index], search_query, 1, true) ~= nil
			option_btn.Visible = show

			if show then
				visible_count += 1
			end
		end
	end

	const function update_scroll(content_height: number, viewport_height: number)
		const max_scroll = math.max(0, content_height - viewport_height)
		list.CanvasSize = UDim2.fromOffset(0, content_height)
		list.ScrollingEnabled = max_scroll > 0
		list.CanvasPosition = Vector2.new(0, math.clamp(list.CanvasPosition.Y, 0, max_scroll))
	end

	const function set_open(open: boolean)
		-- stylua: ignore
		if is_open == open then return end
		is_open = open

		if not open then
			search_query = ""
			search_box.Text = ""

			if search_box:IsFocused() then
				search_box:ReleaseFocus()
			end
		end

		TweenService:Create(indicator, Utils.Tween08, {
			Rotation = if open then 90 else 180,
		}):Play()

		const has_search = #choices > 8
		const content_height = if open then visible_count * 20 else 0
		const list_height = math.min(content_height, 160)
		list.Size = UDim2.new(1, 0, 0, list_height)
		update_scroll(content_height, list_height)

		list.Position = UDim2.fromOffset(0, if has_search then 28 else 0)
		search_box.Visible = open and has_search
		list.Visible = open

		const open_box_height = (if has_search then 28 else 0) + list_height
		box.Size = UDim2.new(1, button.Size.X.Offset, 0, if open then open_box_height else 0)

		-- stylua: ignore start
		const target_height = if open then 24 + open_box_height else 20
		if on_height_changed then on_height_changed(target_height) end
		-- stylua: ignore end

		const tween = TweenService:Create(instance, Utils.LayoutTween, {
			Size = UDim2.new(instance.Size.X.Scale, instance.Size.X.Offset, 0, target_height),
		})
		tween:Play()
	end

	const function set_value(value: Types.ConfigValue, notify: boolean?)
		if current_value ~= value then
			current_value = value
			render()
		end

		if notify and on_changed then
			on_changed(id, value)
		end
	end

	const function select_option(value: string)
		const selected = is_selected(value)

		if multiple then
			const next_value = if type(current_value) == "table" then table.clone(current_value) else {}
			next_value[value] = if blacklist == selected then true else nil
			set_value(next_value, true)
		else
			set_open(false)

			if clear then
				if on_changed then
					on_changed(id, value)
				end
			elseif not selected then
				set_value(value, true)
			end
		end
	end

	if settings.Values or #choices > 8 then
		search_box:GetPropertyChangedSignal("Text"):Connect(function()
			if is_open then
				search_query = string.lower(search_box.Text)
				apply_filter()
				update_scroll(visible_count * 20, list.Size.Y.Offset)
			end
		end)

		search_box.FocusLost:Connect(function(entered)
			if entered and is_open and not multiple then
				for index, option_btn in option_buttons do
					if option_btn.Visible then
						select_option(choices[index])
						break
					end
				end
			end
		end)
	end

	render()
	local refresh_options = true

	button.Activated:Connect(function()
		if is_open then
			set_open(false)
			return
		end

		if settings.Values then
			const values = settings.Values()
			const new_choices = get_values(values, settings.Start)

			local changed = #new_choices ~= #choices
			if not changed then
				for index, value in new_choices do
					if choices[index] ~= value then
						changed = true
						break
					end
				end
			end

			if changed then
				choices = new_choices
				refresh_options = true
			end
		end

		if refresh_options then
			const has_search = #choices > 8
			const existing: { [string]: OptionButton? } = {}

			for _, option_btn in option_buttons do
				existing[option_btn.Name] = option_btn
			end

			table.clear(option_buttons)
			table.clear(search_labels)

			for index, value in choices do
				if has_search then
					search_labels[index] = string.lower(value)
				end

				const old_option_btn = existing[value]
				if old_option_btn then
					old_option_btn.LayoutOrder = index
					option_buttons[index] = old_option_btn
					existing[value] = nil
				else
					const option_btn = clone_option()
					option_buttons[index] = option_btn

					option_btn.Name = value
					const caption = option_btn.Caption
					caption.Text = value
					if has_icons then
						caption.Position = UDim2.fromOffset(43, 0)
						caption.Size = UDim2.new(1, -53, 1, 0)
					end
					Utils.BindMainColor(option_btn)
					option_btn.LayoutOrder = index
					option_btn.Parent = list

					if has_icons then
						-- stylua: ignore
						const image = if settings.Field then FIELD_TEXTURES[value]
							elseif settings.Planter then PLANTER_TEXTURES[value]
							else DRIVES_TEXTURES[value]

						if image then
							const icon = Instance.new("ImageLabel")
							icon.BackgroundTransparency = 1
							icon.Image = image
							icon.Size = UDim2.fromOffset(15, 15)
							icon.Position = UDim2.new(0, 23, 0.5, -7.5)
							icon.ZIndex = 2
							icon.Parent = option_btn
						end
					end

					-- stylua: ignore start
					option_btn.MouseEnter:Connect(function() option_btn.BackgroundTransparency = 0 end)
					option_btn.MouseLeave:Connect(function() option_btn.BackgroundTransparency = 1 end)
					-- stylua: ignore end

					option_btn.Activated:Connect(function()
						select_option(value)
					end)
				end
			end

			-- stylua: ignore
			for _, option_btn in existing do option_btn:Destroy() end
			refresh_options = false
			render()
		end

		if #choices > 0 then
			apply_filter()
			set_open(true)
		end
	end)

	const events_map = Config.GetEvents(id)

	events_map.Update = function(new_value)
		if not clear then
			set_value(new_value)
		end
	end
	events_map.DropdownClose = function()
		set_open(false)
	end

	instance.Parent = parent
	return instance
end
