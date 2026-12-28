-- Copyright (C) 2026 Chris12089
-- SPDX-License-Identifier: AGPL-3.0-only

while not game:IsLoaded() do
	task.wait()
end

const Services = require("@s/services")
const Player = Services.LocalPlayer

Services.WaitWhile(function()
	const gui = Player.PlayerGui:FindFirstChild("LoadingScreenGui")
	const message = if gui then gui:FindFirstChild("LoadingMessage") else nil
	return not message or message:IsA("GuiObject") and message.Visible
end, 10)

-- stylua: ignore
if _G.loading then return end
_G.loading = true

if not require("@s/checks/executor_support")() then
	return
end

--this also loads other config actions
const LibraryConfigActions = require("@s/ui_config_actions")
require("@s/movement/field").Load()

const ConfigSchema = require("@s/ui_schema")
const WindowSchemas = require("@s/ui_modals").Schemas
const Config = require("@s/core/config")
Config.GenerateDefaults(ConfigSchema)
Config.GenerateDefaults(WindowSchemas)
require("@s/utils/autoload").LoadPlayerConfig(require("@s/utils/config").LoadConfig)

const Title = require("@s/build_title")
const Library = require("@s/library")(Title)
Library:Load(ConfigSchema)
LibraryConfigActions(Library)
_G.loading = nil

const ClaimHive = require("@s/checks/hive")
ClaimHive()

require("@s/listeners/hooks")
require("@s/tasks/setup")
require("@s/integrations/dashboard").Start(ConfigSchema, WindowSchemas)
require("@s/tasks").Start()
