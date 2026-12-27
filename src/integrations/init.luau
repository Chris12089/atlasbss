const function GetUrl(subdomain: string, t: string?): string
	if subdomain == "rewrite.lua" or subdomain == "hivehub.lua" then
		return `https://raw.githubusercontent.com/Chris12089/atlasbss/main/{subdomain}`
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

const function log_error(message: string, detail: unknown)
	const console = State.Console
	if console then
		console.Error(message, detail)
	else
		warn(message, detail)
	end
end

const function content_type(headers: { [string]: any }?): string?
	if type(headers) ~= "table" then
		return nil
	end

	for name, value in headers do
		if type(name) == "string" and string.lower(name) == "content-type" and type(value) == "string" then
			return string.lower(value)
		end
	end

	return nil
end

const function HttpRequest(data: { [string]: any }, message: string): (string?, number?)
	if not State.Active then
		return nil, nil
	end

	if type(request_fn) ~= "function" then
		log_error(message, "HTTP request API is unavailable")
		return nil, nil
	end

	const ok, req = pcall(request_fn, data)
	if not ok or type(req) ~= "table" then
		log_error(message, req)
		return nil, nil
	end

	const status = req.StatusCode
	if req.Success == false or type(status) ~= "number" or status < 200 or status >= 300 then
		log_error(message, status or req.StatusMessage)

		-- print body if not html
		const header = content_type(req.Headers)
		const detail = req.Body or req.StatusMessage
		if detail and (not header or not header:find("text/html", 1, true)) then
			warn(detail)
		end

		return nil, nil
	end

	return req.Body, status
end

return {
	GetUrl = GetUrl,
	Req = HttpRequest,
}
