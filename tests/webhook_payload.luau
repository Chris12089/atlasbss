local serde = require("@lune/serde")
local Payload = require("../src/integrations/webhook_payload")
local Transport = require("../src/integrations/webhook_transport")

local data = {
	Player = "TestPlayer",
	Uptime = "01:23:45",
	Honey = "1.25B",
	Pollen = "500k",
	Capacity = "10M",
	Field = "Sunflower Field",
	Timestamp = "2026-12-27T12:00:00Z",
	Icon = "https://chris12089.github.io/atlas/icon.png",
	Test = false,
}

local payload = Payload.Build(data)
local body = serde.encode("json", payload)
local decoded = serde.decode("json", body)
assert(decoded.username == "Atlas BSS")
assert(decoded.avatar_url == data.Icon)
assert(decoded.content == nil)
assert(#decoded.embeds == 1)

local embed = decoded.embeds[1]
assert(embed.author.name == "Atlas BSS")
assert(embed.author.icon_url == data.Icon)
assert(embed.title == "Status Update")
assert(embed.description == "Atlas BSS is running.")
assert(embed.timestamp == data.Timestamp)
assert(embed.color == 0xE5A93B)

local fields = {}
for _, field in embed.fields do
	fields[field.name] = field.value
end
assert(fields.Player == data.Player)
assert(fields.Uptime == data.Uptime)
assert(fields.Honey == data.Honey)
assert(fields.Pollen == data.Pollen)
assert(fields.Capacity == data.Capacity)
assert(fields.Field == data.Field)

local url = "https://discord.com/api/webhooks/123/fake_token"
assert(Transport.Send(function(request)
	assert(request.Url == url)
	assert(request.Method == "POST")
	assert(request.Headers["Content-Type"] == "application/json")
	assert(serde.decode("json", request.Body).embeds[1].title == "Status Update")
	return { StatusCode = 204 }
end, url, body))

local test = Payload.Build({
	Player = data.Player,
	Uptime = "00:00:00",
	Timestamp = data.Timestamp,
	Icon = data.Icon,
	Test = true,
}).embeds[1]
assert(test.title == "Webhook Test")
assert(test.description == "This is a test notification.")
assert(#test.fields == 4)
assert(test.fields[3].value == "Unavailable")
assert(test.fields[4].value == "Unavailable")


assert(Payload.Completed(nil, { "Old" }) == nil)
assert(Payload.Completed({ "Old" }, { "Old" }) == nil)
assert(Payload.Completed({ "Old" }, { "Other", "New" }) == nil)
assert(Payload.Completed({ "Old" }, { "Old", "New" }) == "New")
assert(Payload.Completed({}, { "A", "B", "C", "D", "E", "F" }) == "A\nB\nC\nD\nE\n+1 more")
data.Extra = { { name = "Session Honey", value = "125M", inline = true } }
local extended = Payload.Build(data).embeds[1]
assert(extended.fields[7].value == "125M")
assert(extended.fields[7].name == "Session Honey")
print("Webhook payload tests passed")
