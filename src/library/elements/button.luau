const Types = require("@s/types")
const Config = require("@s/core/config")

const Services = require("@s/services")
const TextService = Services.TextService
const TweenService = Services.TweenService

const CreateConfirm = require("@s/library/features/confirm")
const ShowIf = require("@s/library/show_if")
const Utils = require("@s/library/utils")
const AddCorner = Utils.AddCorner

const CLICK_EFFECT = "rbxassetid://266543268"
local button_instance: TextButton

return function(parent: Instance, title: string, id: string?, options: Types.ButtonOptions?)
	if not button_instance then
		const button = Instance.new("TextButton")
		button_instance = button

		button.AutoButtonColor = false
		button.BorderSizePixel = 0
		button.ClipsDescendants = true
		button.Font = Enum.Font.GothamBold
		button.TextColor3 = Color3.new(1, 1, 1)
		button.TextSize = 13
		button.Size = UDim2.fromOffset(91, 20)
		AddCorner(button, 4)
	end

	const instance = button_instance:Clone()
	Utils.BindMainColor(instance)
	instance.Text = title

	const confirm_msg = if options then options.Confirm else nil
	const confirm = if confirm_msg then CreateConfirm(title, confirm_msg) else nil

	const label_width = TextService:GetTextSize(title, 13, Enum.Font.GothamBold, Vector2.new(300, 0)).X + 20
	instance.Size = UDim2.fromOffset(label_width, 20)

	instance.Activated:Connect(function()
		const circle = Instance.new("ImageLabel")
		circle.BackgroundTransparency = 1
		circle.ImageTransparency = 0.5
		circle.Image = CLICK_EFFECT
		circle.Parent = instance

		const mouse = Services.UserInputService:GetMouseLocation()
		circle.Position = UDim2.fromOffset(mouse.X - circle.AbsolutePosition.X, mouse.Y - circle.AbsolutePosition.Y)

		const effect_size = instance.AbsoluteSize.X * 1.5
		const tween = TweenService:Create(circle, Utils.Tween16, {
			Size = UDim2.fromOffset(effect_size, effect_size),
			Position = UDim2.new(0.5, -effect_size / 2, 0.5, -effect_size / 2),
			ImageTransparency = 1,
		})

		-- stylua: ignore
		tween.Completed:Once(function() circle:Destroy() end)
		tween:Play()

		if id and (not confirm or confirm()) then
			Config.RunAction(id)
		end
	end)

	ShowIf.Bind(instance, options and options.ShowIf)
	instance.Parent = parent
	return instance
end
