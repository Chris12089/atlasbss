const State = require("@s/state")
const StateConfig = require("@s/core/config").State

const RunService = require("@s/services").RunService
const Webhook = require("@s/integrations/webhook")

const Serializer = require("@s/utils/leopard-syn")
const Prefabs = require("@s/library/features/console/prefabs")

const MAX_LOG_ROWS = 30
const INFO_COLOR = Color3.new(1, 1, 1)
const WARN_COLOR = Color3.fromRGB(255, 230, 30)
const ERROR_COLOR = Color3.fromRGB(255, 0, 0)
const TABLE_COLOR = Color3.fromRGB(200, 200, 255)

const function clean_text(text: string): string
	local stripped = string.gsub(text, '<font color="#00ff00">', "")
	stripped = string.gsub(stripped, '<font color="#ffff00">', "")
	stripped = string.gsub(stripped, "</font>", "")
	return stripped
end

const WEBHOOK_ROWS = 20
const MAX_WEBHOOK_TEXT = 4000
const webhook_queue: { string } = {}

const function queue_webhook(line: string)
	if not StateConfig.webhook_console or not Webhook.CanSend() then
		return
	end

	table.insert(webhook_queue, clean_text(line))

	if #webhook_queue >= WEBHOOK_ROWS then
		const text = string.sub(table.concat(webhook_queue, "\n"), 1, MAX_WEBHOOK_TEXT)
		table.clear(webhook_queue)
		task.spawn(Webhook.SendEmbed, `Atlas Console - {identifyexecutor()}`, `\`\`\`{text}\`\`\``)
	end
end

const function format_values(...: unknown): string
	-- stylua: ignore start
	const count = select("#", ...)
	if count == 1 then return tostring((...)) end
	-- stylua: ignore end

	const values = table.create(count)

	for index = 1, count do
		values[index] = tostring(select(index, ...))
	end

	return table.concat(values, " ")
end

return function(box: ScrollingFrame, layout: UIListLayout)
	const label_pool: { TextLabel } = {}
	const log_queue: { TextLabel } = {}

	local status_label: TextLabel?
	local status_text: string?
	local status_print = false

	const function create_label(): TextLabel
		return table.remove(label_pool) or Prefabs.CloneLogLabel()
	end

	local pinned = true
	local scroll_pending = false

	const function is_scrolled_to_bottom(): boolean
		return box.CanvasPosition.Y >= box.AbsoluteCanvasSize.Y - box.AbsoluteWindowSize.Y - 1
	end

	box:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
		pinned = is_scrolled_to_bottom()
	end)

	const function scroll_to_bottom()
		if scroll_pending then
			return
		end

		scroll_pending = true
		const identity = getthreadidentity()

		RunService.Heartbeat:Once(function()
			setthreadidentity(identity)
			scroll_pending = false
			const bottom = math.max(0, layout.AbsoluteContentSize.Y - box.AbsoluteWindowSize.Y)
			box.CanvasPosition = Vector2.new(box.CanvasPosition.X, bottom)
			pinned = true
		end)
	end

	const function should_follow(): boolean
		return pinned or is_scrolled_to_bottom()
	end

	const function clear()
		for _, label in log_queue do
			label.Parent = nil
			table.insert(label_pool, label)
		end
		table.clear(log_queue)

		if status_label then
			status_label.Parent = nil
			table.insert(label_pool, status_label)
			status_label = nil

			status_text = nil
			status_print = false
		end
	end

	const function copy()
		const notify = assert(State.Notify)
		const lines = table.create(#log_queue)

		for i, label in log_queue do
			lines[i] = clean_text(label.Text)
		end

		if #lines == 0 then
			notify("Console", "There is nothing to copy", { Type = "warning" })
			return
		end

		const ok, err = pcall(setclipboard, table.concat(lines, "\n"))
		if ok then
			notify("Console", "Console output copied", { Type = "success" })
		else
			notify("Console", `Copy failed: {err}`, { Type = "error" })
		end
	end

	const function append_lines(lines: { string }, color: Color3)
		const should_scroll = should_follow()
		local next_order = if #log_queue == 0 then 1 else log_queue[#log_queue].LayoutOrder + 1

		for _, line in lines do
			const old = if #log_queue == MAX_LOG_ROWS then table.remove(log_queue, 1) else nil
			const label = old or create_label()

			if old then
				queue_webhook(old.Text)
			end

			label.LayoutOrder = next_order
			next_order += 1

			label.TextColor3 = color
			label.Text = line

			-- stylua: ignore
			if not old then label.Parent = box end
			table.insert(log_queue, label)
		end

		if status_label then
			status_label.LayoutOrder = next_order
		end

		if should_scroll then
			scroll_to_bottom()
		end
	end

	const function print(message_type: string, color: Color3, ...: unknown)
		const timestamp = `[{os.date("%X")}] [{message_type}] `
		const lines = format_values(...):split("\n")
		lines[1] = timestamp .. lines[1]
		append_lines(lines, color)
	end

	const function table_print(...: unknown)
		-- stylua: ignore start
		const count = select("#", ...)
		if count == 0 then return end
		-- stylua: ignore end

		const timestamp = `[{os.date("%X")}] [Table] `
		const lines: { string } = {}

		for index = 1, count do
			const value = select(index, ...)
			const serialized = tostring(if type(value) == "table" then Serializer.Serialize(value) else value)
			const chunk = serialized:split("\n")
			chunk[1] = timestamp .. chunk[1]

			if #chunk >= MAX_LOG_ROWS then
				-- Keep only the last MAX_LOG_ROWS lines
				table.move(chunk, #chunk - MAX_LOG_ROWS + 1, #chunk, 1, lines)
			else
				const drop = math.max(0, #lines + #chunk - MAX_LOG_ROWS)
				const keep = #lines - drop

				if drop > 0 then
					-- Shift the old lines to keep to the front
					table.move(lines, drop + 1, #lines, 1)
				end

				-- Add the new chunk to the end
				table.move(chunk, 1, #chunk, keep + 1, lines)
			end
		end

		append_lines(lines, TABLE_COLOR)
	end

	--- `ignore = true` means the label will be replaced and will not be in history.
	const function status(ignore: boolean?, ...: unknown)
		const output = format_values(...)
		if status_label and status_text == output then
			status_print = not ignore
			return
		end

		if status_print and status_text then
			print("Info", INFO_COLOR, status_text)
		end

		const label = status_label or create_label()
		if not status_label then
			label.LayoutOrder = if #log_queue == 0 then 1 else log_queue[#log_queue].LayoutOrder + 1
			label.TextColor3 = INFO_COLOR
			status_label = label
		end

		label.Text = output
		status_print = not ignore
		status_text = output

		if not label.Parent then
			const should_scroll = should_follow()
			label.Parent = box

			if should_scroll then
				scroll_to_bottom()
			end
		end
	end

	-- stylua: ignore
	return {
		Clear = clear,
		Copy = copy,
		Log = function(...) print("Info", INFO_COLOR, ...) end,
		Warn = function(...) print("Warn", WARN_COLOR, ...) end,
		Error = function(...) print("Error", ERROR_COLOR, ...) end,
		Table = table_print,
		Status = status,
	}
end
