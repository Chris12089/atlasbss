const Types = require("@s/types")
const UI = require("@s/ui_schema/builder")

const tabs: { Types.SchemaTab? } = {
	require("@s/ui_schema/1.home"),
	require("@s/ui_schema/2.farming"),
	require("@s/ui_schema/3.combat"),
	require("@s/ui_schema/4.quests"),
	require("@s/ui_schema/5.planters"),
	require("@s/ui_schema/6.toys"),
	require("@s/ui_schema/7.rbc"),
	require("@s/ui_schema/8.webhook"),
	require("@s/ui_schema/9.settings"),
	require("@s/ui_schema/10.config"),
	_G.dev and require("@s/ui_schema/11.dev") or nil,
}


-- Session panels stay on Home in builds without a dedicated Stats tab.
const home = assert(tabs[1])
local index = 1
for i, tab in tabs do
	if tab.Title == "Stats" then
		index = i
		break
	end
end

const destination = assert(tabs[index])
const children: { Types.SchemaFolder | Types.SchemaNavBar } = {}
const panels: { Types.SchemaFolder } = {}
for _, child in home.Children do
	if child.Kind == "folder" and child.Options and child.Options.SessionPanel then
		table.insert(panels, child)
	else
		table.insert(children, child)
	end
end
if index ~= 1 then
	tabs[1] = UI.Tab(home.Title, home.Icon, children)
	children = {}
	for _, child in destination.Children do
		table.insert(children, child)
	end
end
for _, panel in panels do
	table.insert(children, panel)
end
tabs[index] = UI.Tab(destination.Title, destination.Icon, children)
return tabs
