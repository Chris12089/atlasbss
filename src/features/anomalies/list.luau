const Types = require("@s/types")

export type AnomalyInfo = {
	read Task: Types.TaskName,
	read Field: string,
}

--- By name of their folder in workspace.Happenings
const ANOMALIES: { read [Types.AnomalyName]: AnomalyInfo } = {
	SunflowerBeamsAnomaly = { Task = "sunflower_beams", Field = "Sunflower Field" },
	BrambleAnomaly = { Task = "brambles", Field = "Rose Field" },
	BambooMinigame = { Task = "bamboo_shoots", Field = "Bamboo Field" },
}
return ANOMALIES
