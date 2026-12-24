export type Collector = {
	read Description: string,
	read Cost: number,
	read Restricted: boolean?,
}

export type CollectorName =
	| "Scooper"
	| "Rake"
	| "Clippers"
	| "Magnet"
	| "Vacuum"
	| "Super-Scooper"
	| "Pulsar"
	| "Electro-Magnet"
	| "Scissors"
	| "Honey Dipper"
	| "Scythe"
	| "Bubble Wand"
	| "Sticker-Seeker"
	| "Golden Rake"
	| "Spark Staff"
	| "Porcelain Dipper"
	| "Petal Wand"
	| "Gummyballer"
	| "Dark Scythe"
	| "Tide Popper"
	| "Honey Hammer"
	| "Elite Scythe"
	| "Bow Rake"
	| "Momentum Magnet"
	| "ClassicSword"
	| "ClassicFirebrand"
	| "ClassicIllumina"

export type Collectors = {
	read [string]: Collector,
}
