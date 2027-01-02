const Types = require("@s/types")

export type AnomalyName = "SunflowerBeamsAnomaly" | "BrambleAnomaly" | "BambooMinigame"

export type BrambleWave = {
	read Start: number,
	read From: Vector3,
	read Dir: Vector3,
	read Dist: number,
	read Speed: number,
	read Radius: number,
}

export type BramblePulse = {
	read Hit: number,
	read End: number,
}

export type BambooState = {
	Status: ("Locked" | "Unlocked" | "Claimed" | "Ended")?,
	EndTime: number?,
}

export type AnomaliesState = {
	Anomaly: { [AnomalyName]: Instance? },
	BrambleWave: { [number]: BrambleWave? },
	BramblePulse: { [number]: BramblePulse? },
	Bamboo: BambooState,
}

return function(items: Types.ItemsState)
	items.Anomaly = {}
	items.BrambleWave = {}
	items.BramblePulse = {}
	items.Bamboo = {}
end
