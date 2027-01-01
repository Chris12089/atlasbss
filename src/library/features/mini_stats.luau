const Config = require("@s/core/config")
const Listeners = require("@s/core/listeners")
const Session = require("@s/features/session").State
const Services = require("@s/services")
const CoreStats = Services.LocalPlayer.CoreStats
const State = require("@s/state")
const IsPlayerFrozen = require("@s/remotes").IsPlayerFrozen
const FormatNum = require("@s/utils/format").FormatNum
const Utils = require("@s/library/utils")
const AddCorner = Utils.AddCorner

const WIDTH = 224
const WHITE = Color3.new(1, 1, 1)
const MUTED = Color3.fromRGB(200, 200, 200)

const descriptions: { [string]: string? } = {
	claim_quests = "Claiming quests",
	quests_priority = "Priority quests",
	quests = "Completing quests",
	planters = "Tending planters",
	puffshrooms = "Hunting puffshrooms",
	sprouts = "Farming sprouts",
	toys = "Using toys",
	sprinklers = "Placing sprinklers",
	duped_bear = "Bear tokens",
	duped_smiley = "Smiley tokens",
	duped_tokens = "Duped tokens",
	token = "Collecting tokens",
	leaves = "Collecting leaves",
	overlap = "Overlapping zones",
	clouds = "Cloud boost",
}

const function describe(id: string): string
	const known = descriptions[id]
	if known then
		return known
	end
	const text = string.gsub(id, "_", " ")
	if #text > 21 then
		return string.sub(text, 1, 20) .. "…"
	end
	return string.upper(string.sub(text, 1, 1)) .. string.sub(text, 2)
end

const function activity(): (string, string)
	if not Config.State.autofarm then
		return "Off", "Autofarm is disabled"
	end
	if not State.Active then
		return "Paused", "Atlas is inactive"
	end
	if not State.Humanoid or State.Humanoid.Health <= 0 then
		return "Respawning", "Waiting for character"
	end

	const main, farm = State.Task1, State.Task2
	if main and main.Name == "menus" then
		return "In menu", "Handling menus"
	end
	if IsPlayerFrozen() then
		return "Waiting", "Player movement is frozen"
	end
	if (main and State.Context.Cancelled) or (farm and State.Context.Cancelled2) then
		return "Waiting", "Switching tasks"
	end
	if farm and farm.Name == "convert" then
		return "Converting", "Hive conversion task"
	end
	if (main or farm) and State.Context.LootOnly then
		return "Collecting loot", "Loot-only mode"
	end
	if farm and farm.Name == "move_to_field" then
		return "Traveling", "Moving to field"
	end
	if farm then
		if farm.Name == "flower" then
			return "Farming", "Collecting pollen"
		end
		return "Farming", describe(farm.Name)
	end
	if main then
		if main.Name == "set_field" then
			return "Farming", "Selecting field"
		end
		return "Running task", describe(main.Name)
	end
	return "Idle", "Waiting for an eligible task"
end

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

	const info = Instance.new("Frame")
	info.BackgroundTransparency = 1
	info.Position = UDim2.fromOffset(0, 86)
	info.Size = UDim2.fromOffset(WIDTH, 86)
	info.Parent = card
	const current = label(info, 12, 5, 200, 12, WHITE)
	const reason = label(info, 12, 23, 200, 11, MUTED)
	label(info, 12, 46, 65, 12, WHITE).Text = "Backpack"
	const amount = label(info, 78, 46, 134, 11, WHITE)
	amount.TextXAlignment = Enum.TextXAlignment.Right

	const bar = Instance.new("Frame")
	bar.Position = UDim2.fromOffset(12, 68)
	bar.Size = UDim2.fromOffset(WIDTH - 24, 7)
	bar.BorderSizePixel = 0
	bar.BackgroundColor3 = Utils.ObjectColor
	bar.Parent = info
	AddCorner(bar, 4)
	const fill = Instance.new("Frame")
	fill.BorderSizePixel = 0
	Utils.BindMainColor(fill)
	fill.Parent = bar
	AddCorner(fill, 4)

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

	const function duration(seconds: number): string
		if seconds < 60 then
			return `{seconds}s`
		end
		const minutes = math.floor(seconds / 60)
		if minutes < 60 then
			return string.format("%dm %02ds", minutes, seconds % 60)
		end
		return string.format("%dh %02dm", math.floor(minutes / 60), minutes % 60)
	end

	local last_activity, last_reason = "", ""
	local since = os.clock()
	const function show_activity()
		const name, detail = activity()
		const now = os.clock()
		if name ~= last_activity or detail ~= last_reason then
			last_activity, last_reason = name, detail
			since = now
		end
		if not info.Visible then
			return
		end
		if current.Text ~= name then
			current.Text = name
		end
		const seconds = math.floor(now - since)
		if seconds >= 30 and name ~= "Off" then
			reason.Text = `{duration(seconds)} · {detail}`
		elseif reason.Text ~= detail then
			reason.Text = detail
		end
	end

	const function sync(value: Config.ConfigValue?)
		const on = value == true
		status.Text = if on then "ON" else "OFF"
		status.TextColor3 = if on then WHITE else MUTED
		active.Visible = on
		if panel.Visible then
			show_activity()
		end
		knob.Position = UDim2.fromOffset(if on then 23 else 3, 3)
	end

	button.Activated:Connect(function()
		Config.Set("autofarm", not Config.State.autofarm)
	end)
	const unsubscribe = Config.Subscribe("autofarm", sync)
	sync(Config.State.autofarm)

	const header = Instance.new("TextButton")
	header.BackgroundTransparency = 1
	header.Size = UDim2.fromOffset(WIDTH, 38)
	header.Text = ""
	header.Parent = panel
	const drag = Instance.new("UIDragDetector")
	drag.Parent = header

	const path = `atlas/mini_stats_{Services.LocalPlayer.UserId}.txt`
	local expanded = true
	local x, y = -1, 68
	local loaded = false

	const function restore()
		if loaded then
			return
		end
		loaded = true
		pcall(function()
			const data = Services.HttpService:JSONDecode(readfile(path))
			if type(data) ~= "table" then
				return
			end
			if type(data.x) == "number" and type(data.y) == "number" then
				x, y = data.x, data.y
			end
			expanded = data.expanded ~= false
		end)
	end

	const function save()
		pcall(function()
			if not isfolder("atlas") then
				makefolder("atlas")
			end
			const data = { x = x, y = y, expanded = expanded }
			writefile(path, Services.HttpService:JSONEncode(data))
		end)
	end

	const function position()
		const size = panel.AbsoluteSize
		const right = math.max(0, size.X - WIDTH)
		const bottom = math.max(0, size.Y - card.Size.Y.Offset)
		const left = if x < 0 then right - 15 else x
		header.Position = UDim2.fromOffset(math.clamp(left, 0, right), math.clamp(y, 0, bottom))
		card.Position = header.Position
	end

	const function layout()
		details.Visible = expanded
		info.Visible = expanded
		icon.Text = if expanded then "−" else "+"
		const offset = if expanded then 172 else 38
		button.Position = UDim2.fromOffset(0, offset)
		card.Size = UDim2.fromOffset(WIDTH, offset + 38)
		position()
	end

	panel:GetPropertyChangedSignal("AbsoluteSize"):Connect(position)
	header:GetPropertyChangedSignal("Position"):Connect(function()
		card.Position = header.Position
	end)

	local last_earned, last_balance = -1, -1
	local last_pollen, last_capacity = -1, -1
	const function refresh()
		const elapsed = math.max(1, os.clock() - Session.Start)
		const honey = Session.Honey
		const text = `{FormatNum(honey * 3600 / elapsed)} honey/h`
		if rate.Text ~= text then
			rate.Text = text
		end
		show_activity()
		if expanded then
			if honey ~= last_earned then
				earned.Text = FormatNum(honey)
				last_earned = honey
			end
			const total = CoreStats.Honey.Value
			if total ~= last_balance then
				balance.Text = FormatNum(total)
				last_balance = total
			end
			const pollen, capacity = CoreStats.Pollen.Value, CoreStats.Capacity.Value
			if pollen == last_pollen and capacity == last_capacity then
				return
			end
			last_pollen, last_capacity = pollen, capacity
			const fraction = if capacity > 0 then math.clamp(pollen / capacity, 0, 1) else 0
			fill.Size = UDim2.fromScale(fraction, 1)
			if capacity > 0 then
				const percent = math.clamp(math.floor(pollen * 100 / capacity), 0, 100)
				amount.Text = `{FormatNum(pollen)} / {FormatNum(capacity)} ({percent}%)`
			else
				amount.Text = "N/A"
			end
		end
	end

	const function collapse()
		expanded = not expanded
		layout()
		refresh()
		save()
	end

	local moved = false
	local start: Vector2?
	drag.DragStart:Connect(function(point: Vector2)
		start = point
		moved = false
	end)
	drag.DragContinue:Connect(function(point: Vector2)
		const origin = start
		if origin and not moved and (point - origin).Magnitude >= 4 then
			moved = true
		end
	end)
	drag.DragEnd:Connect(function(point: Vector2)
		const origin = start
		start = nil
		if not origin then
			return
		end
		if not moved and (point - origin).Magnitude < 4 then
			collapse()
		else
			const pos = header.AbsolutePosition - panel.AbsolutePosition
			x, y = math.max(0, pos.X), math.max(0, pos.Y)
			position()
			save()
		end
	end)

	local frames, seconds = 0, 0
	const function sample(dt: number)
		frames += 1
		seconds += dt
		if seconds >= 1 then
			const text = `{math.round(frames / seconds)} FPS`
			if fps.Text ~= text then
				fps.Text = text
			end
			frames, seconds = 0, 0
			refresh()
		end
	end

	const function toggle(value: Config.ConfigValue?)
		Listeners.Disconnect("mini_stats_fps")
		panel.Visible = value == true
		if panel.Visible then
			restore()
			since = os.clock()
			layout()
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
