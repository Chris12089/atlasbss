const OnChange = require("@s/core/config").OnChange
const BeequipsToggle = require("@s/listeners/hooks/beequips")
const WaxPredictorToggle = require("@s/listeners/hooks/wax_predictor")

OnChange("bq_real_pot", BeequipsToggle)
OnChange("bq_wax_predictor", WaxPredictorToggle)

return nil
