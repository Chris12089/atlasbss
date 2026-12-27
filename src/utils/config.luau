const State = require("@s/state")
const Config = require("@s/core/config")

const Autoload = require("@s/utils/autoload")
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
	elseif name == "." or name == ".." or name:match("%c") then
		return false, "Config name contains invalid characters"
	end

	return true, nil
end

const function CreateConfig(name: string): (boolean, string?)
	const valid, validation_error = validate_name(name)
	if not valid then
		return false, validation_error
	end

	if isfile(`atlas/{name}.json`) then
		return false, "Config already exists"
	end

	-- stylua: ignore start
	const ok2, err2 = WriteConfig(name, "{}")
	if not ok2 then return false, err2 end

	State.SelectedConfig = name
	return true, nil
end

const function DeleteConfig(name: string): (boolean, string?)
	const valid, validation_error = validate_name(name)
	if not valid then
		return false, validation_error
	end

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

	if raw == nil then
		return false, err
	end

	return WriteConfig(new_name, raw)
end

const function DuplicateConfig(name: string): (boolean, string?)
	const valid, validation_error = validate_name(name)
	if not valid then
		return false, validation_error
	end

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
	const valid_old, old_error = validate_name(old_name)
	if not valid_old then
		return false, old_error
	end

	const valid_new, new_error = validate_name(new_name)
	if not valid_new then
		return false, new_error
	end

	if isfile(`atlas/{new_name}.json`) then
		return false, "Config already exists"
	end

	-- stylua: ignore start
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
	const valid, validation_error = validate_name(name)
	if not valid then
		return false, validation_error
	end

	if not isfile(`atlas/{name}.json`) then
		return false, "Config file not found"
	end

	return WriteConfig(name)
end

--- Replaces loaded config when pasting json into textbox.
--- If called from LoadConfig then old config is already saved.
const function ImportJSON(json_string: string, loaded_name: string?): (boolean, string?)
	-- stylua: ignore start
	const ok, content = pcall(HttpService.JSONDecode, HttpService, json_string)
	if not ok or type(content) ~= "table" then return false, `Failed to decode JSON: {content}` end
	-- stylua: ignore end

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
		const old = StateConfig[id]
		const import: unknown = content[id]
		local new = default

		if type(import) == "table" and type(default) == "table" then
			const selected: { [string]: boolean? } = {}

			for key, value in import do
				if type(key) == "string" and value == true then
					selected[key] = true
				end
			end

			new = selected
		elseif
			type(import) == "number"
			and type(default) == "number"
			and import == import
			and import ~= math.huge
			and import ~= -math.huge
		then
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

const function LoadConfig(name: string): (boolean, string?)
	const valid, validation_error = validate_name(name)
	if not valid then
		return false, validation_error
	end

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
	ImportJSON = ImportJSON,
	LoadConfig = LoadConfig,
}
