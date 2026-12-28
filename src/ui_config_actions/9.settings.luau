const Utils = require("@s/library/utils")
const State = require("@s/state")
const Config = require("@s/core/config")
const OnChange = Config.OnChange
const Listeners = require("@s/core/listeners")

const Services = require("@s/services")
const Players = Services.Players
const Player = Services.LocalPlayer
const RunService = Services.RunService
const Lighting = Services.Lighting

const Remotes = require("@s/remotes")
const ToggleAnonymous = require("@s/features/anonymous").Toggle
const Rejoin = require("@s/features/rejoin")
const Websocket = require("@s/integrations/websocket")
const RBCMobsToggle = require("@s/listeners/functions/rbc_mobs")

OnChange("enable_websocket", Websocket.Connect)

OnChange("anonymous", function(value)
	ToggleAnonymous(value == true)
end)

OnChange("auto_rejoin", function(value)
	Rejoin.Toggle(value == true)
end)

Config.Set("rejoin_url", Rejoin.GetUrl(), true)
OnChange("rejoin_url", function(value)
	const ok, err = Rejoin.SetUrl(tostring(value))
	Config.Set("rejoin_url", Rejoin.GetUrl(), true)

	if not ok then
		const notify = assert(State.Notify)
		notify("Auto Rejoin", err or "Failed to save the script URL", { Type = "error" })
	end
end)

OnChange("color", function(value)
	if type(value) == "string" then
		Utils.SetMainColor(Color3.fromHex(value))
	end
end)

do -- Anti Lag
	OnChange("hide_bees", function(value)
		RBCMobsToggle(value)

		if value and not Listeners.Get("hide_bees") then
			const conn = workspace.Bees.ChildAdded:Connect(function(v)
				RunService.Heartbeat:Wait()
				v:Destroy()
			end)

			workspace.Bees:ClearAllChildren()
			Listeners.Add("hide_bees", conn)

			const fn = Remotes.LocalBees
			if not isfunctionhooked(fn) then
				hookfunction(fn, function() end)
			end
		end
	end)

	OnChange("hide_flowers", function(value)
		if value then
			local flowers = workspace:FindFirstChild("Flowers")
			if flowers then
				flowers:Destroy()
			end

			local fn = Remotes.UpdateFieldBoostParticles
			if not isfunctionhooked(fn) then
				hookfunction(fn, function() end)
			end
		end
	end)

	OnChange("hide_balloons", function(value)
		if value then
			local balloons = workspace.Balloons:FindFirstChild("FieldBalloons")
			if balloons then
				balloons:Destroy()
			end
		end
	end)

	OnChange("hide_other_players", function(value)
		if value and not Listeners.Get("hide_other_players") then
			for _, player in Players:GetPlayers() do
				if player ~= Player then
					(player.Character or player.CharacterAdded:Wait()):Destroy()
				end
			end

			-- stylua: ignore
			Listeners.Add("hide_other_players", Players.PlayerAdded:Connect(function(player)
				if player ~= Player then
					Listeners.Add(player.Name, player.CharacterAdded:Connect(function(v)
						v:Destroy()
					end))
				end
			end))
		end
	end)

	OnChange("hide_bss_ui", function(value)
		Player.PlayerGui.ScreenGui.Enabled = not value
	end)

	OnChange("hide_main", function(value)
		if value and not Listeners.Get("hide_main") then
			const data = Remotes.Cache()
			data.Settings.PollenPopUps = false

			Remotes.Event.PlayerSettingsEvent("PollenPopUps", false)
			settings().Rendering.QualityLevel = Enum.QualityLevel.Level01

			workspace.Terrain.WaterWaveSize = 0
			workspace.Terrain.WaterWaveSpeed = 0
			workspace.Terrain.WaterReflectance = 0
			workspace.Terrain.WaterTransparency = 0

			Lighting.GlobalShadows = false
			Lighting.FogEnd = math.huge
			Lighting.FogStart = math.huge
			Lighting.Brightness = 0

			-- stylua: ignore
			Listeners.Add("hide_main", Lighting.Changed:Connect(function()
				Lighting.GlobalShadows = false
				Lighting.FogEnd = math.huge
				Lighting.FogStart = math.huge
				Lighting.Brightness = 0
			end))
		end
	end)
end
return true
