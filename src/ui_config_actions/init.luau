require("@s/ui_config_actions/1.home")
require("@s/ui_config_actions/2.farming")
require("@s/ui_config_actions/3.combat")
require("@s/ui_config_actions/4.quests")
require("@s/ui_config_actions/5.planters")
require("@s/ui_config_actions/6.toys")
require("@s/ui_config_actions/7.rbc")
require("@s/ui_config_actions/8.webhook")
require("@s/ui_config_actions/9.settings")
require("@s/ui_config_actions/10.config")
if _G.dev then
	require("@s/ui_config_actions/11.dev")
end
return require("@s/ui_config_actions/library")
