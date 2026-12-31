const State = require("@s/state")
const Config = require("@s/core/config")
const GetUpdateEvent = Config.GetUpdateEvent
const OnChange = Config.OnChange

const Autoload = require("@s/features/config/autoload")
const Utils = require("@s/features/config/files")

const function update_config_labels()
	Config.Set("config_select", State.SelectedConfig, true)
	Config.Set("profile_select", State.SelectedProfile.Username, true)

	const loaded = GetUpdateEvent("config_loaded")
	const profile_current = GetUpdateEvent("profile_current")

	if loaded and profile_current then
		loaded(`Loaded config: {State.ActiveConfig}`)
		profile_current(`Config to autoload: {State.SelectedProfile.Autoload}`)
	end
end

type Options = {
	SkipRefresh: boolean?,
	Message: (string | (() -> string))?,
	CloseDropdown: ("config_select" | "profile_select")?,
}

const function handle_action_result(title: string, ok: boolean, err: string?, options: Options?)
	const notify = assert(State.Notify)
	if not ok then
		notify("Error", err or "Config action failed", { Type = "error" })
		return
	end

	if options then
		const dropdown_id = options.CloseDropdown
		if dropdown_id then
			const event = Config.Events[dropdown_id]
			const close = if event then event.DropdownClose else nil

			if close then
				close()
			end
		end

		const message = options.Message
		if message then
			notify(title, if type(message) == "string" then message else message(), {
				Type = "success",
			})
		end
	end

	if not (options and options.SkipRefresh) then
		update_config_labels()
	end
end

const function register_action(id: string, title: string, action: () -> (boolean, string?), options: Options?)
	OnChange(id, function()
		const ok, err = action()
		handle_action_result(title, ok, err, options)
	end)
end

const function register_input_action(
	id: string,
	title: string,
	action: (value: string) -> (boolean, string?),
	options: Options?
)
	OnChange(id, function(value)
		if type(value) == "string" then
			const ok, err = action(value)
			handle_action_result(title, ok, err, options)
		end
	end)
end

OnChange("config_select", function(value)
	if type(value) == "string" then
		State.SelectedConfig = value
		update_config_labels()
	end
end)

register_action("config_load", "Config Loaded", function()
	return Utils.LoadConfig(State.SelectedConfig)
end, {
	Message = function()
		return `Loaded config: {State.ActiveConfig}`
	end,
})

register_action("config_duplicate", "Config Duplicated", function()
	return Utils.DuplicateConfig(State.SelectedConfig)
end, { CloseDropdown = "config_select" })

register_action("config_save", "Config Saved", function()
	return Utils.SaveToConfig(State.SelectedConfig)
end, {
	Message = function()
		return `Saved to config: {State.SelectedConfig}`
	end,
})

register_action("config_delete", "Config Deleted", function()
	return Utils.DeleteConfig(State.SelectedConfig)
end, { Message = "Deleted config", CloseDropdown = "config_select" })

register_input_action("config_create", "Config Created", Utils.CreateConfig, { CloseDropdown = "config_select" })

register_input_action("config_rename", "Config Renamed", function(value)
	return Utils.RenameConfig(State.SelectedConfig, value)
end, { CloseDropdown = "config_select" })

register_action("config_export", "Config Exported", function()
	setclipboard(Config.Export())
	return true, nil
end, { Message = "Copied config to clipboard", SkipRefresh = true })

register_input_action("config_import", "Config Imported", function(value)
	return Utils.ImportJSON(value)
end, {
	Message = "Imported config from JSON",
	SkipRefresh = true,
})

register_input_action("profile_select", "Profile Selected", Autoload.Select)
register_input_action("profile_add", "Profile Added", Autoload.Add, { CloseDropdown = "profile_select" })
register_action("profile_set", "Profile Set", Autoload.Set, { Message = "Set config for profile" })

register_action(
	"profile_delete",
	"Profile Deleted",
	Autoload.Delete,
	{ Message = "Deleted autoload profile", CloseDropdown = "profile_select" }
)

return update_config_labels
