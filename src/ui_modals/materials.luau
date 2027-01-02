const Types = require("@s/types")
const Materials = require("@s/features/materials")
const Folders = require("@s/ui_modals/schema/materials").Children
const EggTypes = require("@s/services").ReplicatedStorage.EggTypes

const CreateItem = require("@s/ui_modals/item")
const CreateToggle = require("@s/ui_modals/toggle")

const Utils = require("@s/library/utils")
const AddListLayout = Utils.AddListLayout

const GAP = 4

return CreateToggle("Materials", function(modal)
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
			const instance = CreateItem(group, item)

			if i == 1 and item.Kind == "switch" then
				const egg_type = Materials.EggType(material.Name)
				const decal = EggTypes:FindFirstChild(egg_type .. "Icon")

				if decal and decal:IsA("Decal") then
					Utils.AddSwitchIcon(instance :: Types.SwitchInstance, decal.Texture)
				end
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
end)
