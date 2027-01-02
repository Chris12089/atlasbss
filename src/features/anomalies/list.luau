const Types = require("@s/types")
const State = require("@s/state")

const EnabledTasks = require("@s/core/manager").EnabledTasks
const Anomaly = require("@s/listeners/state").Items.Anomaly

const Beams = require("@s/features/anomalies/beams")
const Brambles = require("@s/features/anomalies/brambles")

export type AnomalyInfo = {
	read Task: Types.TaskName,
	read Field: string,
	read Hazards: Types.AnomalyHazards?,
}

const ANOMALIES: { read [Types.AnomalyName]: AnomalyInfo } = {
	SunflowerBeamsAnomaly = { Task = "sunflower_beams", Field = "Sunflower Field", Hazards = Beams },
	BrambleAnomaly = { Task = "brambles", Field = "Rose Field", Hazards = Brambles.Hazards },
	BambooMinigame = { Task = "bamboo_shoots", Field = "Bamboo Field" },
}

const function GetHazards(): Types.AnomalyHazards?
	for name in Anomaly do
		const info = ANOMALIES[name]

		if info.Field == State.FieldName and EnabledTasks[info.Task] then
			return info.Hazards
		end
	end

	return nil
end

return {
	Anomalies = ANOMALIES,
	GetHazards = GetHazards,
}
