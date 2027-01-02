const Types = require("@s/types")
const State = require("@s/state")

const Services = require("@s/services")
const TweenService = Services.TweenService

const ShowIf = require("@s/library/show_if")
const Utils = require("@s/library/utils")
const AddCorner = Utils.AddCorner
const AddPadding = Utils.AddPadding
const AddListLayout = Utils.AddListLayout

local folder_instance: Frame
const function clone_folder()
	if not folder_instance then
		const folder = Instance.new("Frame")
		folder_instance = folder

		folder.BackgroundColor3 = Utils.TabsBackColor
		folder.BackgroundTransparency = 1
		folder.BorderSizePixel = 0
		folder.ClipsDescendants = true
		folder.Size = UDim2.new(1, 0, 0, 23)
		AddCorner(folder, 4)

		const header = Instance.new("TextButton")
		header.AutoButtonColor = false
		header.Text = ""
		header.BackgroundColor3 = Utils.FolderColor
		header.BorderSizePixel = 0
		header.ClipsDescendants = true
		header.Size = UDim2.new(1, 0, 0, 23)
		AddCorner(header, 4)
		header.Parent = folder

		const title = Instance.new("TextLabel")
		title.BackgroundTransparency = 1
		title.Font = Enum.Font.GothamBold
		title.TextColor3 = Color3.fromRGB(200, 200, 200)
		title.TextSize = 13
		title.TextXAlignment = Enum.TextXAlignment.Left
		title.TextTruncate = Enum.TextTruncate.AtEnd
		title.Position = UDim2.fromOffset(10, 0)
		title.Size = UDim2.new(1, -40, 1, 0)
		title.Parent = header

		const indicator = Instance.new("ImageLabel")
		indicator.BackgroundTransparency = 1
		indicator.Image = Utils.Indicator
		indicator.Rotation = 180
		indicator.Position = UDim2.new(1, -25, 0.5, -10)
		indicator.Size = UDim2.fromOffset(20, 20)
		indicator.Parent = header

		const box = Instance.new("Frame")
		box.Name = "Box"
		box.BackgroundTransparency = 1
		box.ClipsDescendants = true
		box.Position = UDim2.fromOffset(0, 21)
		box.Size = UDim2.new(1, 0, 1, -21)
		box.Visible = false
		AddCorner(box, 4)
		AddListLayout(box, 4)
		AddPadding(box, { Top = 12, Left = 10, Right = 10 })
		box.Parent = folder
	end

	return (folder_instance :: Frame & {
		read UICorner: UICorner,
		read Box: Frame & {
			read UICorner: UICorner,
			read UIListLayout: UIListLayout,
			read UIPadding: UIPadding,
		},
		read TextButton: TextButton & {
			read UICorner: UICorner,
			read TextLabel: TextLabel,
			read ImageLabel: ImageLabel,
		},
	}):Clone()
end

return function(
	tab: Types.Tab?,
	title: string,
	left_parent: Instance,
	right_parent: Instance?,
	options: Types.FolderOptions?
)
	const instance = clone_folder()
	const box = instance.Box
	const padding = box.UIPadding
	const layout = box.UIListLayout

	const header = instance.TextButton
	const ui_corner = header.UICorner
	const indicator = header.ImageLabel

	const right = if options then options.Right else nil
	const enabled = if options then options.Enabled else nil
	const enabled_when_desktop = if options then options.Enabled_D else nil
	const instant_resize = if options then options.InstantResize else nil

	header.TextLabel.Text = title
	instance.Parent = if State.Desktop and right then right_parent else left_parent

	local is_open = false
	const pushed_heights: { [GuiObject]: number? } = {}
	setmetatable(pushed_heights, { __mode = "k" })

	const function finish_closing()
		box.Visible = false
		ui_corner.BottomLeftRadius = UDim.new(0, 4)
		ui_corner.BottomRightRadius = UDim.new(0, 4)
	end

	const function resize(height: number, closing: boolean?)
		const size = UDim2.new(1, 0, 0, height)
		const transparency = if closing then 1 else 0

		if instant_resize then
			instance.Size = size
			instance.BackgroundTransparency = transparency

			if closing then
				finish_closing()
			end
		else
			const tween = TweenService:Create(instance, Utils.LayoutTween, {
				Size = size,
				BackgroundTransparency = transparency,
			})

			if closing then
				tween.Completed:Once(function(state)
					if state == Enum.PlaybackState.Completed and not is_open then
						finish_closing()
					end
				end)
			end

			tween:Play()
		end
	end

	local refresh_folder: () -> ()

	const rows = ShowIf.Track(box, function()
		refresh_folder()
	end)

	const function get_open_height(): number
		local height = 21 + 10 + padding.PaddingTop.Offset + padding.PaddingBottom.Offset
		local visible_count = 0

		for _, child in box:GetChildren() do
			if child:IsA("GuiObject") then
				const target = rows.GetTargetHeight(child)
				if target ~= nil then
					height += pushed_heights[child] or target
					visible_count += 1
				end
			end
		end

		if visible_count > 1 then
			height += (visible_count - 1) * layout.Padding.Offset
		end

		return height
	end

	-- When config loads and all showifs change at once
	local refresh_pending = false

	refresh_folder = function()
		-- stylua: ignore
		if refresh_pending then return end
		refresh_pending = true

		task.defer(function()
			refresh_pending = false

			if is_open and instance.Parent then
				const height = get_open_height()
				rows.ApplyPending(true)
				resize(height)
			else
				rows.ApplyPending(false)
			end
		end)
	end

	const function SetChildHeight(child: GuiObject, height: number?)
		rows.FinishTransition(child)
		pushed_heights[child] = height
		refresh_folder()
	end

	const function SetLayout(desktop: boolean?)
		instance.Parent = if State.Desktop and right then right_parent else left_parent
	end

	const function SetOpen(open: boolean)
		-- stylua: ignore
		if is_open == open then return end
		is_open = open

		if open then
			box.Visible = true
			ui_corner.BottomLeftRadius = UDim.new(0, 0)
			ui_corner.BottomRightRadius = UDim.new(0, 0)
		end

		resize(if open then get_open_height() else 23, not open)

		TweenService:Create(indicator, Utils.Tween08, {
			Rotation = if open then 90 else 180,
		}):Play()
	end

	header.Activated:Connect(function()
		SetOpen(not is_open)
	end)

	if enabled or enabled_when_desktop and State.Desktop then
		SetOpen(true)
	end

	local hidden = false
	local filtered = false
	local on_availability_changed: (() -> ())?

	const function OnAvailabilityChanged(callback: () -> ())
		on_availability_changed = callback
	end

	const function IsHidden(): boolean
		return hidden
	end

	const function SetFiltered(is_filtered: boolean)
		filtered = is_filtered
		instance.Visible = not hidden and not filtered
	end

	ShowIf.Bind(instance, options and options.ShowIf, function(visible)
		const changed = hidden == visible
		hidden = not visible
		instance.Visible = not hidden and not filtered

		if changed and on_availability_changed then
			on_availability_changed()
		end
	end)

	export type Folder2 = {
		read Instance: Frame,
		read Box: Frame,
		read IsHidden: () -> boolean,
		read OnAvailabilityChanged: (callback: () -> ()) -> (),
		read SetFiltered: (is_filtered: boolean) -> (),
		read SetLayout: (desktop: boolean?) -> (),
		read SetOpen: (open: boolean) -> (),
		read SetChildHeight: (child: GuiObject, height: number) -> (),
	}

	const Folder: Folder2 = {
		Instance = instance,
		Box = box,
		IsHidden = IsHidden,
		OnAvailabilityChanged = OnAvailabilityChanged,
		SetFiltered = SetFiltered,
		SetLayout = SetLayout,
		SetOpen = SetOpen,
		SetChildHeight = SetChildHeight,
	}

	if tab then
		table.insert(tab.Folders, Folder)
	end
	return Folder
end
