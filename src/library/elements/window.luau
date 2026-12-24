const TweenService = require("@s/services").TweenService
const CreateBar = require("@s/library/elements/bar")
const Utils = require("@s/library/utils")

const function clamp_size(viewport: Vector2, minimum_size: Vector2, size: Vector2): Vector2
	const max_width = math.max(120, viewport.X - 16)
	const max_height = math.max(120, viewport.Y - 16)
	const min_width = math.min(minimum_size.X, max_width)
	const min_height = math.min(minimum_size.Y, max_height)

	-- stylua: ignore
	return Vector2.new(
		math.clamp(size.X, min_width, max_width),
		math.clamp(size.Y, min_height, max_height)
	)
end

type Options = {
	OnSizeChanged: ((Vector2) -> ())?,
	PreviewDrag: boolean?,
}

return function(
	window: GuiObject,
	title: string,
	viewport: ScreenGui,
	initial_size: Vector2,
	minimum_size: Vector2,
	options: Options?
)
	local expanded_size = clamp_size(viewport.AbsoluteSize, minimum_size, initial_size)
	local collapsed = false

	const function window_size(): UDim2
		return UDim2.fromOffset(expanded_size.X, if collapsed then 25 else expanded_size.Y)
	end

	const on_size_changed = if options then options.OnSizeChanged else nil
	window.Size = window_size()

	const resize = Instance.new("Frame")
	resize.AnchorPoint = Vector2.new(1, 1)
	resize.BackgroundTransparency = 1
	resize.Position = UDim2.fromScale(1, 1)
	resize.Size = UDim2.fromOffset(20, 20)
	resize.Parent = window

	const Bar, SetCollapsed = CreateBar(window, title, function(is_collapsed)
		collapsed = is_collapsed
		resize.Visible = not collapsed

		const tween = TweenService:Create(window, Utils.Tween10, {
			Size = window_size(),
		})

		tween:Play()
		return tween
	end, if options and options.PreviewDrag then viewport else nil)

	const function SetSize(width: number, height: number): Vector2
		expanded_size = clamp_size(viewport.AbsoluteSize, minimum_size, Vector2.new(width, height))
		window.Size = window_size()

		-- stylua: ignore
		if on_size_changed then on_size_changed(expanded_size) end
		return expanded_size
	end

	const drag = Instance.new("UIDragDetector")
	drag.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
	drag.Parent = resize

	local drag_start: Vector2
	local size_start: Vector2

	drag.DragStart:Connect(function(position: Vector2)
		drag_start = position
		size_start = window.AbsoluteSize
	end)

	drag.DragContinue:Connect(function(position: Vector2)
		const size = size_start + (position - drag_start)
		SetSize(size.X, size.Y)
	end)

	const function GetExpandedSize(): Vector2
		return expanded_size
	end

	return {
		Bar = Bar,
		SetCollapsed = SetCollapsed,

		SetSize = SetSize,
		GetExpandedSize = GetExpandedSize,
	}
end
