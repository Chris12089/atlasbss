const Types = require("@s/types")
const Config = require("@s/core/config")
const ShowIf = require("@s/library/show_if")
const CreateSwitch = require("@s/library/elements/switch")

--- Returns a function that adds a switch for `name` in the table setting `config_id`.
--- The switch is hidden when the search box does not match `search_text` or its name.
return function(search: TextBox)
	const switches: { [GuiObject]: string } = {}

	search:GetPropertyChangedSignal("Text"):Connect(function()
		const text = string.lower(search.Text)

		for switch, name in switches do
			ShowIf.SetVisible(switch, string.find(name, text, 1, true) ~= nil, false)
		end
	end)

	return function(parent: Instance, config_id: string, name: string, search_text: string?): Types.SwitchInstance
		const id = `{config_id}_{name}`
		const saved = Config.Values[config_id]
		const enabled = type(saved) == "table" and saved[name] == true

		const switch = CreateSwitch(parent, name, id, enabled, function(_id, value)
			const current = Config.Values[config_id]
			assert(type(current) == "table")

			const updated = table.clone(current)
			updated[name] = if value then true else nil
			Config.Set(config_id, updated)
		end)

		const update = assert(Config.GetUpdateEvent(id))
		switch.Destroying:Once(Config.Subscribe(config_id, function(value)
			if type(value) == "table" then
				update(value[name] == true)
			end
		end))

		switches[switch] = string.lower(search_text or name)
		return switch
	end
end
