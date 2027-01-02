const Types = require("@s/types")
const Config = require("@s/core/config")
const CreateSlider = require("@s/library/elements/slider")
const CreateSwitch = require("@s/library/elements/switch")

const function set_value(id: string, value: Types.ConfigValue)
	Config.Set(id, value)
end

--- Creates a switch or slider of a schema with its saved value.
return function(parent: Instance, item: Types.SchemaItem): GuiObject?
	if item.Kind == "switch" then
		return CreateSwitch(parent, item.Title, item.ID, Config.Values[item.ID] == true, set_value, item.Options)
	elseif item.Kind == "slider" then
		const saved = Config.Values[item.ID]
		const initial = if type(saved) == "number" then saved else item.Default or item.Min
		return CreateSlider(parent, item.Title, item.ID, item.Min, item.Max, initial, set_value, item.Options)
	end
	return nil
end
