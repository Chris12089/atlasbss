const Config = require("@s/core/config")
const Listeners = require("@s/core/listeners")
const Session = require("@s/features/session").State
const Services = require("@s/services")
const Honey = Services.LocalPlayer.CoreStats.Honey
const FormatNum = require("@s/utils/format").FormatNum
const Utils = require("@s/library/utils")
const AddCorner = Utils.AddCorner

const WIDTH = 224
const WHITE = Color3.new(1, 1, 1)
const MUTED = Color3.fromRGB(200, 200, 200)

const function label(parent: GuiObject, x: number, y: number, width: number, size: number, color: Color3)
	const text = Instance.new("TextLabel")
	text.BackgroundTransparency = 1
	text.Font = Enum.Font.GothamMedium
	text.TextColor3 = color
	text.TextSize = size
	text.TextXAlignment = Enum.TextXAlignment.Left
	text.TextTruncate = Enum.TextTruncate.AtEnd
	text.Position = UDim2.fromOffset(x, y)
	text.Size = UDim2.fromOffset(width, 20)
	text.Text = ""
	text.Parent = parent
	return text
end

return function(screen: ScreenGui)
	const panel = Instance.new("Frame")
	panel.Name = "MiniStats"
	panel:SetAttribute("KeepVisible", true)
	panel.BackgroundTransparency = 1
	panel.Size = UDim2.fromScale(1, 1)
	panel.Visible = false

	const card = Instance.new("Frame")
	card.BackgroundColor3 = Utils.BackgroundColor
	card.BorderSizePixel = 0
	card.Parent = panel
	AddCorner(card, 10)

	const rate = label(card, 12, 9, 126, 14, WHITE)
	rate.Font = Enum.Font.GothamBold
	const fps = label(card, 140, 9, 52, 11, WHITE)
	Utils.BindMainColor(fps)
	fps.BackgroundTransparency = 0
	fps.TextXAlignment = Enum.TextXAlignment.Center
	AddCorner(fps, 6)
	const icon = label(card, 196, 9, 22, 17, MUTED)
	icon.TextXAlignment = Enum.TextXAlignment.Center

	const details = Instance.new("Frame")
	details.Position = UDim2.fromOffset(8, 38)
	details.Size = UDim2.fromOffset(WIDTH - 16, 48)
	details.BackgroundColor3 = Utils.FolderColor
	details.BorderSizePixel = 0
	details.Parent = card
	AddCorner(details, 6)
	label(details, 10, 3, 90, 11, MUTED).Text = "Session"
	label(details, 114, 3, 90, 11, MUTED).Text = "Total honey"
	const earned = label(details, 10, 21, 94, 14, WHITE)
	const balance = label(details, 114, 21, 90, 14, WHITE)

	const button = Instance.new("TextButton")
	button.Name = "Autofarm"
	button.BackgroundTransparency = 1
	button.Size = UDim2.fromOffset(WIDTH, 38)
	button.Text = ""
	button.Parent = card
	label(button, 12, 9, 100, 13, WHITE).Text = "Autofarm"
	const status = label(button, 126, 9, 36, 11, MUTED)
	status.TextXAlignment = Enum.TextXAlignment.Right

	const track = Instance.new("Frame")
	track.Position = UDim2.fromOffset(172, 9)
	track.Size = UDim2.fromOffset(40, 20)
	track.BackgroundColor3 = Utils.ObjectLightColor
	track.BorderSizePixel = 0
	track.Parent = button
	AddCorner(track, 10)
	const active = Instance.new("Frame")
	active.Size = UDim2.fromScale(1, 1)
	active.BorderSizePixel = 0
	Utils.BindMainColor(active)
	active.Parent = track
	AddCorner(active, 10)

	const knob = Instance.new("Frame")
	knob.Size = UDim2.fromOffset(14, 14)
	knob.BackgroundColor3 = WHITE
	knob.BorderSizePixel = 0
	knob.Parent = track
	AddCorner(knob, 7)

	const function sync(value: Config.ConfigValue?)
		const on = value == true
		status.Text = if on then "ON" else "OFF"
		status.TextColor3 = if on then WHITE else MUTED
		active.Visible = on
		knob.Position = UDim2.fromOffset(if on then 23 else 3, 3)
	end

	button.Activated:Connect(function()
		Config.Set("autofarm", not Config.State.autofarm)
	end)
	const unsubscribe = Config.Subscribe("autofarm", sync)
	sync(Config.State.autofarm)

	const function layout(expanded: boolean)
		details.Visible = expanded
		icon.Text = if expanded then "−" else "+"
		const y = if expanded then 86 else 38
		button.Position = UDim2.fromOffset(0, y)
		card.Size = UDim2.fromOffset(WIDTH, y + 38)
	end

	layout(true)

	-- Keep the drag detector separate from the autofarm button.
	const header = Instance.new("TextButton")
	header.BackgroundTransparency = 1
	header.Position = UDim2.new(1, -WIDTH - 15, 0, 68)
	header.Size = UDim2.fromOffset(WIDTH, 38)
	header.Text = ""
	header.Parent = panel
	card.Position = header.Position
	header:GetPropertyChangedSignal("Position"):Connect(function()
		card.Position = header.Position
	end)

	const drag = Instance.new("UIDragDetector")
	drag.Parent = header
	local start: Vector2?
	drag.DragStart:Connect(function(position: Vector2)
		start = position
	end)
	drag.DragEnd:Connect(function(position: Vector2)
		if start and (position - start).Magnitude < 4 then
			layout(not details.Visible)
		end
		start = nil
	end)

	const function refresh()
		const elapsed = math.max(1, os.clock() - Session.Start)
		rate.Text = `{FormatNum(Session.Honey * 3600 / elapsed)} honey/h`
		earned.Text = FormatNum(Session.Honey)
		balance.Text = FormatNum(Honey.Value)
	end

	local frames, seconds = 0, 0
	const function sample(dt: number)
		frames += 1
		seconds += dt
		if seconds >= 1 then
			fps.Text = `{math.round(frames / seconds)} FPS`
			frames, seconds = 0, 0
			refresh()
		end
	end

	const function toggle(value: Config.ConfigValue?)
		Listeners.Disconnect("mini_stats_fps")
		panel.Visible = value == true
		if panel.Visible then
			frames, seconds = 0, 0
			fps.Text = "– FPS"
			refresh()
			Listeners.Add("mini_stats_fps", Services.RunService.PreRender:Connect(sample))
		end
	end

	panel.Destroying:Once(function()
		unsubscribe()
		Listeners.Disconnect("mini_stats_fps")
	end)
	panel.Parent = screen
	Config.OnChange("mini_stats", toggle)
	toggle(Config.Values.mini_stats)
end
