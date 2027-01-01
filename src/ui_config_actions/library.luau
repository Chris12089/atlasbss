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

	const function set_window_background(value: Config.ConfigValue?)
		library.SetBackground(if type(value) == "string" then value else nil)
	end

	OnChange("window_background", set_window_background)
	set_window_background(StateConfig.window_background)

	const function set_window_transparency(value: Config.ConfigValue?)
		const amount = if type(value) == "number" then value else 15
		library.SetTransparency(amount / 100)
	end

	OnChange("window_transparency", set_window_transparency)
	set_window_transparency(StateConfig.window_transparency)

	const function set_window_scale(value: Config.ConfigValue?)
		const value_num = if type(value) == "number" then value else 100
		library.SetScale(value_num / 100)
	end

	OnChange("window_scale", set_window_scale)
	set_window_scale(StateConfig.window_scale)

	const function update_mobile_toggle(value: Config.ConfigValue?)
		library.SetMobileToggle(value == true)
	end

	OnChange("mobile_toggle", update_mobile_toggle)
	update_mobile_toggle(StateConfig.mobile_toggle)

	if StateConfig.mobile_toggle and StateConfig.start_minimized then
		library.Main.Visible = false
	end

	OnChange("duped_tokens_open", function()
		Modals.DupedTokens(library)
	end)

	OnChange("smiley_open", function()
		Modals.Smiley(library)
	end)

	OnChange("priority_tokens_open", function()
		Modals.PriorityTokens(library)
	end)

	OnChange("farm_priorities_open", function()
		Modals.FarmPriorities(library)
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

	OnChange("memorymatch_bl_open", function()
		Modals.MemoryMatch(library)
	end)

	OnChange("materials_open", function()
		Modals.Materials(library)
	end)

	OnChange("sticker_stacker_open", function()
		Modals.Stickers(library, "stacker")
	end)

	OnChange("sticker_discard_open", function()
		Modals.Stickers(library, "discard")
	end)

	OnChange("changelogs_open", function()
		Modals.Changelogs(library)
	end)
end
