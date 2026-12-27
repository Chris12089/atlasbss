local allowed_hosts = {
	["discord.com"] = true,
	["discordapp.com"] = true,
	["canary.discord.com"] = true,
	["ptb.discord.com"] = true,
}

local function ValidateUrl(url)
	if type(url) ~= "string" then
		return false
	end

	local host, path = url:match("^https://([^/]+)(/.*)$")
	if not host or not allowed_hosts[host] then
		return false
	end

	return path:match("^/api/webhooks/%d+/[%w_-]+$") ~= nil
		or path:match("^/api/v%d+/webhooks/%d+/[%w_-]+$") ~= nil
end

local function Send(request_fn, url, body)
	if not ValidateUrl(url) then
		return false, "Enter a valid Discord webhook URL."
	end

	if type(request_fn) ~= "function" then
		return false, "HTTP requests are unavailable."
	end

	local ok, response = pcall(request_fn, {
		Url = url,
		Method = "POST",
		Headers = { ["Content-Type"] = "application/json" },
		Body = body,
	})

	if not ok or type(response) ~= "table" then
		return false, "Webhook request failed."
	end

	local raw_status = response.StatusCode
	local status
	if type(raw_status) == "number" or type(raw_status) == "string" then
		status = tonumber(raw_status)
	end
	if not status or status ~= math.floor(status) or status < 100 or status > 599 then
		return false, "Webhook returned an invalid response."
	end

	if status >= 200 and status < 300 then
		return true, nil
	end

	return false, string.format("Discord returned HTTP %d.", status)
end

return {
	ValidateUrl = ValidateUrl,
	Send = Send,
}
