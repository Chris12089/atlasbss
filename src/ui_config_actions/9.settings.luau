const Utils = require("@s/library/utils")
const OnChange = require("@s/core/config").OnChange
const Websocket = require("@s/integrations/websocket")

OnChange("enable_websocket", function(value)
	if type(value) == "boolean" then
		Websocket(value)
	end
end)

OnChange("color", function(value)
	if type(value) == "string" then
		Utils.SetMainColor(Color3.fromHex(value))
	end
end)

return true
