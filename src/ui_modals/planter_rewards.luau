const Types = require("@s/types")
const Config = require("@s/core/config")
const Rewards = require("@s/features/planter_rewards")
const Store = require("@s/features/planter_rewards_store")
const Utils = require("@s/library/utils")
const CreateModal = require("@s/library/elements/modal")
const CreateDropdown = require("@s/library/elements/dropdown")

local current: Frame?

type Row = { Frame: Frame, Description: TextLabel, Search: string }

const function label(parent: Instance, text: string, position: UDim2, size: UDim2): TextLabel
	const item = Instance.new("TextLabel")
	item.BackgroundTransparency = 1
	item.Font = Enum.Font.GothamMedium
	item.TextColor3 = Color3.new(1, 1, 1)
	item.TextSize = 12
	item.TextWrapped = true
	item.TextXAlignment = Enum.TextXAlignment.Left
	item.TextYAlignment = Enum.TextYAlignment.Top
	item.Position = position
	item.Size = size
	item.Text = text
	item.Parent = parent
	return item
end

const function button(parent: Instance, text: string, x: number, action: () -> ()): TextButton
	const item = Instance.new("TextButton")
	item.BackgroundColor3 = Utils.ObjectColor
	item.BorderSizePixel = 0
	item.Font = Enum.Font.GothamBold
	item.TextColor3 = Color3.new(1, 1, 1)
	item.TextSize = 11
	item.Text = text
	item.Position = UDim2.new(1, x, 0, 5)
	item.Size = UDim2.fromOffset(50, 20)
	Utils.AddCorner(item, 4)
	item.Activated:Connect(function()
		action()
	end)
	item.Parent = parent
	return item
end

const function set_value(id: string, value: Types.ConfigValue, silent: boolean?)
	Config.Set(id, value, silent)
end

return function(library: Types.UI)
	if current then
		current:Destroy()
		current = nil
		return
	end
	const modal = CreateModal(library.Screen, library.Main, "Planter Rewards")
	current = modal.Instance
	const box = modal.Box
	const search = box.TextBox
	const rows: { [string]: Row } = {}
	local visible = true

	label(
		box,
		"Full harvests start timers. Mark collected to add an older harvest; Reset clears a timer. Cooldowns are estimates.",
		UDim2.new(),
		UDim2.new(1, -10, 0, 52)
	)
	const saved = Config.Values.planters_rewards_selected
	CreateDropdown(
		box,
		"Other rewards",
		"planters_rewards_selected",
		Rewards.Names,
		if type(saved) == "table" then saved else {},
		set_value,
		{
			Multiple = true,
			Full = true,
		}
	)

	const function refresh()
		const timers = Store.Timers()
		const now = Store.Now()
		const query = string.lower(search.Text)
		for _, entry in Rewards.List do
			const row = rows[entry.ID]
			if row then
				const amount = if entry.Amount then entry.Amount .. " · " else ""
				row.Description.Text = `{amount}{Rewards.Fields(entry)}\n{Rewards.Status(entry, timers[entry.ID], now)}`
				row.Frame.Visible = query == "" or string.find(row.Search, query, 1, true) ~= nil
			end
		end
	end

	for _, entry in Rewards.List do
		const frame = Instance.new("Frame")
		frame.BackgroundTransparency = 1
		frame.Size = UDim2.new(1, -10, 0, 56)
		frame.Parent = box
		const title = Rewards.DisplayName(entry.Planter) .. " — " .. entry.Name
		label(frame, title, UDim2.new(), UDim2.new(1, -115, 0, 18))
		const description = label(frame, "", UDim2.fromOffset(0, 18), UDim2.new(1, -115, 0, 36))
		rows[entry.ID] =
			{ Frame = frame, Description = description, Search = string.lower(title .. " " .. Rewards.Fields(entry)) }
		if entry.Cooldown > 0 then
			button(frame, "Mark", -110, function()
				Store.Mark(entry.ID)
				refresh()
			end)
			button(frame, "Reset", -55, function()
				Store.Reset(entry.ID)
				refresh()
			end)
		end
	end

	search:GetPropertyChangedSignal("Text"):Connect(refresh)
	modal.Instance.Destroying:Once(function()
		visible = false
		if current == modal.Instance then
			current = nil
		end
	end)

	const function tick()
		if visible and current == modal.Instance then
			refresh()
			task.delay(1, tick)
		end
	end
	refresh()
	task.delay(1, tick)
end
