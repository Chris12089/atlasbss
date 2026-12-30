const CreateSettings = require("@s/ui_modals/settings")

return {
	--no ui schema
	Changelogs = require("@s/ui_modals/changelogs"),

	DupedTokens = require("@s/ui_modals/duped_tokens"),
	PriorityTokens = require("@s/ui_modals/priority_tokens"),
	FarmPriorities = require("@s/ui_modals/farm_priorities"),

	Hive = require("@s/ui_modals/hive"),
	Materials = require("@s/ui_modals/materials"),
	MemoryMatch = require("@s/ui_modals/memory_match"),
	Stickers = require("@s/ui_modals/stickers"),

	Blooms = CreateSettings(require("@s/ui_modals/schema/blooms")),
	Lobs = CreateSettings(require("@s/ui_modals/schema/lobs")),
	Petals = CreateSettings(require("@s/ui_modals/schema/petals")),
	Smiley = CreateSettings(
		require("@s/ui_modals/schema/smiley"),
		"Will always collect if smiley expires in less than 6 seconds"
	),

	Schemas = {
		require("@s/ui_modals/schema/blooms"),
		require("@s/ui_modals/schema/duped_tokens"),
		require("@s/ui_modals/schema/farm_priorities"),
		require("@s/ui_modals/schema/hive"),
		require("@s/ui_modals/schema/lobs"),
		require("@s/ui_modals/schema/materials"),
		require("@s/ui_modals/schema/memory_match"),
		require("@s/ui_modals/schema/petals"),
		require("@s/ui_modals/schema/priority_tokens"),
		require("@s/ui_modals/schema/smiley"),
		require("@s/ui_modals/schema/stickers"),
	},
}
