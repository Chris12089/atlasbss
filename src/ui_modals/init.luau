const CreateSettings = require("@s/ui_modals/settings")
const CreateOrder = require("@s/ui_modals/order")
const Blooms, Petals = unpack(require("@s/ui_modals/schema/petal_priorities"))
const Stacker, Discard = unpack(require("@s/ui_modals/schema/stickers"))

return {
	--no ui schema
	Changelogs = require("@s/ui_modals/changelogs"),

	DupedTokens = require("@s/ui_modals/duped_tokens"),
	PriorityTokens = require("@s/ui_modals/priority_tokens"),
	FarmPriorities = CreateOrder("Farming Priorities", "farm_priorities", require("@s/utils/farm_priorities")),
	BearPriorities = CreateOrder("Bear Priorities", "quest_bear_order", require("@s/utils/bear_priorities")),

	Materials = require("@s/ui_modals/materials"),
	MemoryMatch = require("@s/ui_modals/memory_match"),
	Stickers = require("@s/ui_modals/stickers"),

	Blooms = CreateSettings(Blooms),
	Lobs = CreateSettings(require("@s/ui_modals/schema/lobs")),
	Petals = CreateSettings(Petals),
	Smiley = CreateSettings(
		require("@s/ui_modals/schema/smiley"),
		"Will always collect if smiley expires in less than 6 seconds"
	),

	Schemas = {
		require("@s/ui_modals/schema/bear_priorities"),
		Blooms,
		require("@s/ui_modals/schema/duped_tokens"),
		require("@s/ui_modals/schema/farm_priorities"),
		require("@s/ui_modals/schema/lobs"),
		require("@s/ui_modals/schema/materials"),
		require("@s/ui_modals/schema/memory_match"),
		Petals,
		require("@s/ui_modals/schema/priority_tokens"),
		require("@s/ui_modals/schema/smiley"),
		Discard,
		Stacker,
	},
}
