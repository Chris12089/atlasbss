--- Describes the menu to the dashboard, and applies the changes that are made there.
--- The dashboard draws whatever it gets, so it needs no update when the schema changes.

const Types = require("@s/types")
const State = require("@s/state")

const Config = require("@s/core/config")
const StateConfig = Config.State

const CanEnable = require("@s/library/can_enable")
const GetChoices = require("@s/library/choices")
const Credits = require("@s/utils/constants/credits")

type Result = {
	Status: "success" | "warning" | "error",
	Message: string,
}

local schema: Types.Schema = {}
local window_schemas: Types.Schema = {}
const window_ids: { [string]: boolean? } = {}

-- Everything the dashboard knows about, which is all it can change
const items: { [string]: Types.SchemaItem? } = {}

const changed: { [string]: boolean? } = {}
const sent_labels: { [string]: string } = {}
const sent_choices: { [string]: string } = {}

const function copy(source: { [string]: unknown }): { [string]: unknown }
	const result = {}
	for key, value in source do
		-- A function can't be sent, only that there is one
		result[key] = if type(value) == "function" then true else value
	end
	return result
end

const function describe(node: any): { [string]: unknown }?
	const kind = node.Kind
	const id = node.ID
	const options = node.Options

	if options and options.Local then
		return nil
	end

	-- Some buttons are in the menu before they do anything
	if kind == "button" and not (id and (window_ids[id] or Config.HasAction(id))) then
		return nil
	end

	const result = copy(node)
	if options then
		result.Options = copy(options)
	end

	if node.Children then
		const children = {}
		for _, child in node.Children do
			const described = describe(child)
			if described then
				table.insert(children, described)
			end
		end
		result.Children = children
	elseif kind == "dropdown" then
		const choices = GetChoices(node.Values, options, true)
		result.Values = choices

		if options and options.Values then
			sent_choices[id] = table.concat(choices, "\n")
		end
	end

	if id and kind ~= "tab" then
		items[id] = node
	end

	return result
end

const function get_label(id: string): string?
	const get_text = Config.GetEvents(id).GetText
	return if get_text then get_text() else nil
end

--- The whole menu, with the value of every setting in it.
const function Describe(): { [string]: unknown }
	table.clear(items)
	table.clear(changed)
	table.clear(sent_labels)
	table.clear(sent_choices)

	const menu = {}
	for _, tab in schema do
		const described = describe(tab)
		if described then
			table.insert(menu, described)
		end
	end

	const windows = {}
	for _, tab in window_schemas do
		if tab.ID then
			windows[tab.ID] = describe(tab)
		end
	end

	const values: { [string]: unknown } = {}
	for id, item in items do
		if item.Kind == "label" then
			const text = get_label(id)
			values[id] = text
			sent_labels[id] = text or ""
		else
			values[id] = Config.Values[id]
		end
	end

	return { menu = menu, windows = windows, values = values, credits = Credits }
end

--- Whether a dropdown got other choices since the menu was described, like a new config.
const function HasNewChoices(): boolean
	for id, sent in sent_choices do
		const item = items[id]
		if item and item.Kind == "dropdown" then
			const choices = GetChoices(item.Values, item.Options, true)
			if table.concat(choices, "\n") ~= sent then
				return true
			end
		end
	end
	return false
end

const function HasChanges(): boolean
	return next(changed) ~= nil
end

--- Everything that changed since the last time, including the text of labels.
const function TakeChanges(): { [string]: unknown }
	const values: { [string]: unknown } = {}

	for id in changed do
		values[id] = Config.Values[id]
	end
	table.clear(changed)

	for id, sent in sent_labels do
		const text = get_label(id)
		if text and text ~= sent then
			values[id] = text
			sent_labels[id] = text
		end
	end

	return values
end

--- The value as it should be saved, or nil if the setting can't have it.
const function check_value(item: Types.SchemaItem, value: unknown): Types.ConfigValue?
	if item.Kind == "switch" then
		return if type(value) == "boolean" then value else nil
	elseif item.Kind == "slider" then
		-- nan is the only number that is not equal to itself
		if type(value) == "number" and value == value then
			const step = if item.Options then item.Options.Step else nil
			return Config.GetSliderValue(value, item.Min, item.Max, step)
		end
	elseif item.Kind == "textbox" then
		if not (item.Options and item.Options.Number) then
			return if type(value) == "string" then value else nil
		elseif type(value) == "number" and math.abs(value) < math.huge then
			return value
		end
	elseif item.Kind == "colorpicker" then
		return if type(value) == "string" and pcall(Color3.fromHex, value) then value else nil
	elseif item.Kind == "dropdown" then
		const options = item.Options
		const choices = GetChoices(item.Values, options, true)

		if options and (options.Multiple or options.Blacklist) then
			if type(value) == "table" then
				const selected: { [string]: boolean? } = {}
				for choice, on in value do
					if on == true and type(choice) == "string" and table.find(choices, choice) then
						selected[choice] = true
					end
				end
				return selected
			end
		elseif type(value) == "string" and table.find(choices, value) then
			return value
		end
	end

	return nil
end

const results: { [thread]: Result? } = setmetatable({}, { __mode = "k" })

--- The player is told how an action went with a notification, so that is the result for the dashboard too.
const function run(action: () -> ()): (string, string)
	const thread = coroutine.running()
	const result: Result = { Status = "success", Message = "" }
	const enabled, key = StateConfig.dashboard, StateConfig.dashboard_key

	results[thread] = result
	const ok, err = pcall(action)
	results[thread] = nil

	-- Another config can have the dashboard turned off, which would lock out whoever loaded it from there
	Config.Set("dashboard", enabled)
	Config.Set("dashboard_key", key)

	if not ok then
		return "error", tostring(err)
	end
	return result.Status, result.Message
end

const function Set(id: string, value: unknown): (string, string)
	const item = items[id]
	if not item or item.Kind == "button" or item.Kind == "label" or item.Kind == "space" then
		return "error", "This setting is not in the menu anymore"
	end

	const new = check_value(item, value)
	if new == nil then
		return "error", `This value does not work for {item.Title}`
	end

	return run(function()
		if item.Kind == "switch" and new and not Config.Values[id] and not CanEnable(item.Title, item.Options) then
			return
		end

		if (item.Kind == "dropdown" or item.Kind == "textbox") and item.Options and item.Options.Clear then
			Config.RunAction(id, new)
		else
			Config.Set(id, new)
		end
	end)
end

const function Press(id: string): (string, string)
	const item = items[id]
	if not item or item.Kind ~= "button" then
		return "error", "This button is not in the menu anymore"
	end

	return run(function()
		Config.RunAction(id)
	end)
end

--- `windows`: The tabs that open in a window of their own, by an action with the ID of the tab.
const function Load(tabs: Types.Schema, windows: Types.Schema)
	schema = tabs
	window_schemas = windows

	for _, tab in windows do
		if tab.ID then
			window_ids[tab.ID] = true
		end
	end

	Config.OnAnyChange(function(id)
		if items[id] then
			changed[id] = true
		end
	end)

	const notify = assert(State.Notify)
	State.Notify = function(title: string, description: string, options: Types.NotificationOptions?)
		const result = results[coroutine.running()]
		if result then
			const kind = if options then options.Type else nil
			result.Status = if kind == "warning" or kind == "error" then kind else "success"
			result.Message = description
		end
		return notify(title, description, options)
	end
end

return {
	Load = Load,
	Describe = Describe,

	HasNewChoices = HasNewChoices,
	HasChanges = HasChanges,
	TakeChanges = TakeChanges,

	Set = Set,
	Press = Press,
}
