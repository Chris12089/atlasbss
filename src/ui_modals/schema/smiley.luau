const Types = require("@s/types")
const UI = require("@s/ui_schema/builder")
const Smiley = require("@s/utils/constants/smiley")

const folders: { Types.SchemaFolder } = {}
const prefix = "smiley_"

for _, condition in Smiley do
	const title = condition.title
	const value = condition.value

	const controls: { Types.SchemaItem? } = {
		UI.Switch(title, prefix .. value, false),
	}

	if value ~= "love" and value ~= "morph" then
		const min = if value == "scorching" then 1 else 0
		const max = if value == "scorching" then 250 else 10
		const default = if value == "scorching" then 100 else 2

		-- stylua: ignore
		table.insert(controls, UI.Slider("Minimum", prefix .. value .. "_min", min, max, default, {
			Scale = true,
			Indent = true,
			ShowIf = { Id = prefix .. value }
		}))
	end

	table.insert(folders, UI.Folder(title, controls))
end

return UI.Tab("Smiley Conditions", "", folders, "smiley_open")
