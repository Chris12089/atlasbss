const Types = require("@s/types")
const Config = require("@s/core/config")

const GetChoices = require("@s/library/dropdown_choices")
const Credits = require("@s/utils/constants/credits")

const Schema = require("@s/ui_schema")
const Windows = require("@s/ui_modals").Schemas

const Items: { [string]: Types.SchemaItem? } = {}
const changed_ids: { [string]: boolean? } = {}

-- Last sent labels and dropdown choices
const last_sent: { [string]: string? } = {}

Config.OnAnyChange(function(id)
	if Items[id] then
		changed_ids[id] = true
	end
end)

const function replace_functions(source: { [string]: unknown }): { [string]: unknown }
	const result = {}
	for key, value in source do
		result[key] = if type(value) == "function" then true else value
	end
	return result
end

local serialize_nodes: (nodes: { any }) -> { Types.DashboardNode }

const function serialize_node(node: any): Types.DashboardNode?
	const id = node.ID
	const options = node.Options

	if options and options.Local then
		return nil
	end

	const serialized = replace_functions(node)
	if options then
		serialized.Options = replace_functions(options)
	end

	if node.Children then
		serialized.Children = serialize_nodes(node.Children)
	elseif node.Kind == "dropdown" then
		serialized.Values = GetChoices(node.Values, options)
	end

	if id and node.Kind ~= "tab" then
		Items[id] = node
	end

	return serialized
end

function serialize_nodes(nodes: { any }): { Types.DashboardNode }
	const serialized = {}

	for _, node in nodes do
		const serialized_node = serialize_node(node)
		if serialized_node then
			table.insert(serialized, serialized_node)
		end
	end

	return serialized
end

const function add_label(changes: Types.DashboardChanges, id: string)
	const get_text = Config.GetEvents(id).GetText
	const text = if get_text then get_text() else nil

	if text and text ~= last_sent[id] then
		changes.unsaved_values[id] = text
		last_sent[id] = text
	end
end

const function add_setting(changes: Types.DashboardChanges, id: string)
	const in_config = Config.Defaults[id] ~= nil and not Config.IsPrivate(id)
	const values = if in_config then changes.values else changes.unsaved_values
	values[id] = Config.Values[id]
end

const function add_choices(changes: Types.DashboardChanges, dropdown: Types.SchemaDropdown)
	const id = dropdown.ID
	const choices = GetChoices(dropdown.Values, dropdown.Options)
	const choices_text = table.concat(choices, "\n")

	if choices_text ~= last_sent[id] then
		changes.choices[id] = choices
		last_sent[id] = choices_text
	end
end

const function collect_changes(): Types.DashboardChanges
	const changes: Types.DashboardChanges = {
		type = "settings_changed",
		values = {},
		unsaved_values = {},
		choices = {},
	}

	for id, item in Items do
		if item.Kind == "label" then
			add_label(changes, id)
		elseif changed_ids[id] then
			add_setting(changes, id)
		end

		if item.Kind == "dropdown" and item.Options and item.Options.Values then
			add_choices(changes, item)
		end
	end

	table.clear(changed_ids)
	return changes
end

const function Describe(): Types.DashboardMenu
	table.clear(Items)
	table.clear(last_sent)

	const menu = serialize_nodes(Schema)
	const windows: { [string]: Types.DashboardNode? } = {}

	for _, tab in Windows do
		if tab.ID then
			windows[tab.ID] = serialize_node(tab)
		end
	end

	for id in Items do
		changed_ids[id] = true
	end

	const changes = collect_changes()

	return {
		menu = menu,
		windows = windows,
		credits = Credits,
		values = changes.values,
		unsaved_values = changes.unsaved_values,
	}
end

const function HasChanges(): boolean
	return next(changed_ids) ~= nil
end

const function TakeChanges(): Types.DashboardChanges?
	const changes = collect_changes()
	const has_changes = next(changes.values) or next(changes.unsaved_values) or next(changes.choices)
	return if has_changes then changes else nil
end

return {
	Items = Items,
	Describe = Describe,
	HasChanges = HasChanges,
	TakeChanges = TakeChanges,
}
