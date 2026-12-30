const Types = require("@s/types")
const Config = require("@s/core/config")
const CreateModal = require("@s/library/elements/modal")
const CreateSwitch = require("@s/library/elements/switch")

const DupedTokens = require("@s/utils/constants/priority/duped")
local modal_instance: Frame?

return function(library: Types.UI)
	if modal_instance then
		modal_instance:Destroy()
		modal_instance = nil
		return
	end

	const saved = Config.State.duped_tokens_wl
	const modal = CreateModal(library.Screen, library.Main, "Allowed Duped Tokens")
	modal_instance = modal.Instance

	const box = modal.Box
	const search = box.TextBox

	const switches: { [GuiObject]: string } = {}
	const updates: { [string]: (Types.ConfigValue) -> () } = {}

	for _, token in DupedTokens do
		const name = token.Name
		const id = `duped_tokens_wl_{name}`
		const enabled = type(saved) == "table" and saved[name] == true

		const switch = CreateSwitch(box, name, id, enabled, function(_id, value)
			const updated = table.clone(Config.State.duped_tokens_wl)
			updated[name] = if value then true else nil
			Config.Set("duped_tokens_wl", updated)
		end)

		updates[name] = Config.GetUpdateEvent(id)
		switches[switch] = string.lower(name)
	end

	search:GetPropertyChangedSignal("Text"):Connect(function()
		const text = string.lower(search.Text)

		for switch, name in switches do
			switch.Visible = string.find(name, text, 1, true) ~= nil
		end
	end)

	const unsubscribe = Config.Subscribe("duped_tokens_wl", function(value)
		if type(value) == "table" then
			for name, update in updates do
				update(value[name] == true)
			end
		end
	end)

	modal.Instance.Destroying:Once(function()
		modal_instance = nil
		unsubscribe()
	end)
end
