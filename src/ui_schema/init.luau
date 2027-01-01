return {
	require("@s/ui_schema/1.home"),
	require("@s/ui_schema/2.farming"),
	require("@s/ui_schema/3.combat"),
	require("@s/ui_schema/4.quests"),
	require("@s/ui_schema/5.planters"),
	require("@s/ui_schema/6.toys"),
	require("@s/ui_schema/progression"),
	require("@s/ui_schema/7.rbc"),
	require("@s/ui_schema/8.webhook"),
	require("@s/ui_schema/9.settings"),
	require("@s/ui_schema/10.config"),
	_G.dev and require("@s/ui_schema/11.dev") or nil,
}
