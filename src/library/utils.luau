const Types = require("@s/types")
const INDICATOR = "https://www.roblox.com/Thumbs/Asset.ashx?width=420&height=420&assetId=4731371541"
const SETTINGS_ICON = "rbxassetid://10734950309"
const INDENT_ICON = "rbxassetid://10709812485"

local MAIN_COLOR = Color3.fromRGB(41, 74, 122)
const ORIGINAL_COLOR = MAIN_COLOR

const BACKGROUND_COLOR = Color3.fromRGB(21, 22, 23)
const MODAL_BACKGROUND_COLOR = Color3.fromRGB(27, 27, 29)
const TABS_BACK_COLOR = Color3.fromRGB(30, 30, 30)
const MODAL_TABS_BACK_COLOR = Color3.fromRGB(33, 33, 33)
const FOLDER_COLOR = Color3.fromRGB(42, 42, 42)
const OBJECT_COLOR = Color3.fromRGB(52, 53, 56)
const OBJECT_LIGHT_COLOR = Color3.fromRGB(65, 67, 71)

const function AddCorner(parent: Instance, radius: number)
	const corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, radius)
	corner.Parent = parent
	return corner
end

const function AddListLayout(parent: Instance, padding: number)
	const layout = Instance.new("UIListLayout")
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, padding)
	layout.Parent = parent
	return layout
end

export type PaddingValues = {
	Top: number?,
	Bottom: number?,
	Left: number?,
	Right: number?,
}

-- stylua: ignore
--- `values`: Optional `Top`, `Bottom`, `Left` and `Right` offsets in pixels.
const function AddPadding(parent: Instance, values: PaddingValues)
	const padding = Instance.new("UIPadding")
	if values.Top then    padding.PaddingTop = UDim.new(0, values.Top) end
	if values.Bottom then padding.PaddingBottom = UDim.new(0, values.Bottom) end
	if values.Left then   padding.PaddingLeft = UDim.new(0, values.Left) end
	if values.Right then  padding.PaddingRight = UDim.new(0, values.Right) end
	padding.Parent = parent
	return padding
end

const function AddSwitchIcon(switch: Types.SwitchInstance, image: string): ImageLabel
	const icon = Instance.new("ImageLabel")
	icon.BackgroundTransparency = 1
	icon.Image = image
	icon.Position = UDim2.fromOffset(25, 0)
	icon.Size = UDim2.fromOffset(20, 20)
	icon.Parent = switch

	const label = switch.TextLabel
	label.Position = UDim2.fromOffset(50, 0)
	label.Size = UDim2.new(1, label.Size.X.Offset - 25, 0, 20)
	return icon
end

-- stylua: ignore
const function CenteredPosition(viewport: Vector2, size: Vector2): UDim2
	return UDim2.fromOffset(
		math.max(8, (viewport.X - size.X) / 2),
		math.max(8, (viewport.Y - size.Y) / 2)
	)
end

const accent_backgrounds: {
	[GuiObject]: boolean?,
} = setmetatable({}, { __mode = "k" })

const function BindMainColor(instance: GuiObject)
	instance.BackgroundColor3 = MAIN_COLOR
	accent_backgrounds[instance] = true

	instance.Destroying:Once(function()
		accent_backgrounds[instance] = nil
	end)
end

const function SetMainColor(color: Color3)
	if color ~= MAIN_COLOR then
		MAIN_COLOR = color

		for instance in accent_backgrounds do
			instance.BackgroundColor3 = color
		end
	end
end

local window_transparency = 0.15
const transparency_bindings: { [GuiObject]: number } = setmetatable({}, { __mode = "k" })

const function apply_transparency(instance: GuiObject, base: number)
	instance.BackgroundTransparency = base + (1 - base) * window_transparency
end

--- Registers a background surface so the window transparency setting affects it.
const function BindTransparency(instance: GuiObject, base: number?)
	const base_transparency = base or 0
	transparency_bindings[instance] = base_transparency
	apply_transparency(instance, base_transparency)

	instance.Destroying:Once(function()
		transparency_bindings[instance] = nil
	end)
end

const function UnbindTransparency(instance: GuiObject)
	transparency_bindings[instance] = nil
end

const function SetTransparency(value: number)
	window_transparency = math.clamp(value, 0, 1)

	for instance, base in transparency_bindings do
		apply_transparency(instance, base)
	end
end

const function GetTransparency(): number
	return window_transparency
end

--- Returns the transparency a surface with `extra` base transparency should use.
const function SurfaceTransparency(extra: number?): number
	const base = extra or 0
	return base + (1 - base) * window_transparency
end

return {
	Indicator = INDICATOR,
	SettingsIcon = SETTINGS_ICON,
	IndentIcon = INDENT_ICON,

	OriginalColor = ORIGINAL_COLOR,
	BackgroundColor = BACKGROUND_COLOR,
	ModalBackgroundColor = MODAL_BACKGROUND_COLOR,
	TabsBackColor = TABS_BACK_COLOR,
	ModalTabsBackColor = MODAL_TABS_BACK_COLOR,
	FolderColor = FOLDER_COLOR,
	ObjectColor = OBJECT_COLOR,
	ObjectLightColor = OBJECT_LIGHT_COLOR,

	MainColor = function()
		return MAIN_COLOR
	end,

	SetMainColor = SetMainColor,
	BindMainColor = BindMainColor,

	SetTransparency = SetTransparency,
	GetTransparency = GetTransparency,
	BindTransparency = BindTransparency,
	UnbindTransparency = UnbindTransparency,
	SurfaceTransparency = SurfaceTransparency,

	AddCorner = AddCorner,
	AddListLayout = AddListLayout,
	AddPadding = AddPadding,
	AddSwitchIcon = AddSwitchIcon,
	CenteredPosition = CenteredPosition,

	Tween08 = TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	Tween10 = TweenInfo.new(0.10, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	Tween12 = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	Tween16 = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	LayoutTween = TweenInfo.new(0.08, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
}
