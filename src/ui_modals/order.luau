const Types = require("@s/types")
const Config = require("@s/core/config")
const Order = require("@s/utils/order")

const CreateBarButton = require("@s/library/elements/button_bar")
const CreateModal = require("@s/library/elements/modal")
const CreateSlider = require("@s/library/elements/slider")

return function(title: string, key: string, priorities: Order.Order)
	local modal_instance: Frame?

	return function(library: Types.UI)
		if modal_instance then
			modal_instance:Destroy()
			modal_instance = nil
			return
		end

		const modal = CreateModal(library.Screen, library.Main, title)
		modal_instance = modal.Instance

		const box = modal.Box
		box.TextBox:Destroy()

		const reset_btn = CreateBarButton(modal.Bar, "Reset", UDim2.new(1, -155, 0, 3.5))
		reset_btn.Activated:Connect(function()
			Config.Set(key, priorities.Default)
		end)

		local order = priorities.Parse(tostring(Config.Values[key]))
		const sliders: { [string]: Frame } = {}

		const function render()
			for i, name in order do
				const update = Config.GetUpdateEvent(`{key}_{name}`)
				sliders[name].LayoutOrder = i

				if update then
					update(i)
				end
			end
		end

		for _, data in priorities.Items do
			const name = data.Name
			const position = table.find(order, name) or 1

			const slider = CreateSlider(box, data.Title, `{key}_{name}`, 1, #order, position, function(_id, value)
				const updated = table.clone(order)
				table.remove(updated, table.find(updated, name))
				table.insert(updated, value, name)
				Config.Set(key, table.concat(updated, ","))
			end, { Scale = true, Release = true })

			slider.Size = UDim2.new(1, -20, 0, 20)
			sliders[name] = slider
		end
		render()

		const unsubscribe = Config.Subscribe(key, function(value)
			if type(value) == "string" then
				order = priorities.Parse(value)
				render()
			end
		end)

		modal.Instance.Destroying:Once(function()
			modal_instance = nil
			unsubscribe()
		end)
	end
end
