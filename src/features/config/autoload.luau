const State = require("@s/state")
const Config = require("@s/core/config")

const Services = require("@s/services")
const Player = Services.LocalPlayer
const HttpService = Services.HttpService

const DEFAULT = "default"
const AUTOLOAD_PATH = "atlas/_autoload.json"
const BACKUP_PATH = "atlas/_autoload_backup.json"
const OWN_ID = tostring(Player.UserId)

-- stylua: ignore
if not isfile(`atlas/{DEFAULT}.json`) then
	const ok, err = Config.WriteConfig(DEFAULT, "{}")
	if not ok then warn(`Failed to create default config: {err}`) end
end

type AutoloadMap = { [string]: { string }? }

const function read_map(): (AutoloadMap?, string?)
	if not isfile(AUTOLOAD_PATH) then
		return {}, nil
	end

	const read_ok, raw = pcall(readfile, AUTOLOAD_PATH)
	if not read_ok then
		return nil, "Autoload profiles could not be read"
	end

	const ok, decoded = pcall(HttpService.JSONDecode, HttpService, raw)
	if not ok or type(decoded) ~= "table" then
		if pcall(writefile, BACKUP_PATH, raw) then
			return nil, `Autoload profiles are corrupted, copy saved to {BACKUP_PATH}`
		end
		return nil, "Autoload profiles could not be read"
	end

	const map: AutoloadMap = {}
	for key, entry in decoded do
		if type(key) == "string" and key ~= "" and type(entry) == "table" then
			const config, username = entry[1], entry[2]
			if type(config) == "string" and config ~= "" and type(username) == "string" and username ~= "" then
				map[key] = { config, username }
			end
		end
	end

	return map, nil
end

const function find_key(map: AutoloadMap, username: string): string?
	const lower_name = string.lower(username)
	for key, entry in map do
		if entry and string.lower(entry[2]) == lower_name then
			return key
		end
	end
	return nil
end

const function save_autoload_file(map: AutoloadMap): (boolean, string?)
	const ok, err = pcall(function()
		writefile(AUTOLOAD_PATH, HttpService:JSONEncode(map))
	end)

	return ok, if ok then nil else tostring(err)
end

local autoload_map: AutoloadMap = {}
local load_error: string?

do
	const map, read_err = read_map()
	autoload_map = map or {}
	load_error = read_err
end

const own_entry = autoload_map[OWN_ID]
const lower_own_name = string.lower(Player.Name)
const alias_keys: { string } = {}
local alias: { string }? = nil

for key, entry in autoload_map do
	if key ~= OWN_ID and entry and string.lower(entry[2]) == lower_own_name then
		table.insert(alias_keys, key)
		if not alias or key == Player.Name then
			alias = entry
		end
	end
end

if not own_entry or own_entry[2] ~= Player.Name or alias then
	const old = alias or own_entry

	autoload_map[OWN_ID] = {
		if old then old[1] else DEFAULT,
		Player.Name,
	}

	for _, key in alias_keys do
		autoload_map[key] = nil
	end

	if not load_error then
		-- stylua: ignore start
		const ok, err = save_autoload_file(autoload_map)
		if not ok then warn(`Failed to save autoload map: {err}`) end
		-- stylua: ignore end
	end
end

const function refresh()
	const map = read_map()
	if map then
		autoload_map = map
	end
end

const function save_autoload(map: AutoloadMap): (boolean, string?)
	const ok, err = save_autoload_file(map)
	if ok then
		autoload_map = map
	end
	return ok, err
end

const function selected_key(map: AutoloadMap): string?
	const profile = State.SelectedProfile
	if profile.UserId == OWN_ID then
		return OWN_ID
	end
	return find_key(map, profile.Username)
end

const function GetMap(): { string }
	refresh()

	const t = {}
	for _, data in autoload_map do
		table.insert(t, data[2])
	end
	return t
end

const function Add(username: string): (boolean, string?)
	if username == "" then
		return false, "Username cannot be empty"
	elseif string.lower(username) == string.lower(Player.Name) then
		return false, "Cannot add your own username"
	end

	const map, read_err = read_map()
	if not map then
		return false, read_err
	end

	if find_key(map, username) then
		return false, "Username already added"
	end

	const config = State.SelectedConfig
	map[username] = { config, username }

	const ok, err = save_autoload(map)
	if not ok then
		return false, err
	end

	State.SelectedProfile = {
		UserId = nil,
		Username = username,
		Autoload = config,
	}

	return true, nil
end

const function Delete(): (boolean, string?)
	const map, read_err = read_map()
	if not map then
		return false, read_err
	end

	const key = selected_key(map)
	if key == OWN_ID then
		return false, "Cannot delete your own autoload profile"
	end

	if key then
		map[key] = nil
		const ok, err = save_autoload(map)
		if not ok then
			return false, err
		end
	else
		autoload_map = map
	end

	const entry = autoload_map[OWN_ID]
	State.SelectedProfile = {
		UserId = OWN_ID,
		Username = Player.Name,
		Autoload = if entry then entry[1] else State.ActiveConfig,
	}

	return true, nil
end

const function Select(username: string): (boolean, string?)
	refresh()

	const key = find_key(autoload_map, username)
	const entry = if key then autoload_map[key] else nil
	if not entry then
		return false, `Autoload not found for {username}`
	end

	State.SelectedProfile = {
		UserId = key,
		Username = entry[2],
		Autoload = entry[1],
	}

	return true, nil
end

const function Set(): (boolean, string?)
	const map, read_err = read_map()
	if not map then
		return false, read_err
	end

	const profile = State.SelectedProfile
	const key = selected_key(map)
	if not key then
		return false, "Profile no longer exists"
	end

	const config = State.SelectedConfig
	map[key] = { config, profile.Username }

	const ok, err = save_autoload(map)
	if not ok then
		return false, err
	end

	profile.UserId = key
	profile.Autoload = config
	return true, nil
end

const function LoadPlayerConfig(load_config: (string) -> (boolean, string?)): string?
	-- stylua: ignore start
	const autoload = autoload_map[OWN_ID]
	if not autoload then return nil end
	-- stylua: ignore end

	const config = autoload[1]
	const ok, err = load_config(config)
	if ok then
		State.SelectedProfile.Autoload = config
		State.SelectedConfig = config
	else
		load_error = load_error or `Failed to load autoload config "{config}": {err}`
		const ok2, err2 = load_config(DEFAULT)

		if not ok2 then
			warn(`Failed to load default config: {err2}`)
		end
	end

	if load_error then
		Config.Set("autofarm", false, true)
	end

	return load_error
end

const function Redirect(name: string, replacement: string): (boolean, string?)
	const old_map, read_err = read_map()
	if not old_map then
		return false, read_err
	end
	autoload_map = old_map

	local updated: AutoloadMap?

	for index, entry in old_map do
		if entry and entry[1] == name then
			const map = updated or table.clone(old_map)
			map[index] = { replacement, entry[2] }
			updated = map
		end
	end

	if updated then
		if not isfile(`atlas/{replacement}.json`) then
			return false, "Cannot redirect to a missing config"
		end

		-- stylua: ignore start
		const ok, err = save_autoload(updated)
		if not ok then return false, err end
	end

	const selected = State.SelectedProfile
	const ok, err = pcall(delfile, `atlas/{name}.json`)

	if not ok and updated then
		const ok2, err2 = save_autoload(old_map)
		if not ok2 then
			if selected.Autoload == name then
				selected.Autoload = replacement
			end

			return false, `{err}\n{err2}`
		end
	elseif ok and updated and selected.Autoload == name then
		selected.Autoload = replacement
	end

	return ok, if ok then nil else `Failed to delete config file: {err}`
end

return {
	GetMap = GetMap,
	Add = Add,
	Delete = Delete,

	Select = Select,
	Set = Set,

	LoadPlayerConfig = LoadPlayerConfig,
	Redirect = Redirect,
}
