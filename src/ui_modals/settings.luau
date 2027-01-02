const Types = require("@s/types")

const CreateLabel = require("@s/library/elements/label")
const CreateItem = require("@s/ui_modals/item")
const CreateToggle = require("@s/ui_modals/toggle")

const ShowIf = require("@s/library/show_if")
const Utils = require("@s/library/utils")
const AddListLayout = Utils.AddListLayout

const GAP = 4

return function(schema: Types.SchemaTab, note: string?)
	return CreateToggle(schema.Title, function(modal)
		const box = modal.Box
		box.TextBox:Destroy()

		for i, folder in schema.Children do
			const children = folder.Children

			if not children or #children == 0 then
				continue
			end

			const group = Instance.new("Frame")
			group.AutomaticSize = Enum.AutomaticSize.Y
			group.BackgroundTransparency = 1
			group.Size = UDim2.new(1, -20, 0, 0)
			AddListLayout(group, GAP)
			group.Parent = box

			if i == 1 then
				const label = CreateLabel(group, note or "Higher priority is farmed first.")
				if note then
					label.AutomaticSize = Enum.AutomaticSize.Y
					label.TextWrapped = true
				end
			end

			for _, item in children do
				CreateItem(group, item)
			end

			local apply_pending: (boolean) -> ()
			local refresh_pending = false

			const function refresh_group()
				if refresh_pending then
					return
				end

				refresh_pending = true
				task.defer(function()
					refresh_pending = false

					if group.Parent then
						apply_pending(true)
					end
				end)
			end

			apply_pending = ShowIf.Track(group, refresh_group).ApplyPending
		end
	end)
end
