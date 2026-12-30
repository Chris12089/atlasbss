const Types = require("@s/types")
const Config = require("@s/core/config")
const Player = require("@s/services").LocalPlayer

const Hive = require("@s/features/hive")
const Core = require("@s/features/hive_core")
const Select = require("@s/features/hive_select")

const Utils = require("@s/library/utils")
const CreateModal = require("@s/library/elements/modal")
const CreateButton = require("@s/library/elements/button")

--a cell is a hexagon with a flat top
const CELL = Vector2.new(56, 48)
const GAP = 3
const STEP = Vector2.new(CELL.X * 0.75 + GAP, CELL.Y + GAP)
const BORDER = 6
const UPDATE_SECONDS = 0.5
--high enough for the whole hive; a small screen scrolls
const WINDOW = Vector2.new(300, 670)
const SCREEN_MARGIN = 16

const EMPTY_COLOR = Color3.fromRGB(45, 45, 45)
const PLAIN_COLOR = Color3.fromRGB(60, 60, 60)
const SELECTED_COLOR = Color3.fromRGB(70, 220, 90)
const GIFTED_COLOR = Color3.fromRGB(255, 205, 50)

const TITLES: { [Select.Mode]: string } = {
	jelly = "Royal Jelly: Select Bees",
	mutations = "Mutations: Select Bees",
}
const HINTS: { [Select.Mode]: string } = {
	jelly = "Click bees to replace. Dark ones are locked.",
	mutations = "Click bees to feed. Dark ones are done already.",
}

type Tile = {
	Button: TextButton,
	Border: (Color3) -> (),
	Fill: (Color3) -> (),
	Face: ImageLabel,
	Level: TextLabel,
	Name: TextLabel,
	Check: TextLabel,
	Slot: Core.Slot,
	Key: string,
}

const modal_instances: { [Select.Mode]: Frame? } = {}

--- The cells of our hive in the world. They show the bees with the faces and colors of the game.
const function find_cells(): Instance?
	for _, hive in workspace.Honeycombs:GetChildren() do
		const owner = hive:FindFirstChild("Owner")
		if owner and owner:IsA("ObjectValue") and owner.Value == Player then
			return hive:FindFirstChild("Cells")
		end
	end
	return nil
end

const function find_part(cells: Instance?, key: string, name: string): Instance?
	const cell = if cells then cells:FindFirstChild("C" .. key) else nil
	return if cell then cell:FindFirstChild(name) else nil
end

const function create_label(parent: Instance, size: number): TextLabel
	const label = Instance.new("TextLabel")
	label.BackgroundTransparency = 1
	label.Font = Enum.Font.GothamBold
	label.TextColor3 = Color3.new(1, 1, 1)
	label.TextSize = size
	label.TextStrokeTransparency = 0
	label.Parent = parent
	return label
end

--- A hexagon made of four quarters, each with one corner cut off by a hard step in its gradient. Rotated frames would
--- not be clipped by the scrolling box. Returns the function that colors it.
const function create_hexagon(parent: GuiObject, size: Vector2): (Color3) -> ()
	const w, h = size.X / 2, size.Y / 2
	--the cut goes from the middle of the flat edge to the corner at the side
	const angle = math.deg(math.atan2(w / 2, h))
	const cut = (w / 2 * h) / (w * h + h * w / 2)
	const step = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(cut - 0.015, 1),
		NumberSequenceKeypoint.new(cut + 0.015, 0),
		NumberSequenceKeypoint.new(1, 0),
	})

	const quarters: { Frame } = {}
	for _, right in { false, true } do
		for _, bottom in { false, true } do
			const frame = Instance.new("Frame")
			frame.BorderSizePixel = 0
			frame.Position = UDim2.new(0.5, if right then 0 else -w, 0.5, if bottom then 0 else -h)
			frame.Size = UDim2.fromOffset(w, h)

			const gradient = Instance.new("UIGradient")
			const turn = if right then 180 - angle else angle
			gradient.Rotation = if bottom then -turn else turn
			gradient.Transparency = step
			gradient.Parent = frame

			frame.Parent = parent
			table.insert(quarters, frame)
		end
	end

	return function(color)
		for _, frame in quarters do
			frame.BackgroundColor3 = color
		end
	end
end

const function create_tile(grid: Frame, x: number, y: number): Tile
	const button = Instance.new("TextButton")
	button.AutoButtonColor = false
	button.BackgroundTransparency = 1
	button.Text = ""
	--narrower than the hexagon, because those reach between their neighbors
	button.Size = UDim2.fromOffset(STEP.X, CELL.Y)
	--as in the game: row 1 is at the bottom and every second column sits half a cell higher
	button.Position = UDim2.fromOffset(
		(x - 1) * STEP.X + (CELL.X - STEP.X) / 2 + BORDER / 2,
		(Core.Rows - y + (if x % 2 == 0 then 0 else 0.5)) * STEP.Y + BORDER / 2
	)

	const border = create_hexagon(button, CELL + Vector2.new(BORDER, BORDER))
	const fill = create_hexagon(button, CELL)

	const face = Instance.new("ImageLabel")
	face.AnchorPoint = Vector2.new(0.5, 0.5)
	face.BackgroundTransparency = 1
	face.Position = UDim2.new(0.5, 0, 0.5, -11)
	face.Size = UDim2.fromOffset(22, 22)
	face.Parent = button

	const level = create_label(button, 9)
	level.AnchorPoint = Vector2.new(0.5, 0.5)
	level.Position = UDim2.new(0.5, 0, 0.5, 17)
	level.Size = UDim2.fromOffset(24, 10)

	const name = create_label(button, 10)
	name.AnchorPoint = Vector2.new(0.5, 0.5)
	name.Position = UDim2.new(0.5, 0, 0.5, 7)
	name.Size = UDim2.fromOffset(CELL.X - 6, 11)
	name.TextScaled = true

	const check = create_label(button, 14)
	check.Position = UDim2.fromOffset(0, 3)
	check.Size = UDim2.fromOffset(14, 14)
	check.Text = "✅"

	button.Parent = grid
	return {
		Button = button,
		Border = border,
		Fill = fill,
		Face = face,
		Level = level,
		Name = name,
		Check = check,
		Slot = { X = x, Y = y },
		Key = `{x},{y}`,
	}
end

const function describe(mode: Select.Mode, tile: Tile): string
	const bee = Hive.Bee(tile.Slot)
	if not bee then
		return "Empty slot"
	end

	const lines = { Core.Title(bee) }
	const mutations = Core.Mutations(bee)
	if #mutations > 0 then
		table.insert(lines, table.concat(mutations, ", "))
	end

	const status, reason = Select.Check(mode, bee)
	if status == "done" then
		table.insert(lines, if mode == "jelly" then "Already the wanted bee" else "Already has a wanted mutation")
	elseif reason then
		table.insert(lines, reason)
	end
	return table.concat(lines, "\n")
end

return function(library: Types.UI, mode: Select.Mode)
	const open = modal_instances[mode]
	if open then
		open:Destroy()
		modal_instances[mode] = nil
		return
	end

	const modal = CreateModal(
		library.Screen,
		library.Main,
		TITLES[mode],
		Vector2.new(WINDOW.X, math.min(WINDOW.Y, library.Screen.AbsoluteSize.Y - SCREEN_MARGIN))
	)
	const instance = modal.Instance
	modal_instances[mode] = instance

	--it is higher than the menu, so it can need to start above it
	const position = instance.Position
	const lowest = library.Screen.AbsoluteSize.Y - instance.Size.Y.Offset - 8
	instance.Position = UDim2.new(position.X, UDim.new(0, math.max(8, math.min(position.Y.Offset, lowest))))

	const box = modal.Box
	box.TextBox.Visible = false

	const info = create_label(box, 13)
	info.Font = Enum.Font.GothamMedium
	info.LayoutOrder = 1
	info.Size = UDim2.new(1, 0, 0, 48)
	info.Text = HINTS[mode]
	info.TextStrokeTransparency = 1
	info.TextWrapped = true

	const grid = Instance.new("Frame")
	grid.BackgroundTransparency = 1
	grid.LayoutOrder = 2
	grid.Size = UDim2.fromOffset(
		(Core.Columns - 1) * STEP.X + CELL.X + BORDER,
		(Core.Rows + 0.5) * STEP.Y + BORDER
	)
	grid.Parent = box

	const tiles: { Tile } = {}
	local hovered: Tile?

	const function update()
		const selected = Select.Selected(mode)
		const cells = find_cells()

		for _, tile in tiles do
			const bee = Hive.Bee(tile.Slot)
			const on = selected[tile.Key] == true
			const usable = bee ~= nil and Select.Check(mode, bee) == "free"
			const back = find_part(cells, tile.Key, "Backplate")
			const plate = find_part(cells, tile.Key, "Faceplate")
			const decal = if plate then plate:FindFirstChildWhichIsA("Decal") else nil

			const bright = usable or on
			const shade = if bright then 0 else 0.65
			const color = if bee and back and back:IsA("BasePart") then back.Color else EMPTY_COLOR
			tile.Fill(color:Lerp(Utils.ModalBackgroundColor, shade))

			tile.Face.Image = if bee and decal then decal.Texture else ""
			tile.Face.ImageTransparency = if bright then 0 else 0.6
			tile.Level.Text = if bee and bee.Lvl then tostring(bee.Lvl) else ""
			tile.Name.Text = if bee then bee.Type else ""
			tile.Check.Visible = on

			const gifted = bee ~= nil and Core.IsGifted(bee)
			tile.Border(if on
				then SELECTED_COLOR
				else (if gifted then GIFTED_COLOR else PLAIN_COLOR):Lerp(Utils.ModalBackgroundColor, shade))
		end

		info.Text = if hovered then describe(mode, hovered) else HINTS[mode]
	end

	for x = 1, Core.Columns do
		for y = 1, Core.Rows do
			const tile = create_tile(grid, x, y)
			table.insert(tiles, tile)

			tile.Button.MouseEnter:Connect(function()
				hovered = tile
				info.Text = describe(mode, tile)
			end)
			tile.Button.MouseLeave:Connect(function()
				if hovered == tile then
					hovered = nil
					info.Text = HINTS[mode]
				end
			end)

			tile.Button.Activated:Connect(function()
				hovered = tile
				const bee = Hive.Bee(tile.Slot)
				--a bee that is selected can always be taken out again
				if Select.Selected(mode)[tile.Key] or bee and Select.Check(mode, bee) == "free" then
					Select.Toggle(mode, tile.Key)
				else
					info.Text = describe(mode, tile)
				end
			end)
		end
	end

	const clear_id = Select.Settings[mode] .. "_clear"
	Config.OnChange(clear_id, function()
		Select.Clear(mode)
	end)
	const clear = CreateButton(box, "Clear Selection", clear_id)
	clear.LayoutOrder = 3

	const unsubscribe = Config.Subscribe(Select.Settings[mode], update)
	update()

	--the bees change while they are rolled
	const refresh = task.spawn(function()
		while true do
			task.wait(UPDATE_SECONDS)
			update()
		end
	end)

	instance.Destroying:Once(function()
		modal_instances[mode] = nil
		task.cancel(refresh)
		unsubscribe()
	end)
end
