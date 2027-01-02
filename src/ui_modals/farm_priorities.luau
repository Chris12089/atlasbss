const Config = require("@s/core/config")
const FarmPriorities = require("@s/utils/farm_priorities")

const CreateBarButton = require("@s/library/elements/button_bar")
const CreateSlider = require("@s/library/elements/slider")
const CreateToggle = require("@s/ui_modals/toggle")

return CreateToggle("Farming Priorities", function(modal)
	const box = modal.Box
	box.TextBox:Destroy()

	const reset_btn = CreateBarButton(modal.Bar, "Reset", UDim.new(1, -155))
	reset_btn.Activated:Connect(function()
		Config.Set("farm_priorities", FarmPriorities.Default)
	end)

	local order = FarmPriorities.Parse(Config.State.farm_priorities)
	const sliders: { [string]: Frame } = {}

	const function render()
		for i, name in order do
			const update = Config.GetUpdateEvent(`farm_priorities_{name}`)
			sliders[name].LayoutOrder = i

			if update then
				update(i)
			end
		end
	end

	for _, data in FarmPriorities.Tasks do
		const name = data.Name
		const position = table.find(order, name) or 1

		const slider = CreateSlider(box, data.Title, `farm_priorities_{name}`, 1, #order, position, function(_id, value)
			const updated = table.clone(order)
			table.remove(updated, table.find(updated, name))
			table.insert(updated, value, name)
			Config.Set("farm_priorities", table.concat(updated, ","))
		end, { Scale = true, Release = true })

		slider.Size = UDim2.new(1, -20, 0, 20)
		sliders[name] = slider
	end
	render()

	modal.Instance.Destroying:Once(Config.Subscribe("farm_priorities", function(value)
		if type(value) == "string" then
			order = FarmPriorities.Parse(value)
			render()
		end
	end))
end)
