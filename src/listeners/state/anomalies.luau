const Types = require("@s/types")

export type AnomalyName = "SunflowerBeamsAnomaly" | "BrambleAnomaly" | "BambooMinigame"

export type BrambleWave = {
	read From: Vector3,
	read Dir: Vector3,
	read Dist: number,
	read Speed: number,
	read Start: number,
	read Bramble: number?,
}

export type BambooState = {
	TokenPos: Vector3?,
	TokenUp: boolean,
	Status: string,
	SpringHeight: number?,
}

export type AnomaliesState = {
	Anomaly: { [AnomalyName]: Instance? },
	BrambleWave: { [number]: BrambleWave? },
	BramblePulse: { [number]: number? },
	Bamboo: BambooState?,
}

return function(items: Types.ItemsState)
	items.Anomaly = {}
	items.BrambleWave = {}
	items.BramblePulse = {}
end
