const Types = require("@s/types")
const Config = require("@s/core/config")
const StickerNames = require("@s/utils/sticker_names")

const Remotes = require("@s/remotes")
const StickerTypes = Remotes.StickerTypes

const Utils = require("@s/library/utils")
const CreateModal = require("@s/library/elements/modal")
const CreateDropdown = require("@s/library/elements/dropdown")
const CreateButton = require("@s/library/elements/button")

const Services = require("@s/services")
const TextService = Services.TextService
const TweenService = Services.TweenService
const GuiService = Services.GuiService

const CELL_GAP = 4
const ICON_SIZE = UDim2.fromScale(1, 1)
const HOVER_SIZE = UDim2.fromScale(1.3, 1.3)
local next_filter_id = 0
const modal_instances: { [string]: Frame? } = {}

type Tile = {
	Button: ImageButton,
	Icon: ImageLabel,
	Check: TextLabel,

	Name: string,
	SearchName: string,
	Buff: string?,
	ID: number,
}

return function(library: Types.UI, mode: "stacker" | "discard")
	const modal_instance = modal_instances[mode]
	if modal_instance then
		modal_instance:Destroy()
		modal_instances[mode] = nil
		return
	end

	const stacker = mode == "stacker"
	const id = if stacker then "stacker_stickers" else "discard_stickers"

	const screen = library.Screen
	const modal = CreateModal(screen, library.Main, if stacker then "Stacker Stickers" else "Discard Stickers")
	modal_instances[mode] = modal.Instance

	const box = modal.Box
	const search = box.TextBox

	const grid = Instance.new("Frame")
	grid.AutomaticSize = Enum.AutomaticSize.XY
	grid.BackgroundTransparency = 1
	grid.LayoutOrder = 2
	grid.Parent = box

	const layout = Instance.new("UIGridLayout")
	layout.CellSize = UDim2.fromOffset(52, 52)
	layout.CellPadding = UDim2.fromOffset(4, 4)
	layout.FillDirectionMaxCells = 20
	layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = grid

	const tooltip = Instance.new("TextLabel")
	tooltip.BackgroundColor3 = Color3.fromRGB(1, 1, 1)
	tooltip.BackgroundTransparency = 0.3
	tooltip.BorderSizePixel = 0
	tooltip.Font = Enum.Font.Highway
	tooltip.TextColor3 = Color3.new(1, 1, 1)
	tooltip.TextSize = 20
	tooltip.TextWrapped = true
	tooltip.Visible = false
	tooltip.ZIndex = 10
	Utils.AddCorner(tooltip, 4)
	Utils.AddPadding(tooltip, { Left = 5, Right = 5, Top = 3, Bottom = 3 })
	tooltip.Parent = screen

	const function hide_tooltip(tile: Tile)
		TweenService:Create(tile.Icon, Utils.Tween10, { Size = ICON_SIZE }):Play()
		tooltip.Visible = false
	end

	const function show_tooltip(tile: Tile)
		TweenService:Create(tile.Icon, Utils.Tween16, {
			Size = HOVER_SIZE,
		}):Play()

		const text = if tile.Buff then `{tile.Name}\n{tile.Buff}` else tile.Name
		const size = TextService:GetTextSize(text, tooltip.TextSize, tooltip.Font, Vector2.new(500, 200))
		tooltip.Size = UDim2.fromOffset(size.X + 10, size.Y + 6)

		const button = tile.Button
		const inset = GuiService:GetGuiInset()
		const position = button.AbsolutePosition + inset

		tooltip.Position = UDim2.fromOffset(
			position.X + button.AbsoluteSize.X / 2 - tooltip.Size.X.Offset / 2,
			position.Y - tooltip.Size.Y.Offset - CELL_GAP
		)

		tooltip.Text = text
		tooltip.Visible = true
	end

	const tiles: { [string]: Tile? } = {}
	local filter = "All"

	const select_all = CreateButton(box, "Select All")
	select_all.LayoutOrder = 1
	select_all.Size = UDim2.fromOffset(150, 20)

	const function update()
		const enabled = Config.Values[id]
		assert(type(enabled) == "table")

		const query = string.lower(search.Text)
		const stack = Remotes.Cache().Stickers.Stack
		const stacked = if stack then stack.IDs or {} else {}

		local visible_count = 0
		local all_selected = true

		for _, tile in tiles do
			const checked = enabled[tile.Name] == true
			const matches = string.find(tile.SearchName, query, 1, true) ~= nil

			const visible = matches
				and (
					filter == "All"
					or filter == "Enabled" and checked
					or filter == "Disabled" and not checked
					or filter == "Not Stacked" and tile.Buff ~= nil and not table.find(stacked, tile.ID)
				)

			tile.Check.Visible = checked
			tile.Button.Visible = visible

			if visible then
				visible_count += 1
				if not checked then
					all_selected = false
				end
			end
		end

		select_all.Text = if visible_count > 0 and all_selected then "Deselect All" else "Select All"
	end

	select_all.Activated:Connect(function()
		const enabled = Config.Values[id]
		assert(type(enabled) == "table")

		local has_visible = false
		local all_selected = true

		for _, tile in tiles do
			if tile.Button.Visible then
				has_visible = true
				if enabled[tile.Name] ~= true then
					all_selected = false
					break
				end
			end
		end

		if not has_visible then
			return
		end

		const value = table.clone(enabled)
		const target: boolean? = if all_selected then nil else true

		for _, tile in tiles do
			if tile.Button.Visible then
				value[tile.Name] = target
			end
		end

		Config.Set(id, value)
	end)

	next_filter_id += 1
	const filter_id = `sticker_modal_filter_{next_filter_id}`

	const filters = { "All", "Enabled", "Disabled" }
	if stacker then
		table.insert(filters, "Not Stacked")
	end

	CreateDropdown(box, "Filter", filter_id, filters, filter, function(_, value)
		if type(value) == "string" then
			filter = value
			box.CanvasPosition = Vector2.zero
			update()
		end
	end, { Width = 150 })

	for _, name in StickerNames do
		const data = StickerTypes[name]

		if stacker and not data.StackBuffDesc then
			continue
		end

		const button = Instance.new("ImageButton")
		button.BackgroundTransparency = 1
		button.LayoutOrder = data.SortID

		const icon = Instance.new("ImageLabel")
		icon.AnchorPoint = Vector2.new(0.5, 0.5)
		icon.BackgroundTransparency = 1
		icon.Image = data.Image
		icon.Position = UDim2.fromScale(0.5, 0.5)
		icon.Size = ICON_SIZE
		icon.Parent = button

		const check = Instance.new("TextLabel")
		check.AnchorPoint = Vector2.new(1, 1)
		check.BackgroundTransparency = 1
		check.TextScaled = true
		check.Text = "✅"
		check.Position = UDim2.fromScale(1, 1)
		check.Size = UDim2.fromScale(0.3, 0.3)
		check.Parent = button
		check.ZIndex = 2

		const tile: Tile = {
			Button = button,
			Icon = icon,
			Check = check,

			Name = name,
			SearchName = string.lower(name),
			Buff = data.StackBuffDesc,
			ID = data.ID,
		}

		tiles[name] = tile
		button.Parent = grid

		button.MouseEnter:Connect(function()
			show_tooltip(tile)
		end)

		button.MouseLeave:Connect(function()
			hide_tooltip(tile)
		end)

		button.Activated:Connect(function()
			const enabled = Config.Values[id]
			assert(type(enabled) == "table")

			const value = table.clone(enabled)
			value[name] = not value[name] or nil
			Config.Set(id, value)
		end)
	end

	search:GetPropertyChangedSignal("Text"):Connect(function()
		box.CanvasPosition = Vector2.zero
		update()
	end)

	const unsubscribe = Config.Subscribe(id, update)
	update()

	modal.Instance.Destroying:Once(function()
		modal_instances[mode] = nil
		unsubscribe()
		tooltip:Destroy()
	end)
end
