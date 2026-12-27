const State = require("@s/state")
const Config = require("@s/core/config")
const Store = require("@s/utils/autoload_store")

const Services = require("@s/services")
const Player = Services.LocalPlayer
const HttpService = Services.HttpService

const DEFAULT = "default"
const AUTOLOAD_PATH = "atlas/_autoload.json"
const OWN_ID = tostring(Player.UserId)

-- stylua: ignore
if not isfile(`atlas/{DEFAULT}.json`) then
	const ok, err = Config.WriteConfig(DEFAULT, "{}")
	if not ok then warn(`Failed to create default config: {err}`) end
end

type AutoloadMap = { [string]: { string }? }
const function read_autoload_file(): (AutoloadMap?, string?)
	return Store.Read(isfile, readfile, function(raw)
		return HttpService:JSONDecode(raw)
	end, AUTOLOAD_PATH)
end

const initial_map, initial_error = read_autoload_file()
local autoload_map: AutoloadMap = initial_map or {}

const function refresh_autoload(): (boolean, string?)
	const latest, err = read_autoload_file()
	if not latest then
		return false, err
	end

	autoload_map = latest
	return true, nil
end

const function save_autoload_file(map: AutoloadMap): (boolean, string?)
	const ok, err = pcall(function()
		writefile(AUTOLOAD_PATH, HttpService:JSONEncode(map))
	end)

	return ok, if ok then nil else tostring(err)
end

const function update_autoload(edit: (AutoloadMap) -> ()): (boolean, string?)
	const ok, err, map = Store.Update(read_autoload_file, save_autoload_file, edit)
	if map then
		autoload_map = map
	end
	return ok, err
end

const function initialize_profile()
	if not initial_map then
		warn(initial_error or "Failed to load autoload file")
		return
	end

	const own_entry = autoload_map[OWN_ID]
	const alias = if Player.Name ~= OWN_ID then autoload_map[Player.Name] else nil

	if own_entry and own_entry[2] == Player.Name and not alias then
		return
	end

	const old = own_entry or alias
	const personal = `profile-{OWN_ID}`

	if not old and not isfile(`atlas/{personal}.json`) then
		const ok, err = Config.WriteConfig(personal, "{}")
		if not ok then
			warn(`Failed to create profile config: {err}`)
			return
		end
	end

	const ok, err = update_autoload(function(map)
		const previous = map[OWN_ID] or map[Player.Name]
		map[OWN_ID] = { if previous then previous[1] else personal, Player.Name }
		if Player.Name ~= OWN_ID then
			map[Player.Name] = nil
		end
	end)

	if not ok then
		warn(`Failed to save autoload map: {err}`)
	end
end

initialize_profile()

const function GetMap(): { string }
	refresh_autoload()
	const t = {}
	for _, data in autoload_map do
		table.insert(t, data[2])
	end
	table.sort(t)
	return t
end

const function set_autoload_entry(index: string, entry: { string }?): (boolean, string?)
	return update_autoload(function(map)
		map[index] = entry
	end)
end

const function Add(username: string): (boolean, string?)
	const refreshed, refresh_error = refresh_autoload()
	if not refreshed then
		return false, refresh_error
	end

	if username == "" then
		return false, "Username cannot be empty"
	elseif username == Player.Name then
		return false, "Cannot add your own username"
	elseif autoload_map[username] then
		return false, "Username already added"
	else
		for _, data in autoload_map do
			if data[2] == username then
				return false, "Username already added"
			end
		end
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
	const refreshed, refresh_error = refresh_autoload()
	if not refreshed then
		return false, refresh_error
	end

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

const function LoadPlayerConfig(load_config: (string) -> (boolean, string?))
	refresh_autoload()
	-- stylua: ignore start
	const autoload = autoload_map[OWN_ID]
	if not autoload then return end
	-- stylua: ignore end

	const config = autoload[1]
	const ok, err = load_config(config)
	if ok then
		State.SelectedProfile.Autoload = config
		State.SelectedConfig = config
		return
	else
		warn(`Failed to load autoload config: {err}`)
	end

	-- stylua: ignore start
	const ok2, err2 = load_config(DEFAULT)
	if not ok2 then warn(`Failed to load default config: {err2}`) end
end

const function Redirect(name: string, replacement: string): (boolean, string?)
	if not isfile(`atlas/{replacement}.json`) then
		return false, "Cannot redirect to a missing config"
	end

	const previous: AutoloadMap = {}
	const saved, save_error = update_autoload(function(map)
		for index, entry in map do
			if entry and entry[1] == name then
				previous[index] = entry
				map[index] = { replacement, entry[2] }
			end
		end
	end)
	if not saved then
		return false, save_error
	end

	const selected = State.SelectedProfile
	const ok, err = pcall(delfile, `atlas/{name}.json`)

	if not ok and next(previous) then
		const restored, restore_error = update_autoload(function(map)
			for index, entry in previous do
				const current = map[index]
				if entry and current and current[1] == replacement and current[2] == entry[2] then
					map[index] = entry
				end
			end
		end)
		if not restored then
			if selected.Autoload == name then
				selected.Autoload = replacement
			end
			return false, `{err}\n{restore_error}`
		end
	elseif ok and selected.Autoload == name then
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
