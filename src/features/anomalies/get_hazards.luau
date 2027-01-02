const Types = require("@s/types")
const State = require("@s/state")

const EnabledTasks = require("@s/core/manager").EnabledTasks
const Items = require("@s/listeners/state").Items

const HAZARDS: { read [string]: Types.AnomalyHazards? } = {
	["Sunflower Field"] = require("@s/features/anomalies/beams"),
	["Rose Field"] = require("@s/features/anomalies/brambles").Hazards,
}

--- What to dodge in the selected field, nil if its anomaly isn't active or shouldn't be played
return function(): Types.AnomalyHazards?
	const field = State.FieldName
	const hazards = if field then HAZARDS[field] else nil
	return if hazards and Items.Anomaly[hazards.Name] and EnabledTasks[hazards.Task] then hazards else nil
end
