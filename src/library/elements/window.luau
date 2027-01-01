const TweenService = require("@s/services").TweenService
const CreateBar = require("@s/library/elements/bar")
const Utils = require("@s/library/utils")

const function clamp_size(viewport: Vector2, minimum_size: Vector2, size: Vector2, scale: number): Vector2
	const max_width = math.max(120, (viewport.X - 16) / scale)
	const max_height = math.max(120, (viewport.Y - 16) / scale)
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
	GetScale: (() -> number)?,
}

return function(
	window: GuiObject,
	title: string,
	viewport: ScreenGui,
	initial_size: Vector2,
	minimum_size: Vector2,
	options: Options?
)
	const function get_scale(): number
		const get_scale_fn = if options then options.GetScale else nil
		if get_scale_fn then
			const value = get_scale_fn()
			if type(value) == "number" and value > 0 then
				return value
			end
		end
		return 1
	end

	local expanded_size = clamp_size(viewport.AbsoluteSize, minimum_size, initial_size, get_scale())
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
	end)

	const function SetSize(width: number, height: number): Vector2
		const scale = get_scale()
		const size = Vector2.new(width / scale, height / scale)
		expanded_size = clamp_size(viewport.AbsoluteSize, minimum_size, size, scale)
		window.Size = window_size()

		-- stylua: ignore
		if on_size_changed then on_size_changed(expanded_size * scale) end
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
