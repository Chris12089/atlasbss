return {
	--no ui schema
	Changelogs = require("@s/ui_modals/changelogs"),

	DupedTokens = require("@s/ui_modals/duped_tokens"),
	MemoryMatch = require("@s/ui_modals/memory_match"),
	Materials = require("@s/ui_modals/materials"),
	Stickers = require("@s/ui_modals/stickers"),
	Smiley = require("@s/ui_modals/smiley"),
	Blooms = require("@s/ui_modals/blooms"),
	Petals = require("@s/ui_modals/petals"),
	Lobs = require("@s/ui_modals/lobs"),

	Schemas = {
		require("@s/ui_modals/schema/duped_tokens"),
		require("@s/ui_modals/schema/memory_match"),
		require("@s/ui_modals/schema/materials"),
		require("@s/ui_modals/schema/stickers_stacker"),
		require("@s/ui_modals/schema/stickers_discard"),
		require("@s/ui_modals/schema/smiley"),
		require("@s/ui_modals/schema/blooms"),
		require("@s/ui_modals/schema/petals"),
		require("@s/ui_modals/schema/lobs"),
	},
}
