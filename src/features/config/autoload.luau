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
local autoload_map: AutoloadMap = {}
local load_error: string?

const function read_map(): AutoloadMap?
	if not isfile(AUTOLOAD_PATH) then
		return nil
	end

	const result: AutoloadMap = {}
	const read_ok, raw = pcall(readfile, AUTOLOAD_PATH)
	const ok, map = pcall(HttpService.JSONDecode, HttpService, raw)

	if ok and type(map) == "table" then
		for key, entry in map do
			if type(key) == "string" and key ~= "" and type(entry) == "table" then
				const config, username = entry[1], entry[2]
				if type(config) == "string" and config ~= "" and type(username) == "string" and username ~= "" then
					result[key] = { config, username }
				end
			end
		end

		return result
	end

	load_error = "Autoload profiles could not be read"
	if read_ok and pcall(writefile, BACKUP_PATH, raw) then
		load_error = `Autoload profiles are corrupted, copy saved to {BACKUP_PATH}`
	end

	return nil
end

--other accounts use the same file, so what was read earlier may be outdated
const function refresh()
	autoload_map = read_map() or autoload_map
end

const function find_key(username: string): string?
	const lower = username:lower()
	for key, entry in autoload_map do
		if key ~= OWN_ID and entry and entry[2]:lower() == lower then
			return key
		end
	end

	return nil
end

refresh()

const own_entry = autoload_map[OWN_ID]
const alias_key = find_key(Player.Name)
const alias = if alias_key then autoload_map[alias_key] else nil

const function save_autoload_file(map: AutoloadMap): (boolean, string?)
	const ok, err = pcall(function()
		writefile(AUTOLOAD_PATH, HttpService:JSONEncode(map))
	end)

	return ok, if ok then nil else tostring(err)
end

if not own_entry or own_entry[2] ~= Player.Name or alias then
	--an added profile is the newer choice
	const old: { string }? = if alias then alias else own_entry

	autoload_map[OWN_ID] = {
		if old then old[1] else DEFAULT,
		Player.Name,
	}

	if alias_key then
		autoload_map[alias_key] = nil
	end

	if not load_error then
		-- stylua: ignore start
		const ok, err = save_autoload_file(autoload_map)
		if not ok then warn(`Failed to save autoload map: {err}`) end
	end
end

const function GetMap(): { string }
	const t = {}
	for _, data in autoload_map do
		table.insert(t, data[2])
	end
	return t
end

const function save_autoload(map: AutoloadMap): (boolean, string?)
	const ok, err = save_autoload_file(map)
	if ok then
		autoload_map = map
	end
	return ok, err
end

const function set_autoload_entry(index: string, entry: { string }?): (boolean, string?)
	refresh()
	const map = table.clone(autoload_map)
	map[index] = entry
	return save_autoload(map)
end

const function Add(username: string): (boolean, string?)
	if username == "" then
		return false, "Username cannot be empty"
	elseif username:lower() == Player.Name:lower() then
		return false, "Cannot add your own username"
	elseif find_key(username) then
		return false, "Username already added"
	end

	-- stylua: ignore start
	const config = State.SelectedConfig
	const ok, err = set_autoload_entry(username, { config, username })
	if not ok then return false, err end
	-- stylua: ignore end

	State.SelectedProfile = {
		UserId = nil,
		Username = username,
		Autoload = config,
	}

	return true, nil
end

const function Delete(): (boolean, string?)
	const selected_profile = State.SelectedProfile
	const index = selected_profile.UserId or selected_profile.Username

	if index == OWN_ID then
		return false, "Cannot delete your own autoload profile"
	end

	-- stylua: ignore start
	const ok, err = set_autoload_entry(index, nil)
	if not ok then return false, err end
	-- stylua: ignore end

	const own_entry = autoload_map[OWN_ID]
	State.SelectedProfile = {
		UserId = OWN_ID,
		Username = Player.Name,
		Autoload = if own_entry then own_entry[1] else State.ActiveConfig,
	}

	return true, nil
end

const function Select(username: string): (boolean, string?)
	for user_id, data in autoload_map do
		if data[2] == username then
			State.SelectedProfile = {
				UserId = user_id,
				Username = username,
				Autoload = data[1],
			}
			return true, nil
		end
	end

	return false, `Autoload not found for {username}`
end

const function Set(): (boolean, string?)
	const config = State.SelectedConfig
	const selected_profile = State.SelectedProfile
	const index = selected_profile.UserId or selected_profile.Username

	-- stylua: ignore start
	const ok, err = set_autoload_entry(index, { config, selected_profile.Username })
	if not ok then return false, err end
	-- stylua: ignore end

	selected_profile.Autoload = config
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
	refresh()
	const old_map = autoload_map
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
