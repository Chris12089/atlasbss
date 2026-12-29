const PLACE_ID = 1537690962
const MAX_TRIES = 3
const NO_PERMISSION = 524

-- not saved in the config, everyone with the link can join the private server
const LINK_PATH = "atlas/_private_server.txt"

-- Failing to join closes the current game and stays at an error, only queued scripts still run there.
-- Tries again and then joins a public server
const WATCHER = [[
local source, tries, no_permission, place, link = %q, %d, %d, %d, %q
local gui = game:GetService("GuiService")

for _ = 1, 120 do
	task.wait(1)
	if game:IsLoaded() then return end

	local ok, code = pcall(function() return gui:GetErrorCode().Value end)
	if ok and code >= 512 and code < 768 then
		task.wait(5)
		local params = { placeId = place }

		if tries > 1 and code ~= no_permission then
			params.linkCode = link
			queue_on_teleport(source:format(source, tries - 1, no_permission, place, link))
		end

		setthreadidentity(8)
		game:GetService("ExperienceService"):LaunchExperience(params)
		return
	end
end
]]

type ExperienceService = {
	LaunchExperience: (self: ExperienceService, params: { [string]: string | number }) -> (),
}

--- Returns the link code, or why there is none
const function ParseLink(text: string): (string?, string?)
	const code = text:match("[?&]privateServerLinkCode=([%w_%-]+)")
		or text:match("[?&]linkCode=([%w_%-]+)")
		or text:match("^%s*(%d+)%s*$")

	if code then
		return code, nil
	elseif text:find("share") and text:find("code=") then
		return nil, "Open this link in a browser first and copy the address that has privateServerLinkCode in it"
	end
	return nil, "The link needs to have privateServerLinkCode in it"
end

const function GetLink(): string
	const ok, link = pcall(function()
		return if isfile(LINK_PATH) then readfile(LINK_PATH) else ""
	end)
	return if ok then link else ""
end

--- An empty link removes the saved one
const function SetLink(text: string): (boolean, string?)
	const link = text:match("^%s*(.-)%s*$") or ""

	if link ~= "" then
		const code, reason = ParseLink(link)
		if not code then
			return false, reason
		end
	end

	const ok, err = pcall(function()
		-- stylua: ignore
		if not isfolder("atlas") then makefolder("atlas") end
		writefile(LINK_PATH, link)
	end)
	return ok, if ok then nil else tostring(err)
end

--- Joins inside of the running client, opening the link would restart Roblox
const function Join(): (boolean, string?)
	const code, reason = ParseLink(GetLink())
	if not code then
		return false, reason
	end

	-- a new thread, so the identity of the caller doesn't change
	local ok, err = false, nil :: string?
	task.spawn(function()
		ok, err = pcall(function()
			setthreadidentity(8)
			const service = (game :: any):GetService("ExperienceService") :: ExperienceService
			service:LaunchExperience({ placeId = PLACE_ID, linkCode = code })
		end)
	end)

	if not ok then
		return false, `Your executor can't join private servers: {err}`
	end

	pcall(function()
		queue_on_teleport(WATCHER:format(WATCHER, MAX_TRIES, NO_PERMISSION, PLACE_ID, code))
	end)
	return true, nil
end

return {
	ParseLink = ParseLink,
	GetLink = GetLink,
	SetLink = SetLink,
	Join = Join,
}
