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

const function decode_object(raw: string, legacy_file: boolean?): ({ [string]: unknown }?, string?)
	if not raw:match("^%s*{") then
		-- Older versions may have serialized an empty profile as [].
		-- Only accept that legacy representation from an existing file,
		-- not pasted JSON that could unintentionally reset a profile.
		if legacy_file and raw:match("^%s*%[%s*%]%s*$") then
			return {}, nil
		end
		return nil, "Expected a JSON object"
	end

	const ok, content = pcall(HttpService.JSONDecode, HttpService, raw)
	if not ok or type(content) ~= "table" then
		return nil, "Failed to decode config JSON"
	end

	for key in content do
		if type(key) ~= "string" then
			return nil, "Expected string config keys"
		end
	end

	return content, nil
end

const function copy_config(name: string, new_name: string): (boolean, string?, string?)
	local raw, err = read_config(name, name == State.ActiveConfig)

	if raw == nil then
		return false, err
	end

	const content, decode_err = decode_object(raw, true)
	if not content then
		return false, decode_err
	end

	-- Do not duplicate credentials from profiles created by older versions.
	local sanitized = not raw:match("^%s*{")
	for id in content do
		if Config.IsPrivate(id) then
			content[id] = nil
			sanitized = true
		end
	end

	if sanitized then
		if next(content) == nil then
			raw = "{}"
		else
			const ok, encoded = pcall(HttpService.JSONEncode, HttpService, content)
			if not ok then
				return false, "Failed to encode config without private values"
			end
			raw = encoded
		end
	end

	const ok, write_err = WriteConfig(new_name, raw)
	return ok, write_err, if ok then raw else nil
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

	const read_err = Autoload.GetReadError()
	if read_err then return false, read_err end

	const ok2, err2, copied = copy_config(old_name, new_name)
	if not ok2 then return false, err2 end

	const ok3, err3, rolled_back = Autoload.Redirect(old_name, new_name)
	if not ok3 then
		-- Remove the new copy only when the original and its references are
		-- confirmed intact and the new file still contains our own copy.
		if rolled_back and copied then
			const read_ok, current = pcall(readfile, `atlas/{new_name}.json`)
			if read_ok and current == copied then
				const removed = pcall(delfile, `atlas/{new_name}.json`)
				if removed then return false, err3 end
			end
		end

		return false, `{err3 or "Rename failed"}; new config retained for recovery`
	end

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

--- Replaces loaded config when pasting json into textbox.
--- If called from LoadConfig then old config is already saved.
const function ImportJSON(json_string: string, loaded_name: string?): (boolean, string?)
	-- stylua: ignore start
	const content, err = decode_object(json_string, loaded_name ~= nil)
	if not content then return false, err end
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
		if Config.IsPrivate(id) then
			continue
		end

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
	ImportJSON = ImportJSON,
	LoadConfig = LoadConfig,
}
