const Types = require("@s/types")
const UI = require("@s/ui_schema/builder")
const Constants = require("@s/utils/constants/amulets")

const folders: { Types.SchemaFolder } = {}

for _, group in Constants.Groups do
	const prefix = "amulet_" .. group.Key
	const stats = Constants.StatsFor(group.Key)
	const names = {}
	for _, stat in stats do
		table.insert(names, stat.Name)
	end
	const controls: { Types.SchemaItem? } = {
		UI.Dropdown("Stats", prefix .. "_stats", names, nil, { Multiple = true, Full = true }),
		UI.Slider("Minimum percent", prefix .. "_min", 0, 100, 0, { Scale = true }),
	}
	for _, stat in stats do
		if stat.Absolute then
			const max, step = Constants.StatLimit(stat)
			table.insert(
				controls,
				UI.Slider(stat.Name .. " minimum", prefix .. "_stat_" .. Constants.StatID(stat.Name), 0, max, 0, {
					Scale = true,
					Step = step,
				})
			)
		end
	end
	if group.Key == "star" then
		table.insert(
			controls,
			UI.Dropdown("Passives", prefix .. "_passives", Constants.Passives, nil, { Multiple = true, Full = true })
		)
		table.insert(controls, UI.Switch("Require all selected passives", prefix .. "_all", false))
	end
	table.insert(folders, UI.Folder(group.Title, controls))
end

return UI.Tab("Amulets", "", folders)
