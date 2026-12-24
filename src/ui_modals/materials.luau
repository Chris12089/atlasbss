const Types = require("@s/types")
const Config = require("@s/core/config")
const Materials = require("@s/features/materials")
const Folders = require("@s/ui_modals/schema/materials").Children
const EggTypes = require("@s/services").ReplicatedStorage.EggTypes

const CreateModal = require("@s/library/elements/modal")
const CreateSlider = require("@s/library/elements/slider")
const CreateSwitch = require("@s/library/elements/switch")

const Utils = require("@s/library/utils")
const AddListLayout = Utils.AddListLayout

const GAP = 4
local modal_instance: Frame?

const function set_value(id: string, value: Types.ConfigValue, silent: boolean?)
	Config.Set(id, value, silent)
end

return function(library: Types.UI)
	if modal_instance then
		modal_instance:Destroy()
		modal_instance = nil
		return
	end

	const modal = CreateModal(library.Screen, library.Main, "Materials")
	modal_instance = modal.Instance

	const box = modal.Box
	const search = box.TextBox

	const groups = {}

	for i, folder in Folders do
		const material = Materials.List[i]
		const children = folder.Children

		if not children or #children == 0 then
			continue
		end

		const divider = Instance.new("Frame")
		divider.BackgroundColor3 = Utils.ObjectColor
		divider.BorderSizePixel = 0
		divider.Size = UDim2.new(1, -20, 0, 2)
		divider.Visible = i ~= 1
		divider.Parent = box

		const group = Instance.new("Frame")
		group.BackgroundTransparency = 1
		group.Size = UDim2.new(1, -20, 0, #children * (20 + GAP) - GAP)
		AddListLayout(group, GAP)
		group.Parent = box

		table.insert(groups, {
			Name = string.lower(folder.Title),
			Divider = divider,
			Frame = group,
		})

		for i, item in children do
			const kind = item.Kind

			if kind == "switch" or kind == "slider" then
				const id = item.ID
				const saved = Config.Values[id]
				local instance: GuiObject

				if kind == "switch" then
					const switch = CreateSwitch(group, item.Title, id, saved == true, set_value, item.Options)
					instance = switch

					if i == 1 then
						const egg_type = Materials.EggType(material.Name)
						const decal = EggTypes:FindFirstChild(egg_type .. "Icon")

						if decal and decal:IsA("Decal") then
							const icon = Instance.new("ImageLabel")
							icon.BackgroundTransparency = 1
							icon.Image = decal.Texture
							icon.Position = UDim2.fromOffset(25, 0)
							icon.Size = UDim2.fromOffset(20, 20)
							icon.Parent = switch

							const label = switch.TextButton.TextLabel
							label.Position = UDim2.fromOffset(50, 0)
						end
					end
				elseif kind == "slider" then
					const initial = if type(saved) == "number" then saved else item.Default or item.Min
					instance = CreateSlider(group, item.Title, id, item.Min, item.Max, initial, set_value, item.Options)
				end

				instance.Size = UDim2.new(1, 0, 0, 20)
			end
		end
	end

	search:GetPropertyChangedSignal("Text"):Connect(function()
		const text = string.lower(search.Text)
		local first = true

		for _, group in groups do
			const visible = string.find(group.Name, text, 1, true) ~= nil
			group.Frame.Visible = visible
			group.Divider.Visible = visible and not first

			if visible then
				first = false
			end
		end
	end)

	modal.Instance.Destroying:Once(function()
		modal_instance = nil
	end)
end
