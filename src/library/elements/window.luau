const TweenService = require("@s/services").TweenService
const CreateBar = require("@s/library/elements/bar")
const Utils = require("@s/library/utils")

const MIN_SCALE = 0.5
const MAX_SCALE = 2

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
	local scale = 1

	const ui_scale = Instance.new("UIScale")
	ui_scale.Parent = window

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
	end)

	const function SetSize(width: number, height: number): Vector2
		expanded_size = clamp_size(viewport.AbsoluteSize / scale, minimum_size, Vector2.new(width, height))
		window.Size = window_size()

		-- stylua: ignore
		if on_size_changed then on_size_changed(expanded_size) end
		return expanded_size
	end

	const function SetScale(value: number)
		scale = math.clamp(value, MIN_SCALE, MAX_SCALE)
		ui_scale.Scale = scale
		SetSize(expanded_size.X, expanded_size.Y)
		window.Position = Utils.CenteredPosition(viewport.AbsoluteSize, expanded_size * scale)
	end

	const drag = Instance.new("UIDragDetector")
	drag.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
	drag.Parent = resize

	local drag_start: Vector2
	local size_start: Vector2

	drag.DragStart:Connect(function(position: Vector2)
		drag_start = position
		size_start = expanded_size
	end)

	drag.DragContinue:Connect(function(position: Vector2)
		const size = size_start + (position - drag_start) / scale
		SetSize(size.X, size.Y)
	end)

	const function GetExpandedSize(): Vector2
		return expanded_size
	end

	return {
		Bar = Bar,
		SetCollapsed = SetCollapsed,

		SetSize = SetSize,
		SetScale = SetScale,
		GetExpandedSize = GetExpandedSize,
	}
end
