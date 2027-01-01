const function GetUrl(subdomain: string, t: string?): string
	if subdomain == "script.lua" then
		--todo update once 1.3 is no longer pre release
		return `loadstring(game:HttpGet("https://github.com/chris12089/atlasbss/releases/download/v1.3.0/script.luau"))()`
	elseif t == "dashboard" then
		return `https://gumtune.net/{subdomain}`
	elseif t == "dashboard_api" then
		return `https://api.gumtune.net/{subdomain}`
	elseif t == "dashboard_websocket" then
		return `wss://api.gumtune.net/websocket/{subdomain}`
	elseif t == "websocket" then
		return `ws://88.99.190.15:8080/{subdomain}`
	else
		return `https://chris12089.github.io/atlas/{subdomain}`
	end
end

const request_fn = request or http_request
const State = require("@s/state")

const function HttpRequest(data: { [string]: any }, message: string): (string?, number?)
	if not State.Active then
		return nil, nil
	end

	const ok, req = pcall(request_fn, data)
	if not ok or not req then
		const console = assert(State.Console)
		console.Error(message, req)
		return nil, nil
	end

	if not req.Success or (req.StatusCode ~= 200 and req.StatusCode ~= 204) then
		const console = assert(State.Console)
		console.Error(message, req.StatusCode)

		-- print body if not html
		const content_type: string? = if req.Headers then req.Headers["Content-Type"] else nil

		if not content_type or not content_type:find("text/html", 1, true) then
			warn(req.Body or req.StatusMessage)
		end

		return nil, req.StatusCode
	end

	return req.Body, req.StatusCode
end

return {
	GetUrl = GetUrl,
	Req = HttpRequest,
}
