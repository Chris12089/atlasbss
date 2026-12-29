const Types = require("@s/types")
const Config = require("@s/core/config")

const CreateModal = require("@s/library/elements/modal")
const CreateSlider = require("@s/library/elements/slider")
const CreateSwitch = require("@s/library/elements/switch")
const CreateLabel = require("@s/library/elements/label")

const ShowIf = require("@s/library/show_if")
const Utils = require("@s/library/utils")
const AddListLayout = Utils.AddListLayout

const GAP = 4

const function set_value(id: string, value: Types.ConfigValue, silent: boolean?)
	Config.Set(id, value, silent)
end

--- Creates a popup listing a schema's switches and sliders. `note` replaces the default text at the top.
return function(schema: Types.SchemaTab, note: string?)
	local modal_instance: Frame?

	return function(library: Types.UI)
		if modal_instance then
			modal_instance:Destroy()
			modal_instance = nil
			return
		end

		const modal = CreateModal(library.Screen, library.Main, schema.Title)
		modal_instance = modal.Instance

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
				const kind = item.Kind

				if kind == "switch" or kind == "slider" then
					const id = item.ID
					const saved = Config.Values[id]
					local instance: GuiObject

					if kind == "switch" then
						--todo add icons for smiley
						instance = CreateSwitch(group, item.Title, id, saved == true, set_value, item.Options)
					elseif kind == "slider" then
						-- stylua: ignore start
						const initial = if type(saved) == "number" then saved else item.Default or item.Min
						instance = CreateSlider(group, item.Title, id, item.Min, item.Max, initial, set_value, item.Options)
					end

					instance.Size = UDim2.new(1, 0, 0, 20)
				end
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

		modal.Instance.Destroying:Once(function()
			modal_instance = nil
		end)
	end
end
