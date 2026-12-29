const OnChange = require("@s/core/config").OnChange
const WindShrine = require("@s/features/wind_shrine")
const Hive = require("@s/features/hive")

OnChange("windshrine_check_favour", WindShrine.CheckFavour)
OnChange("hive_refresh_honey", Hive.UpdateLabel)

return true
