const State = require("@s/state")
const Config = require("@s/core/config")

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
local autoload_map: AutoloadMap = {}
local autoload_read_error: string?

if isfile(AUTOLOAD_PATH) then
	const ok, map = pcall(function()
		const raw = readfile(AUTOLOAD_PATH)
		if not raw:match("^%s*{") then
			error("Expected a JSON object")
		end
		return HttpService:JSONDecode(raw)
	end)

	if ok and type(map) == "table" then
		for key, entry in map do
			if type(key) == "string" and key ~= "" and type(entry) == "table" then
				const config, username = entry[1], entry[2]
				if type(config) == "string" and config ~= "" and type(username) == "string" and username ~= "" then
					autoload_map[key] = { config, username }
					continue
				end
			end

			autoload_read_error = "Invalid autoload profile; existing file preserved"
			break
		end
	else
		autoload_read_error = "Could not read autoload profiles; existing file preserved"
	end

	if autoload_read_error then
		table.clear(autoload_map)
		warn(autoload_read_error)
	end
end

const function GetReadError(): string?
	return autoload_read_error
end

const own_entry = autoload_map[OWN_ID]
const alias = autoload_map[Player.Name]

const function save_autoload_file(map: AutoloadMap): (boolean, string?)
	if autoload_read_error then
		return false, autoload_read_error
	end

	const ok, err = pcall(function()
		writefile(AUTOLOAD_PATH, HttpService:JSONEncode(map))
	end)

	return ok, if ok then nil else tostring(err)
end

if not autoload_read_error and (not own_entry or own_entry[2] ~= Player.Name or alias) then
	const old = own_entry or alias

	autoload_map[OWN_ID] = {
		if old then old[1] else DEFAULT,
		Player.Name,
	}

	if alias then
		autoload_map[Player.Name] = nil
	end

	-- stylua: ignore start
	const ok, err = save_autoload_file(autoload_map)
	if not ok then warn(`Failed to save autoload map: {err}`) end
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
	const map = table.clone(autoload_map)
	map[index] = entry
	return save_autoload(map)
end

const function Add(username: string): (boolean, string?)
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

const function Redirect(name: string, replacement: string): (boolean, string?, boolean?)
	if autoload_read_error then
		return false, autoload_read_error
	end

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
	const path = `atlas/{name}.json`
	const ok, err = pcall(delfile, path)

	if not ok then
		const checked, original_exists = pcall(isfile, path)
		if not checked or not original_exists then
			if updated and selected.Autoload == name then
				selected.Autoload = replacement
			end
			return false, "Could not verify original config after failed deletion"
		end

		if updated then
			const ok2, err2 = save_autoload(old_map)
			if not ok2 then
				if selected.Autoload == name then
					selected.Autoload = replacement
				end

				return false, `{err}\n{err2}`
			end
		end

		-- A pre-existing reference to the destination prevents cleanup of its
		-- recovery copy, even when the remaining changes were rolled back.
		for _, entry in old_map do
			if entry and entry[1] == replacement then
				return false, `Failed to delete config file: {err}`
			end
		end

		return false, `Failed to delete config file: {err}`, true
	end

	if updated and selected.Autoload == name then
		selected.Autoload = replacement
	end

	return true, nil
end

return {
	GetMap = GetMap,
	GetReadError = GetReadError,
	Add = Add,
	Delete = Delete,

	Select = Select,
	Set = Set,

	LoadPlayerConfig = LoadPlayerConfig,
	Redirect = Redirect,
}
