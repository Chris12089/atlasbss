const Config = require("@s/core/config")
const Tasks = require("@s/core/tasks")
const Session = require("@s/features/session").State
const Honey = require("@s/services").LocalPlayer.CoreStats.Honey
const FormatNum = require("@s/utils/format").FormatNum
const Utils = require("@s/library/utils")

return function(screen: ScreenGui)
	const panel = Instance.new("TextButton")
	panel.Name = "MiniStats"
	panel:SetAttribute("KeepVisible", true)
	panel.BackgroundColor3 = Utils.BackgroundColor
	panel.AutoButtonColor = false
	panel.BorderSizePixel = 0
	panel.Position = UDim2.new(1, -205, 0, 68)
	panel.Size = UDim2.fromOffset(190, 76)
	panel.Text = ""
	panel.Visible = false
	Utils.AddCorner(panel, 6)

	const function row(y: number)
		const label = Instance.new("TextLabel")
		label.BackgroundTransparency = 1
		label.Font = Enum.Font.GothamMedium
		label.TextColor3 = Color3.new(1, 1, 1)
		label.TextSize = 13
		label.TextXAlignment = Enum.TextXAlignment.Left
		label.Position = UDim2.fromOffset(10, y)
		label.Size = UDim2.new(1, -20, 0, 20)
		label.Parent = panel
		return label
	end

	const rate = row(6)
	rate.TextColor3 = Color3.fromRGB(255, 213, 106)
	const earned = row(28)
	const balance = row(50)
	const drag = Instance.new("UIDragDetector")
	drag.Parent = panel
	panel.Parent = screen

	const function refresh()
		const elapsed = math.max(1, os.clock() - Session.Start)
		const sign = if earned.Visible then "−" else "+"
		rate.Text = `{sign}   {FormatNum(Session.Honey * 3600 / elapsed)} honey/h`
		earned.Text = `Session: {FormatNum(Session.Honey)}`
		balance.Text = `Total: {FormatNum(Honey.Value)}`
	end

	local start: Vector2?
	drag.DragStart:Connect(function(position: Vector2)
		start = position
	end)
	drag.DragEnd:Connect(function(position: Vector2)
		if start and (position - start).Magnitude < 4 then
			earned.Visible = not earned.Visible
			balance.Visible = earned.Visible
			panel.Size = UDim2.fromOffset(190, if earned.Visible then 76 else 32)
			refresh()
		end
		start = nil
	end)

	const function toggle(value: Config.ConfigValue?)
		panel.Visible = value == true
		Tasks.Cancel("mini_stats")
		if panel.Visible then
			Tasks.Add("mini_stats", function()
				while panel.Visible do
					refresh()
					task.wait(1)
				end
			end)
		end
	end

	Config.OnChange("mini_stats", toggle)
	toggle(Config.Values.mini_stats)
end
