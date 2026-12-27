const Types = require("@s/types")
const Modals = require("@s/ui_modals")

const Config = require("@s/core/config")
const StateConfig = Config.State
const OnChange = Config.OnChange

return function(library: Types.UI)
	const function update_title(value: Config.ConfigValue?)
		library.SetTitle(if type(value) == "string" then value else nil)
	end

	OnChange("window_title", update_title)
	update_title(StateConfig.window_title)

	OnChange("duped_tokens_open", function()
		Modals.DupedTokens(library)
	end)

	OnChange("smiley_open", function()
		Modals.Smiley(library)
	end)

	OnChange("blooms_open", function()
		Modals.Blooms(library)
	end)

	OnChange("petals_open", function()
		Modals.Petals(library)
	end)

	OnChange("lobs_open", function()
		Modals.Lobs(library)
	end)

	OnChange("priority_tokens_open", function()
		Modals.TokenPriority(library)
	end)

	OnChange("quest_bear_priority_open", function()
		Modals.QuestPriority(library)
	end)

	OnChange("memorymatch_bl_open", function()
		Modals.MemoryMatch(library)
	end)

	OnChange("materials_open", function()
		Modals.Materials(library)
	end)

	OnChange("rbc_materials_open", function()
		Modals.Materials(library)
	end)

	OnChange("planters_rewards_open", function()
		Modals.PlanterRewards(library)
	end)

	OnChange("sticker_stacker_open", function()
		Modals.Stickers(library, "stacker")
	end)

	OnChange("sticker_discard_open", function()
		Modals.Stickers(library, "discard")
	end)

	for _, group in require("@s/utils/constants/amulets").Groups do
		const id = if group.Key == "star" then "star_amulet_open" else "amulet_" .. group.Key .. "_open"
		OnChange(id, function()
			Modals.Amulets(library, group.Key)
			if group.Key == "star" then
				Config.RunAction("star_amulet_refresh")
			end
		end)
	end

	OnChange("changelogs_open", function()
		Modals.Changelogs(library)
	end)
end
