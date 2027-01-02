const Prefabs = require("@s/library/features/notification/prefabs")
const TweenService = require("@s/services").TweenService
const Utils = require("@s/library/utils")

const COLORS = {
	info = Utils.OriginalColor,
	success = Color3.fromRGB(94, 196, 139),
	warning = Color3.fromRGB(240, 177, 79),
	error = Color3.fromRGB(234, 107, 112),
}

export type NotificationOptions = {
	read Type: string?,
	read Duration: number?,
	read Persistent: boolean?,
	read Actions: {
		read [number]: {
			read Text: string,
			read Callback: () -> (),
		},
	}?,
}

-- stylua: ignore
export type Notify = (
	title: string,
	description: string,
	options: NotificationOptions?
) -> () -> ()

return function(parent: ScreenGui): Notify
	const container = Instance.new("Frame")
	container.AnchorPoint = Vector2.new(0, 1)
	container.BackgroundTransparency = 1
	container.Position = UDim2.new(0, 12, 1, -12)
	container.Size = UDim2.new(1, -24, 1, -24)
	container.Parent = parent

	const size_limit = Instance.new("UISizeConstraint")
	size_limit.MaxSize = Vector2.new(390, math.huge)
	size_limit.Parent = container

	const layout = Instance.new("UIListLayout")
	layout.VerticalAlignment = Enum.VerticalAlignment.Bottom
	layout.HorizontalAlignment = Enum.HorizontalAlignment.Left
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, 8)
	layout.Parent = container

	--- `options`: `Type` (`"info" | "success" | "warning" | "error"`), `Duration` (`number`), `Persistent` (`boolean`), `Actions` (`{ { Text: string, Callback: () -> () } }`)
	const function notify(title: string, description: string, options: NotificationOptions?): () -> ()
		const notification = Prefabs.CloneNotification()
		const progress = notification.Progress
		const fill = progress.Fill

		const type_name = (options and options.Type) or "info"
		fill.BackgroundColor3 = COLORS[type_name] or COLORS.info

		const actions = if options then options.Actions else nil
		const action_count = if actions then #actions else 0
		notification.Actions.Visible = action_count > 0

		const duration = (options and options.Duration) or 4
		const timed = not (options and options.Persistent) and duration > 0 and duration < math.huge
		progress.Visible = timed

		const message = notification.Message
		message.Description.Text = description
		message.Description.Visible = description ~= ""

		const header = message.Header
		header.Title.Text = title

		const right_inset = if timed
			then header.Countdown.Size.X.Offset - header.Countdown.Position.X.Offset + 8
			else 28

		header.Title.Size = UDim2.new(1, -header.Title.Position.X.Offset - right_inset, 0, 18)
		header.Status.BackgroundColor3 = fill.BackgroundColor3
		header.Countdown.Visible = timed

		const function dismiss()
			if notification.Parent then
				notification:Destroy()
			end
		end

		if actions then
			for i, action in actions do
				const button = Prefabs.CreateAction(action.Text, i, action_count)
				button.Parent = notification.Actions

				button.Activated:Once(function()
					dismiss()
					const ok, err = pcall(action.Callback)

					if not ok then
						notify("Action Failed", `Notification action failed: {err}`, { Type = "error" })
					end
				end)
			end
		end

		header.TextButton.Activated:Once(dismiss)
		notification.Parent = container

		if timed then
			const end_time = os.clock() + duration
			const tween = TweenService:Create(fill, TweenInfo.new(duration, Enum.EasingStyle.Linear), {
				Size = UDim2.fromScale(0, 1),
			})
			local timer: thread?
			local destroyed = false

			const function tick_countdown()
				timer = nil
				if destroyed then
					return
				end

				const remaining = end_time - os.clock()
				if remaining <= 0 then
					dismiss()
					return
				end

				const seconds = math.ceil(remaining)
				header.Countdown.Text = `{seconds}s`
				timer = task.delay(remaining - (seconds - 1), tick_countdown)
			end

			notification.Destroying:Once(function()
				destroyed = true
				tween:Destroy()
				if timer then
					task.cancel(timer)
					timer = nil
				end
			end)

			tween:Play()
			tick_countdown()
		end

		return dismiss
	end

	return notify
end
