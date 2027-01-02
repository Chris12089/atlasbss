const Types = require("@s/types")
const Config = require("@s/core/config")
const GetChoices = require("@s/library/dropdown_choices")

const function check_dropdown(item: Types.SchemaDropdown, value: unknown): Types.ConfigValue?
	const options = item.Options
	const choices = GetChoices(item.Values, options)

	if not (options and (options.Multiple or options.Blacklist)) then
		return if type(value) == "string" and table.find(choices, value) then value else nil
	end

	if type(value) ~= "table" then
		return nil
	end

	const selected: { [string]: boolean? } = {}
	for _, choice in choices do
		if (value :: any)[choice] == true then
			selected[choice] = true
		end
	end
	return selected
end

const function check_slider(item: Types.SchemaSlider, value: unknown): number?
	if type(value) ~= "number" or value ~= value then
		return nil
	end

	const step = if item.Options then item.Options.Step else nil
	return Config.GetSliderValue(value, item.Min, item.Max, step)
end

const function check_textbox(item: Types.SchemaTextBox, value: unknown): (string | number)?
	if item.Options and item.Options.Number then
		return if type(value) == "number" and math.abs(value) < math.huge then value else nil
	end

	return if type(value) == "string" then value else nil
end

return function(item: Types.SchemaItem, value: unknown): Types.ConfigValue?
	if item.Kind == "switch" then
		return if type(value) == "boolean" then value else nil
	elseif item.Kind == "colorpicker" then
		return if type(value) == "string" and pcall(Color3.fromHex, value) then value else nil
	elseif item.Kind == "slider" then
		return check_slider(item, value)
	elseif item.Kind == "textbox" then
		return check_textbox(item, value)
	elseif item.Kind == "dropdown" then
		return check_dropdown(item, value)
	end
	return nil
end
