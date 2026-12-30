const UI = require("@s/ui_schema/builder")

return UI.Tab("Hive", "", {
	UI.Folder("Hive", {
		UI.Dropdown("Bees For Royal Jelly", "hive_rj_slots", {}, nil, { Multiple = true }),
		UI.Dropdown("Bees For Mutations", "hive_mutations_slots", {}, nil, { Multiple = true }),
	}),
})
