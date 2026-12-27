local Transport = require("../src/integrations/webhook_transport")

local url = "https://discord.com/api/webhooks/123/fake_token-123"
assert(Transport.ValidateUrl(url))
assert(Transport.ValidateUrl("https://discordapp.com/api/v10/webhooks/123/abc"))

for _, invalid in ipairs({
	"",
	"http://discord.com/api/webhooks/123/abc",
	"https://discord.com.example/api/webhooks/123/abc",
	"https://discord.com@other.example/api/webhooks/123/abc",
	"https://discord.com/api/webhooks/123/",
	"https://discord.com/api/webhooks/abc/token",
	"https://discord.com/api/webhooks/123/abc?redirect=1",
}) do
	assert(not Transport.ValidateUrl(invalid), invalid)
end

local called = 0
local function request_ok(request)
	called = called + 1
	assert(request.Url == url)
	assert(request.Method == "POST")
	assert(request.Headers["Content-Type"] == "application/json")
	assert(request.Body == "{}")
	return { StatusCode = 204 }
end

assert(Transport.Send(request_ok, url, "{}"))
assert(called == 1)
assert(not Transport.Send(request_ok, "http://example.com", "{}"))
assert(called == 1)
assert(not Transport.Send(nil, url, "{}"))

local function request_error()
	error(url)
end

local ok, err = Transport.Send(request_error, url, "{}")
assert(not ok)
assert(not err:find("fake_token", 1, true))

for _, code in ipairs({ 400, 401, 404, 429, 500 }) do
	local success, message = Transport.Send(function()
		return { StatusCode = code, Body = url }
	end, url, "{}")
	assert(not success)
	assert(message == string.format("Discord returned HTTP %d.", code))
end

assert(not Transport.Send(function() return {} end, url, "{}"))
assert(not Transport.Send(function() return { StatusCode = 0 / 0 } end, url, "{}"))
assert(Transport.Send(function() return { StatusCode = "200" } end, url, "{}"))

print("Webhook transport tests passed")
