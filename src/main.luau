-- Copyright (C) 2026 Chris12089
-- SPDX-License-Identifier: AGPL-3.0-only

while not game:IsLoaded() do
	task.wait()
end

const Services = require("@s/services")
const Player = Services.LocalPlayer

Services.WaitWhile(function()
	const player_gui = Player:FindFirstChild("PlayerGui")
	const screen = player_gui and player_gui:FindFirstChild("ScreenGui")
	const npc = screen and screen:FindFirstChild("NPC")
	if not npc or not npc:FindFirstChild("ButtonOverlay") or not npc:FindFirstChild("OptionFrame") then
		return true
	end

	const gui = Player.PlayerGui:FindFirstChild("LoadingScreenGui")
	const message = if gui then gui:FindFirstChild("LoadingMessage") else nil
	return message ~= nil and message:IsA("GuiObject") and message.Visible
end, 10)

-- stylua: ignore
if _G.loading then return end
_G.loading = true

local autoload_err: string?
const ok, initialized = xpcall(function()
	if not require("@s/checks/executor_support")() then
		return false
	end

	--this also loads other config actions
	const LibraryConfigActions = require("@s/ui_config_actions")
	require("@s/movement/field").Load()

	const ConfigSchema = require("@s/ui_schema")
	const Config = require("@s/core/config")
	Config.GenerateDefaults(ConfigSchema)
	Config.GenerateDefaults(require("@s/ui_modals").Schemas)

	const LoadConfig = require("@s/features/config/files").LoadConfig
	autoload_err = require("@s/features/config/autoload").LoadPlayerConfig(LoadConfig)

	const Title = require("@s/build_title")
	const Library = require("@s/library")(Title)

	const Cleanup = require("@s/cleanup")
	Library.Screen.Destroying:Connect(function()
		Cleanup(Library.Screen)
	end)

	Library:Load(ConfigSchema)
	LibraryConfigActions(Library)
	return true
end, function(message)
	return debug.traceback(tostring(message), 2)
end)
_G.loading = nil

if not ok then
	error(initialized, 0)
elseif not initialized then
	return
end

if autoload_err then
	const notify = assert(require("@s/state").Notify)
	notify("Autofarm not started", `{autoload_err}\nLoad a config and set it as your autoload.`, {
		Type = "error",
		Persistent = true,
	})
end

const ClaimHive = require("@s/checks/hive")
ClaimHive()

if not require("@s/state").Active then
	return
end

require("@s/listeners")
require("@s/tasks/setup")
require("@s/integrations/dashboard").Connect()
require("@s/tasks").Start()
