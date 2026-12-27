const Types = require("@s/types")
const State = require("@s/state")
const Cache = require("@s/remotes").Cache
const TweenService = require("@s/services").TweenService

const Config = require("@s/core/config")
const StateConfig = Config.State

const CreateConfirm = require("@s/library/features/confirm")
const ShowIf = require("@s/library/show_if")
const Utils = require("@s/library/utils")
const AddCorner = Utils.AddCorner

const GROUP_ID = 3982592
local switch_instance: Frame?

const function clone_switch()
	if not switch_instance then
		const frame = Instance.new("Frame")
		switch_instance = frame

		frame.BackgroundTransparency = 1
		frame.Size = UDim2.new(1, -20, 0, 20)

		const switch = Instance.new("TextButton")
		switch.AutoButtonColor = false
		switch.BackgroundTransparency = 0.4
		switch.BorderSizePixel = 0
		switch.Font = Enum.Font.SourceSans
		switch.TextColor3 = Color3.new(1, 1, 1)
		switch.TextSize = 18
		switch.Size = UDim2.fromOffset(20, 20)
		AddCorner(switch, 4)
		switch.Parent = frame

		const label = Instance.new("TextLabel")
		label.BackgroundTransparency = 1
		label.Font = Enum.Font.GothamMedium
		label.TextColor3 = Color3.fromRGB(200, 200, 200)
		label.TextSize = 13
		label.TextXAlignment = Enum.TextXAlignment.Left
		label.Position = UDim2.fromOffset(25, 0)
		label.Size = UDim2.fromOffset(0, 20)
		label.Parent = switch
	end

	return (switch_instance :: Frame & {
		read TextButton: TextButton & {
			read UICorner: UICorner,
			read TextLabel: TextLabel,
		},
	}):Clone()
end

return function(
	parent: Instance,
	title: string,
	id: string,
	initial_value: boolean?,
	on_changed: ((string, boolean, boolean?) -> ())?,
	options: Types.SwitchOptions?
)
	const instance = clone_switch()
	local enabled = initial_value == true

	const confirm_msg = if options then options.Confirm else nil
	const confirm_on = if options then options.ConfirmOn else nil
	const confirm = if confirm_msg then CreateConfirm(title, confirm_msg, confirm_on) else nil

	const text_btn = instance.TextButton
	Utils.BindMainColor(text_btn)

	const text_label = text_btn.TextLabel
	text_label.Text = title

	const indent = if options then options.Indent else nil
	const tooltip = if options then options.Tooltip else nil
	const settings_action = if options then options.Settings else nil

	if indent then
		const icon = Instance.new("ImageLabel")
		icon.BackgroundTransparency = 1
		icon.Image = Utils.IndentIcon
		icon.Position = UDim2.fromOffset(5, 4)
		icon.Size = UDim2.fromOffset(12, 12)
		icon.Parent = instance
		text_btn.Position = UDim2.fromOffset(22, 0)
	end

	if tooltip then
		const indicator = Instance.new("ImageButton")
		indicator.AutoButtonColor = false
		indicator.BackgroundTransparency = 1
		indicator.Image = "rbxassetid://10723415903"
		indicator.ImageTransparency = 0.5
		indicator.Position = UDim2.new(1, if settings_action then -39 else -15, 0, 2.5)
		indicator.Size = UDim2.fromOffset(15, 15)
		indicator.Parent = instance

		indicator.Activated:Connect(function()
			const notify = assert(State.Notify)
			notify(title, tooltip)
		end)
	end

	if settings_action then
		const label_x = if indent then 47 else 25
		const right_inset = if tooltip then 43 else 24
		text_label.Position = UDim2.fromOffset(label_x, 0)
		text_label.Size = UDim2.new(1, -label_x - right_inset, 0, 20)
		text_label.Parent = instance

		const button = Instance.new("TextButton")
		button.AutoButtonColor = false
		button.BackgroundColor3 = Utils.ObjectColor
		button.BackgroundTransparency = 0.35
		button.BorderSizePixel = 0
		button.Text = ""
		button.Position = UDim2.new(1, -13, 0, 0)
		button.Size = UDim2.fromOffset(20, 20)
		AddCorner(button, 4)
		button.Parent = instance

		const image = Instance.new("ImageLabel")
		image.BackgroundTransparency = 1
		image.Image = Utils.SettingsIcon
		image.ImageColor3 = Color3.fromRGB(200, 200, 200)
		image.Position = UDim2.fromOffset(3, 3)
		image.Size = UDim2.fromOffset(14, 14)
		image.Parent = button

		button.Activated:Connect(function()
			Config.RunAction(settings_action)
		end)

		button.MouseEnter:Connect(function()
			TweenService:Create(button, Utils.Tween16, {
				BackgroundColor3 = Utils.ObjectLightColor,
				BackgroundTransparency = 0,
			}):Play()
		end)

		button.MouseLeave:Connect(function()
			TweenService:Create(button, Utils.Tween16, {
				BackgroundColor3 = Utils.ObjectColor,
				BackgroundTransparency = 0.35,
			}):Play()
		end)
	end

	-- stylua: ignore
	const function render() text_btn.Text = if enabled then utf8.char(10003) else "" end
	render()

	const function can_enable(): boolean
		if not options then
			return true
		end

		local message: string?

		if options.Cannon and not StateConfig.cannon and not (options.Glider and StateConfig.glider) then
			message = if options.Glider
				then "You must enable the red cannon or glider"
				else "You must enable the red cannon"
		elseif options.Bee then
			--todo hive features
			--[[ const bees = Config.State.hive_bee
			if type(bees) ~= "table" or not next(bees) then
				message = "No bee selected"
			end ]]
		elseif options.Group then
			local joined

			for _, group in Cache().Groups do
				if group == GROUP_ID then
					joined = true
					break
				end
			end

			if not joined then
				message = "You must join the bss group"
			end
		end

		if message then
			const notify = assert(State.Notify)
			notify(title, message, { Type = "warning" })
			return false
		end

		return true
	end

	const function set_value(value: boolean, notify: boolean?)
		if enabled == value or value and notify and not can_enable() then
			return
		end

		enabled = value
		render()

		if notify and on_changed then
			on_changed(id, enabled)
		end
	end

	text_btn.Activated:Connect(function()
		const value = not enabled
		if not confirm or confirm(value) then
			set_value(value, true)
		end
	end)

	Config.BindUpdate(instance, id, function(new_value)
		if type(new_value) == "boolean" then
			set_value(new_value)
		end
	end)

	ShowIf.Bind(instance, options and options.ShowIf)
	instance.Parent = parent
	return instance
end
