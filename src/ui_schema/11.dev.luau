const UI = require("@s/ui_schema/builder")

const function waypoint_options(folder_name: string): { string }
	const names = {}
	const folder = workspace:FindFirstChild(folder_name)

	if folder then
		for _, child in folder:GetChildren() do
			table.insert(names, child.Name)
		end
	end

	table.sort(names)
	return names
end

return UI.Tab("Dev", "rbxassetid://10709807111", {
	UI.Folder("Development", {
		UI.Switch("Draw Pathfinding Routes", "dev_draw_paths", false),
		UI.Button("Open Roblox Console", "dev_open_console"),
		UI.Button("Rejoin Server", "dev_rejoin"),
		UI.Button("Copy Pos", "dev_copy_pos"),

		UI.Space(),
		UI.Label("External Tools:"),
		UI.Button("Open Mesh Editor", "dev_open_mesh_editor"),
		UI.Button("Open Remote Spy", "dev_open_remote_spy"),
		UI.Button("Open Dex", "dev_open_dex"),
	}, { Enabled = true }),
	UI.Folder("Waypoints", {
		UI.Dropdown("Fields", "waypoint_fields", waypoint_options("FlowerZones"), nil, { Clear = true }),
		UI.Dropdown("NPCs", "waypoint_npcs", waypoint_options("NPCs"), nil, { Clear = true }),
		UI.Dropdown("Shops", "waypoint_shops", waypoint_options("Shops"), nil, { Clear = true }),
		UI.Dropdown("Toys", "waypoint_toys", waypoint_options("Toys"), nil, { Clear = true }),
	}, { Right = true, Enabled_D = true }),
	UI.Folder("Shortcut", {
		UI.Button("Enable Night Platforms", "dev_enable_night_platforms"),
	}, { Right = true, Enabled = true }),
})
