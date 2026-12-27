const UI = require("@s/ui_schema/builder")
const Rewards = require("@s/features/planter_rewards")

return UI.Tab("Planter Rewards", "", {
	UI.Folder("Rewards", {
		UI.Dropdown("Other rewards", "planters_rewards_selected", Rewards.Names, nil, { Multiple = true, Full = true }),
	}),
})
