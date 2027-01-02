const Types = require("@s/types")
const State = require("@s/state")

const EnabledTasks = require("@s/core/manager").EnabledTasks
const Anomaly = require("@s/listeners/state").Items.Anomaly
const ANOMALIES = require("@s/features/anomalies/list")

const HAZARDS: { Types.AnomalyHazards } = {
	require("@s/features/anomalies/beams"),
	require("@s/features/anomalies/brambles").Hazards,
}

--- What to dodge in the selected field, nil if its anomaly isn't active or shouldn't be played
return function(): Types.AnomalyHazards?
	for _, hazards in HAZARDS do
		const info = ANOMALIES[hazards.Name]
		if Anomaly[hazards.Name] and info.Field == State.FieldName and EnabledTasks[info.Task] then
			return hazards
		end
	end

	return nil
end
