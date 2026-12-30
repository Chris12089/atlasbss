const OnChange = require("@s/core/config").OnChange
const WindShrine = require("@s/features/wind_shrine")

OnChange("windshrine_check_favour", WindShrine.CheckFavour)

return true
