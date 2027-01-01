const State = require("@s/state")
const Config = require("@s/core/config")

const Autoload = require("@s/features/config/autoload")
const FieldNames = require("@s/movement/field").FieldNames
const HttpService = require("@s/services").HttpService

const StateConfig = Config.Values
const Defaults = Config.Defaults
const Sliders = Config.Sliders

const WriteConfig = Config.WriteConfig
const DEFAULT = "default"

const function ListConfigs(): { string }
	if not isfolder("atlas") then
		return { DEFAULT }
	end

	-- stylua: ignore start
	const ok, files = pcall(listfiles, "atlas")
	if not ok or type(files) ~= "table" then return { DEFAULT } end
	-- stylua: ignore end

	const names = {}
	for _, path in files do
		const name = path:match("([^/\\]+)%.json$")
		if name and name:sub(1, 1) ~= "_" then
			table.insert(names, name)
		end
	end

	if #names == 0 then
		table.insert(names, DEFAULT)
	end

	return names
end

const function validate_name(name: string): (boolean, string?)
	if name:sub(1, 1) == "_" then
		return false, "Config name cannot start with an underscore"
	elseif name:match("[/\\]") then
		return false, "Config name cannot contain slashes"
	elseif name:match("%.json$") then
		return false, "Config name cannot end with .json"
	elseif name == "" then
		return false, "Config name cannot be empty"
	end

	return true, nil
end

const function CreateConfig(name: string): (boolean, string?)
	if isfile(`atlas/{name}.json`) then
		return false, "Config already exists"
	end

	-- stylua: ignore start
	const ok, err = validate_name(name)
	if not ok then return false, err end

	const ok2, err2 = WriteConfig(name, "{}")
	if not ok2 then return false, err2 end

	State.SelectedConfig = name
	return true, nil
end

const function DeleteConfig(name: string): (boolean, string?)
	if name == State.ActiveConfig then
		return false, "Cannot delete the active config"
	end

	-- stylua: ignore start
	const path = `atlas/{name}.json`
	if not isfile(path) then return false, "Config file not found" end

	const ok, err = Autoload.Redirect(name, State.ActiveConfig)
	if not ok then return false, err end

	State.SelectedConfig = State.ActiveConfig
	return true, nil
end

const function read_config(name: string, save: boolean): (string?, string?)
	-- stylua: ignore start
	const path = `atlas/{name}.json`
	if not isfile(path) then return nil, "Config file not found" end
	-- stylua: ignore end

	if save then
		-- stylua: ignore start
		const saved, err = Config.SaveConfig(true)
		if not saved then return nil, err end
	end

	-- stylua: ignore start
	const ok, raw = pcall(readfile, path)
	if not ok then return nil, `Failed to read config file: {raw}` end
	-- stylua: ignore end

	return raw, nil
end

const function copy_config(name: string, new_name: string): (boolean, string?)
	const raw, err = read_config(name, name == State.ActiveConfig)

	if not raw then
		return false, err
	end

	return WriteConfig(new_name, raw)
end

const function DuplicateConfig(name: string): (boolean, string?)
	local new_name = `{name}_copy`
	while isfile(`atlas/{new_name}.json`) do
		new_name = `{new_name}_copy`
	end

	-- stylua: ignore start
	const ok, err = copy_config(name, new_name)
	if not ok then return false, err end

	State.SelectedConfig = new_name
	return true, nil
end

const function RenameConfig(old_name: string, new_name: string): (boolean, string?)
	if isfile(`atlas/{new_name}.json`) then
		return false, "Config already exists"
	end

	-- stylua: ignore start
	const ok, err = validate_name(new_name)
	if not ok then return false, err end

	const ok2, err2 = copy_config(old_name, new_name)
	if not ok2 then return false, err2 end

	const ok3, err3 = Autoload.Redirect(old_name, new_name)
	if not ok3 then return false, err3 end

	if State.ActiveConfig == old_name then
		State.ActiveConfig = new_name
	end

	State.SelectedConfig = new_name
	return true, nil
end

const function SaveToConfig(name: string): (boolean, string?)
	if not isfile(`atlas/{name}.json`) then
		return false, "Config file not found"
	end

	return WriteConfig(name)
end

--- Settings that are not in `content` go back to their default, or stay as they are with `partial`.
const function Import(content: { [string]: unknown }, loaded_name: string?, partial: boolean?): (boolean, string?)
	if loaded_name then
		State.ActiveConfig = loaded_name
	end

	const changed: {
		{
			Id: string,
			Value: Config.ConfigValue,
			Old: Config.ConfigValue?,
		}
	} = {}

	for id, default in Defaults do
		if not loaded_name and Config.IsPrivate(id) then
			continue
		end

		const old = StateConfig[id]
		const import = content[id]
		local new = if partial and old ~= nil then old else default

		if type(import) == "table" and type(default) == "table" then
			const selected: { [string]: boolean? } = {}

			for key, value in import do
				if type(key) == "string" and value == true then
					selected[key] = true
				end
			end

			new = selected
		elseif type(import) == "number" and type(default) == "number" and import == import then
			const slider = Sliders[id]
			if slider then
				const step = if slider.Options then slider.Options.Step else nil
				new = Config.GetSliderValue(import, slider.Min, slider.Max, step)
			else
				new = import
			end
		elseif type(import) == "string" and type(default) == "string" then
			if id == "field" then
				if FieldNames[import] then
					new = import
				end
			elseif id ~= "color" or pcall(Color3.fromHex, import) then
				new = import
			end
		elseif type(import) == "boolean" and type(default) == "boolean" then
			new = import
		end

		if Config.Set(id, new, true) then
			table.insert(changed, {
				Id = id,
				Value = new,
				Old = old,
			})
		end
	end

	for _, change in changed do
		task.spawn(Config.RunLoadedAction, change.Id, change.Value, change.Old)
	end

	if not loaded_name then
		return Config.SaveConfig(true, true)
	end

	return true, nil
end

--- Replaces loaded config when pasting json into textbox.
--- If called from LoadConfig then old config is already saved.
const function ImportJSON(json_string: string, loaded_name: string?): (boolean, string?)
	-- stylua: ignore start
	const ok, content = pcall(HttpService.JSONDecode, HttpService, json_string)
	if not ok or type(content) ~= "table" then return false, `Failed to decode JSON: {content}` end
	-- stylua: ignore end

	return Import(content, loaded_name)
end

const function LoadConfig(name: string): (boolean, string?)
	const raw, err = read_config(name, true)

	if raw == nil then
		return false, err
	end

	return ImportJSON(raw, name)
end

return {
	ListConfigs = ListConfigs,
	CreateConfig = CreateConfig,
	DeleteConfig = DeleteConfig,

	DuplicateConfig = DuplicateConfig,
	RenameConfig = RenameConfig,

	SaveToConfig = SaveToConfig,
	Import = Import,
	ImportJSON = ImportJSON,
	LoadConfig = LoadConfig,
}
