const Listeners = require("@s/core/listeners")
const Tasks = require("@s/core/tasks")

const Services = require("@s/services")
const Player = Services.LocalPlayer
const GuiService = Services.GuiService
const TeleportService = Services.TeleportService :: any
const HttpService = Services.HttpService

const Config = require("@s/core/config")
const StateConfig = Config.State
const State = require("@s/state")

const MAX_DELAY = 60
-- private server attempts before the public fallback (when it is enabled)
const MAX_PRIVATE_TRIES = 3
-- a longer gap means the rejoin episode is over, so the attempt counter resets
const EPISODE_WINDOW = 120
const DEFAULT_URL = "https://github.com/Chris12089/atlasbss/releases/download/v1.3.0/script.luau"

-- not saved in the config, importing the config of someone else must not be able to run their script
const URL_PATH = "atlas/_rejoin_url.txt"

-- remembers the VIP server to rejoin, also not saved in the config
const VIP_PATH = "atlas/_rejoin_vip.txt"

-- counts rejoin attempts across teleports, each of which starts a fresh script
const TRIES_PATH = "atlas/_rejoin_tries.txt"

-- does nothing if Atlas was already started by the autoexec folder
const LOADER = [[
for _ = 1, 5 do
	local ok, code = pcall(function() return game:HttpGet(%q) end)
	if _G.atlas or _G.loading then return end

	local run = ok and loadstring(code)
	if run then return run() end
	task.wait(5)
end
]]

-- https://create.roblox.com/docs/reference/engine/enums/ConnectionError
const IGNORED: { [number]: boolean? } = {
	[264] = true, -- joined with the same account on another device
	[268] = true, -- kicked for unexpected client behavior
	[273] = true, -- joined with the same account on another device
}

const function is_disconnected(): boolean
	const ok, code = pcall(function()
		return (GuiService :: any):GetErrorCode().Value
	end)

	-- 256 to 511 are disconnects, the other ones can happen while still being in the game
	return ok and code >= 256 and code < 512 and not IGNORED[code]
end

--- Old format private server link: `https://www.roblox.com/games/{placeId}/{slug}?privateServerLinkCode={code}`
--- Share links (`roblox.com/share?code=...`) can't be resolved from in-game
const function parse_link(link: string): (number?, string?, boolean)
	const place_id = tonumber(link:match("roblox%.com/games/(%d+)"))
	const code = link:match("[?&]privateServerLinkCode=([^&%s]+)")
	const is_share = link:find("roblox%.com/share") ~= nil or link:find("share%-links") ~= nil

	if not (place_id and code) then
		return nil, nil, is_share
	end
	return place_id, code, is_share
end

--- Remembers the VIP server the player is in so it can be rejoined
const function capture_vip(): boolean
	const ok = pcall(function()
		const vip_id = game.PrivateServerId
		if vip_id == nil or vip_id == "" then
			return
		end

		const data = HttpService:JSONEncode({
			PlaceId = game.PlaceId,
			VipId = vip_id,
		})

		-- skip rewriting when respawning in the same server
		const existing = if isfile(VIP_PATH) then readfile(VIP_PATH) else ""
		if existing ~= data then
			writefile(VIP_PATH, data)
		end
	end)
	return ok
end

const function load_vip(): (number?, string?)
	const ok, decoded = pcall(function()
		if not isfile(VIP_PATH) then
			return nil
		end
		return HttpService:JSONDecode(readfile(VIP_PATH))
	end)

	if not ok or type(decoded) ~= "table" then
		return nil, nil
	end

	const place_id = tonumber(decoded.PlaceId)
	const vip_id = if type(decoded.VipId) == "string" and decoded.VipId ~= "" then decoded.VipId else nil

	if not (place_id and vip_id) then
		return nil, nil
	end
	return place_id, vip_id
end

--- Counts the rejoin attempts of the current episode.
--- Teleporting starts a new script instance, so the count lives on disk;
--- a gap longer than EPISODE_WINDOW means the episode is over and the
--- counter simply starts over.
const function bump_tries(): number
	const now = os.time()
	const ok, decoded = pcall(function()
		if not isfile(TRIES_PATH) then
			return nil
		end
		return HttpService:JSONDecode(readfile(TRIES_PATH))
	end)

	local tries = 1
	if ok and type(decoded) == "table" then
		const last = tonumber(decoded.Last)
		if last and now - last <= EPISODE_WINDOW then
			tries = (tonumber(decoded.Tries) or 0) + 1
		end
	end

	pcall(function()
		writefile(TRIES_PATH, HttpService:JSONEncode({ Tries = tries, Last = now }))
	end)
	return tries
end

const function GetUrl(): string
	const ok, url = pcall(function()
		return if isfile(URL_PATH) then readfile(URL_PATH) else ""
	end)
	return if ok then url else ""
end

--- Also accepts a full `loadstring(game:HttpGet("url"))()` line
const function SetUrl(value: string): (boolean, string?)
	const url = value:match("https?://[^%s\"']+")
	if not url and value:find("%S") then
		return false, "The script URL must start with https://"
	end

	const ok, err = pcall(writefile, URL_PATH, url or "")
	return ok, if ok then nil else tostring(err)
end

const function queue_script()
	const queue = queue_on_teleport or queueonteleport
	if queue then
		const url = GetUrl()
		queue(LOADER:format(if url ~= "" then url else DEFAULT_URL))
	end
end

--- Rejoins the player, in order of specificity:
--- 1. the configured private server link, only when it can actually be resolved
--- 2. the last VIP server the player was in
--- 3. the game they were just playing
--- With the public fallback enabled, attempts beyond MAX_PRIVATE_TRIES go
--- straight to a public server instead of retrying the private one.
const function teleport(tries: number): boolean
	if StateConfig.rejoin_public_fallback == true and tries > MAX_PRIVATE_TRIES then
		-- warn once, on the first fallback attempt
		if tries == MAX_PRIVATE_TRIES + 1 then
			const notify = State.Notify
			if notify then
				notify("Auto Rejoin", "Could not rejoin the private server, joining a public one instead.", { Type = "warning" })
			end
		end

		const ok = pcall(function()
			TeleportService:TeleportCancel()
			TeleportService:Teleport(game.PlaceId, Player)
		end)
		return ok
	end

	const link = if type(StateConfig.rejoin_server_link) == "string" then StateConfig.rejoin_server_link else ""

	if link ~= "" then
		const place_id, code = parse_link(link)
		if place_id and code then
			-- a specific server was requested, so don't fall through when it fails
			const ok = pcall(function()
				TeleportService:TeleportCancel()
				TeleportService:TeleportToPrivateServer(place_id, code, { Player })
			end)
			return ok
		end
	end

	const vip_place, vip_id = load_vip()
	if vip_place and vip_id then
		const ok = pcall(function()
			TeleportService:TeleportCancel()
			const options = Instance.new("TeleportOptions")
			options.VipServerId = vip_id
			TeleportService:TeleportAsync(vip_place, { Player }, options)
		end)
		if ok then
			return true
		end
	end

	const ok = pcall(function()
		TeleportService:TeleportCancel()
		TeleportService:Teleport(game.PlaceId, Player)
	end)
	return ok
end

const function rejoin()
	-- only once, every queued script runs after the teleport
	pcall(queue_script)

	-- tell the player their private server link can't be used
	const link = if type(StateConfig.rejoin_server_link) == "string" then StateConfig.rejoin_server_link else ""
	if link ~= "" then
		const place_id, code, is_share = parse_link(link)
		if not (place_id and code) then
			const notify = State.Notify
			if notify then
				local message
				if is_share then
					message = "Share links can't be resolved in-game. Rejoining the last server instead."
				else
					message = "That private server link could not be parsed. Rejoining the last server instead."
				end
				notify("Auto Rejoin", message, { Type = "warning" })
			end
		end
	end

	local delay = 5

	while true do
		task.wait(delay)
		delay = math.min(delay * 2, MAX_DELAY)

		pcall(teleport(bump_tries()))
	end
end

const function check()
	if is_disconnected() and not Tasks.Get("rejoin") then
		Tasks.Add("rejoin", rejoin)
	end
end

const function Toggle(enabled: boolean)
	if enabled then
		capture_vip()
		Listeners.Add("rejoin", GuiService.ErrorMessageChanged:Connect(check))
		Listeners.Add("rejoin_vip", Player.CharacterAdded:Connect(capture_vip))
		check()
	else
		Listeners.Disconnect("rejoin")
		Listeners.Disconnect("rejoin_vip")
		Tasks.Cancel("rejoin")
	end
end

return {
	GetUrl = GetUrl,
	SetUrl = SetUrl,
	Toggle = Toggle,
}
