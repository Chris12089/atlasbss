const OnChange = require("@s/core/config").OnChange
const BeequipsToggle = require("@s/listeners/functions/beequips")
const WaxPredictorToggle = require("@s/listeners/functions/wax_predictor")

OnChange("bq_real_pot", BeequipsToggle)
OnChange("bq_wax_predictor", WaxPredictorToggle)

const WindShrine = require("@s/features/wind_shrine")

OnChange("windshrine_check_favour", WindShrine.CheckFavour)

return true
