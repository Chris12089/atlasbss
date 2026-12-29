const OnChange = require("@s/core/config").OnChange
const BeequipsToggle = require("@s/listeners/functions/beequips")
const WaxPredictorToggle = require("@s/listeners/functions/wax_predictor")

OnChange("bq_real_pot", BeequipsToggle)
OnChange("bq_wax_predictor", WaxPredictorToggle)

return true
