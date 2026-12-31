const Config = require("@s/core/config")
const Move = require("@s/movement").Move

const State = require("@s/state")
const Context = State.Context

const Services = require("@s/services")
const Player = Services.LocalPlayer
const WaitWhile = Services.WaitWhile

const TeleportService = Services.TeleportService :: any
const load = loadstring :: any

Config.OnChange("dev_open_console", function()
	Services.StarterGui:SetCore("DevConsoleVisible", true)
end)

Config.OnChange("dev_rejoin", function()
	TeleportService:TeleportCancel()
	TeleportService:Teleport(game.PlaceId, Player)
end)

Config.OnChange("dev_copy_pos", function()
	setclipboard(tostring(State.Root.Position))
end)

Config.OnChange("dev_enable_night_platforms", function()
	const events = Services.ReplicatedStorage:FindFirstChild("Events")
	const event = if events then events:FindFirstChild("UpdateNightPlatforms") else nil

	if event and event:IsA("RemoteEvent") then
		firesignal(event.OnClientEvent, true)
	end
end)

Config.OnChange("dev_open_mesh_editor", function()
	load(game:HttpGet("http://localhost:5501/dist/mesh_editor.luau"))()
end)

Config.OnChange("dev_open_remote_spy", function()
	load(game:HttpGet("https://gitlab.com/upio/cobalt/-/releases/permalink/latest/downloads/Cobalt.luau"))()
end)

Config.OnChange("dev_open_dex", function()
	load(game:HttpGet("https://raw.githubusercontent.com/Vezise/2026/main/Vez/VexExplorer/VEXExplorer.lua"))()
end)

do -- Waypoints
	const function waypoint_position(folder_name: string, name: string): Vector3?
		const folder = workspace:FindFirstChild(folder_name)
		const object = if folder then folder:FindFirstChild(name) else nil

		if not object then
			return nil
		end

		local part: Instance?
		if folder_name == "FlowerZones" then
			part = object
		elseif folder_name == "Shops" then
			const items = object:FindFirstChild("Items")
			part = if items then items:FindFirstChildWhichIsA("BasePart") else nil
		else
			part = object:FindFirstChild("Platform")
		end

		return if part and part:IsA("BasePart") then part.Position else nil
	end

	const waypoint_folders: { [string]: string? } = {
		waypoint_fields = "FlowerZones",
		waypoint_npcs = "NPCs",
		waypoint_shops = "Shops",
		waypoint_toys = "Toys",
	}

	const action = {
		Text = "Stop",
		Callback = function()
			Context.Cancelled = true
		end,
	}

	for id, folder_name in waypoint_folders do
		Config.OnChange(id, function(value)
			if type(value) ~= "string" then
				return
			end

			const position = waypoint_position(folder_name, value)
			if position then
				--[[ const platforms = workspace:FindFirstChild("Platforms")
				const night_platforms = if platforms then platforms:FindFirstChild("NightPlatforms") else nil

				if night_platforms then
					for _, part in night_platforms:GetChildren() do
						if part:IsA("BasePart") then
							part.Transparency = 0
							part.CanCollide = true
						end
					end
				end ]]

				const notify = assert(State.Notify)
				Config.Set("autofarm", false)

				const dismiss = notify("Waypoint", `Moving to {value}`, {
					Persistent = true,
					Actions = { action },
				})

				WaitWhile(function()
					return State.Task1 ~= nil or State.Task2 ~= nil
				end, 2)

				Context.Cancelled = nil
				Move(position, value)
				dismiss()
			end
		end)
	end
end
return nil
