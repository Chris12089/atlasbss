const Utils = require("@s/library/utils")
const OnChange = require("@s/core/config").OnChange
const Websocket = require("@s/integrations/websocket")

OnChange("enable_websocket", Websocket)

OnChange("color", function(value)
	if type(value) == "string" then
		Utils.SetMainColor(Color3.fromHex(value))
	end
end)

return true
