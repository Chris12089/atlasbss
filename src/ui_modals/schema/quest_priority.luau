const Types = require("@s/types")
const UI = require("@s/ui_schema/builder")
const Bears = {
	"Bee Bear",
	"Black Bear",
	"Brown Bear",
	"Bucko Bee",
	"Dapper Bear",
	"Gummy Bear",
	"Honey Bee",
	"Mother Bear",
	"Onett",
	"Panda Bear",
	"Polar Bear",
	"Riley Bee",
	"Science Bear",
	"Spirit Bear",
}

const controls: { Types.SchemaItem? } = {}
for index, name in Bears do
	const key = "quest_priority_" .. name:lower():gsub(" ", "_")
	table.insert(controls, UI.Slider(name, key, 1, #Bears, index, { Scale = true }))
end
return UI.Tab("Bear Priority", "", { UI.Folder("Bear Priority", controls) })
