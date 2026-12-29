const CreateSettings = require("@s/ui_modals/settings")

return {
	--no ui schema
	Changelogs = require("@s/ui_modals/changelogs"),

	DupedTokens = require("@s/ui_modals/duped_tokens"),
	MemoryMatch = require("@s/ui_modals/memory_match"),
	Materials = require("@s/ui_modals/materials"),
	Stickers = require("@s/ui_modals/stickers"),
	Smiley = CreateSettings(
		require("@s/ui_modals/schema/smiley"),
		"Will always collect if smiley expires in less than 6 seconds"
	),
	Blooms = CreateSettings(require("@s/ui_modals/schema/blooms")),
	Petals = CreateSettings(require("@s/ui_modals/schema/petals")),
	Lobs = CreateSettings(require("@s/ui_modals/schema/lobs")),

	Schemas = {
		require("@s/ui_modals/schema/duped_tokens"),
		require("@s/ui_modals/schema/memory_match"),
		require("@s/ui_modals/schema/materials"),
		require("@s/ui_modals/schema/stickers"),
		require("@s/ui_modals/schema/smiley"),
		require("@s/ui_modals/schema/blooms"),
		require("@s/ui_modals/schema/petals"),
		require("@s/ui_modals/schema/lobs"),
	},
}
