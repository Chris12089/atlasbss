const Config = require("@s/core/config")
const State = require("@s/state")
const Types = require("@s/types")
const CreateButton = require("@s/library/elements/button")

-- Reuse search navigation so a pin never registers a second config control.
return function(parent: Frame, items: { Types.SearchItem }): { string }
	const choices: { string } = {}
	const targets: { [string]: Types.SearchItem? } = {}
	const buttons: { TextButton } = {}

	for _, item in items do
		const id = item.ID
		if id and Config.Defaults[id] ~= nil and not Config.IsPrivate(id) then
			local key = `{item.Title} ({item.Path})`
			if targets[key] then
				key = `{key} [{id}]`
			end
			targets[key] = item
			table.insert(choices, key)
		end
	end
	table.sort(choices)

	const function render(value: Types.ConfigValue?)
		for _, button in buttons do
			button:Destroy()
		end
		table.clear(buttons)
		if type(value) ~= "table" then
			return
		end

		for index, key in choices do
			const item = targets[key]
			if not item or not value[key] then
				continue
			end
			const button = CreateButton(parent, key)
			button.LayoutOrder = index
			button.Size = UDim2.new(1, 0, 0, 22)
			button.TextTruncate = Enum.TextTruncate.AtEnd
			button.Activated:Connect(function()
				if item.IsAvailable() then
					item.NavigateTo()
				elseif State.Notify then
					State.Notify("Favorites", "This setting is currently hidden")
				end
			end)
			table.insert(buttons, button)
		end
	end

	render(Config.Values.favorite_settings)
	parent.Destroying:Once(Config.Subscribe("favorite_settings", render))
	return choices
end
