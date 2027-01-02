const OnChange = require("@s/core/config").OnChange
const Hooks = require("@s/listeners/state").List
const Listeners = require("@s/core/listeners")
const Utils = require("@s/library/utils")

const Services = require("@s/services")
const Players = Services.Players
const Player = Services.LocalPlayer
const RunService = Services.RunService
const Lighting = Services.Lighting

const Remotes = require("@s/remotes")
const SecureCall = Remotes.SecureCall
const Mask = require("@s/services").ReplicatedStorage.LocalBees

const Websocket = require("@s/integrations/websocket")
const RBCMobsToggle = require("@s/listeners/hooks/rbc_mobs")

OnChange("enable_websocket", Websocket.Connect)

OnChange("color", function(value)
	if type(value) == "string" then
		Utils.SetMainColor(Color3.fromHex(value))
	end
end)

do -- Anti Lag
	OnChange("hide_bees", function(value)
		RBCMobsToggle(value)
		const LocalBees = Remotes.LocalBees
		const fn = LocalBees.UpdateAppearance

		if value and not Listeners.Get("hide_bees") then
			const conn = workspace.Bees.ChildAdded:Connect(function(v)
				RunService.Heartbeat:Wait()
				if Listeners.Get("hide_bees") and v.Parent == workspace.Bees then
					v:Destroy()
				end
			end)

			workspace.Bees:ClearAllChildren()
			Listeners.Add("hide_bees", conn)

			if not isfunctionhooked(fn) then
				hookfunction(fn, function() end)
				Hooks[fn] = true
			end
		elseif not value then
			Listeners.Disconnect("hide_bees")

			if isfunctionhooked(fn) then
				restorefunction(fn)
				Hooks[fn] = nil

				for _, bees in SecureCall(LocalBees.GetOwnerBeeArrays, Mask) do
					for _, bee in bees do
						if bee.Body and not bee.Body.Parent then
							SecureCall(LocalBees.CreateBody, Mask, bee)
						end
					end
				end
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

	const function character_key(player: Player): string
		return `hide_character_{player.UserId}`
	end

	OnChange("hide_other_players", function(value)
		if value and not Listeners.Get("hide_other_players") then
			const function hide(player: Player)
				if player ~= Player then
					const character = player.Character
					if character then
						character:Destroy()
					end

					-- stylua: ignore
					Listeners.Add(character_key(player), player.CharacterAdded:Connect(function(v)
						if Listeners.Get("hide_other_players") then
							v:Destroy()
						end
					end))
				end
			end

			for _, player in Players:GetPlayers() do
				hide(player)
			end

			Listeners.Add("hide_other_players", Players.PlayerAdded:Connect(hide))
			-- stylua: ignore
			Listeners.Add("hide_player_removing", Players.PlayerRemoving:Connect(function(player)
				Listeners.Disconnect(character_key(player))
			end))
		elseif not value then
			Listeners.Disconnect("hide_other_players")
			Listeners.Disconnect("hide_player_removing")

			for _, player in Players:GetPlayers() do
				Listeners.Disconnect(character_key(player))
			end
		end
	end)

	OnChange("hide_bss_ui", function(value)
		Player.PlayerGui.ScreenGui.Enabled = not value
	end)

	type Snapshot = {
		Graphics: { [Instance]: { [string]: any } },
		Quality: Enum.QualityLevel,
		Popups: boolean,
	}

	OnChange("hide_main", function(value)
		const saved: Snapshot? = _G.atlas_snapshot

		if value and not Listeners.Get("hide_main") then
			const data = Remotes.Cache()
			const terrain = workspace.Terrain

			const popups = data.Settings.PollenPopUps ~= false

			if not saved then
				_G.atlas_snapshot = {
					Graphics = {
						[terrain] = {
							WaterWaveSize = terrain.WaterWaveSize,
							WaterWaveSpeed = terrain.WaterWaveSpeed,
							WaterReflectance = terrain.WaterReflectance,
							WaterTransparency = terrain.WaterTransparency,
						},
						[Lighting] = {
							GlobalShadows = Lighting.GlobalShadows,
							FogEnd = Lighting.FogEnd,
							FogStart = Lighting.FogStart,
							Brightness = Lighting.Brightness,
						},
					},
					Quality = settings().Rendering.QualityLevel,
					Popups = popups,
				}
			end

			settings().Rendering.QualityLevel = Enum.QualityLevel.Level01

			if popups then
				data.Settings.PollenPopUps = false
				Remotes.Event.PlayerSettingsEvent("PollenPopUps", false)
			end

			terrain.WaterWaveSize = 0
			terrain.WaterWaveSpeed = 0
			terrain.WaterReflectance = 0
			terrain.WaterTransparency = 0

			Lighting.GlobalShadows = false
			Lighting.FogEnd = math.huge
			Lighting.FogStart = math.huge
			Lighting.Brightness = 0

			-- stylua: ignore
			Listeners.Add("hide_main", Lighting.Changed:Connect(function(property)
				if property == "GlobalShadows" and Lighting.GlobalShadows then
					Lighting.GlobalShadows = false
				elseif property == "FogEnd" and Lighting.FogEnd ~= math.huge then
					Lighting.FogEnd = math.huge
				elseif property == "FogStart" and Lighting.FogStart ~= math.huge then
					Lighting.FogStart = math.huge
				elseif property == "Brightness" and Lighting.Brightness ~= 0 then
					Lighting.Brightness = 0
				end
			end))
		elseif not value and saved then
			Listeners.Disconnect("hide_main")

			for instance, properties in saved.Graphics do
				for name, original in properties do
					(instance :: any)[name] = original
				end
			end

			_G.atlas_snapshot = nil
			settings().Rendering.QualityLevel = saved.Quality

			const data = Remotes.Cache()
			if data.Settings.PollenPopUps ~= saved.Popups then
				data.Settings.PollenPopUps = saved.Popups
				Remotes.Event.PlayerSettingsEvent("PollenPopUps", saved.Popups)
			end
		end
	end)
end
return nil
