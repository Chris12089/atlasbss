return {
	--no ui schema
	Changelogs = require("@s/ui_modals/changelogs"),

	DupedTokens = require("@s/ui_modals/duped_tokens"),
	MemoryMatch = require("@s/ui_modals/memory_match"),
	Materials = require("@s/ui_modals/materials"),
	Stickers = require("@s/ui_modals/stickers"),
	Amulets = require("@s/ui_modals/amulets"),
	PlanterRewards = require("@s/ui_modals/planter_rewards"),
	Smiley = require("@s/ui_modals/smiley"),
	Blooms = require("@s/ui_modals/blooms"),
	Petals = require("@s/ui_modals/petals"),
	Lobs = require("@s/ui_modals/lobs"),
	TokenPriority = require("@s/ui_modals/token_priority"),
	QuestPriority = require("@s/ui_modals/quest_priority"),

	Schemas = {
		require("@s/ui_modals/schema/duped_tokens"),
		require("@s/ui_modals/schema/memory_match"),
		require("@s/ui_modals/schema/materials"),
		require("@s/ui_modals/schema/stickers"),
		require("@s/ui_modals/schema/amulets"),
		require("@s/ui_modals/schema/planter_rewards"),
		require("@s/ui_modals/schema/smiley"),
		require("@s/ui_modals/schema/blooms"),
		require("@s/ui_modals/schema/petals"),
		require("@s/ui_modals/schema/lobs"),
		require("@s/ui_modals/schema/token_priority"),
		require("@s/ui_modals/schema/quest_priority"),
	},
}
