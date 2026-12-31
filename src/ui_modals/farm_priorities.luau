const Types = require("@s/types")
const Config = require("@s/core/config")
const FarmPriorities = require("@s/utils/farm_priorities")

const CreateBarButton = require("@s/library/elements/button_bar")
const CreateModal = require("@s/library/elements/modal")
const CreateSlider = require("@s/library/elements/slider")

local modal_instance: Frame?

return function(library: Types.UI)
	if modal_instance then
		modal_instance:Destroy()
		modal_instance = nil
		return
	end

	const modal = CreateModal(library.Screen, library.Main, "Farming Priorities")
	modal_instance = modal.Instance

	const box = modal.Box
	box.TextBox:Destroy()

	const reset_btn = CreateBarButton(modal.Bar, "Reset", UDim2.new(1, -155, 0, 3.5))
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

	const unsubscribe = Config.Subscribe("farm_priorities", function(value)
		if type(value) == "string" then
			order = FarmPriorities.Parse(value)
			render()
		end
	end)

	modal.Instance.Destroying:Once(function()
		modal_instance = nil
		unsubscribe()
	end)
end
