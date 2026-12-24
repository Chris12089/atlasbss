const TweenService = require("@s/services").TweenService
const Utils = require("@s/library/utils")

return function(target: GuiObject)
	const stroke = Instance.new("UIStroke")
	stroke.Name = "SearchHighlight"
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Color = Utils.MainColor()
	stroke.Thickness = 3
	stroke.Parent = target

	task.delay(0.9, function()
		if not stroke.Parent then
			return
		end

		const tween = TweenService:Create(stroke, Utils.Tween16, {
			Transparency = 1,
		})

		-- stylua: ignore
		tween.Completed:Once(function() stroke:Destroy() end)
		tween:Play()
	end)
end
