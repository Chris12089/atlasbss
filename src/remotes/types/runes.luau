export type RuneEntry = {
	read ID: number,
	read Field: string?,
	read CFrame: CFrame,
	read Shape: string,

	read LastUsed: number?,
	read Cooldown: number?,
	--- Only natural runes disappear
	read Ends: number?,
	--- When the shape can be changed is counted from this
	read SilentSince: number?,

	read Busy: boolean?,
	read Closed: boolean?,
}

export type Rune = {
	read ID: number,
	read Entry: RuneEntry,
	read Model: Model?,

	read Hold: boolean?,
	read Sunk: boolean?,
}

export type RunesConfig = {
	read ANOMALIES: { [string]: string },
	read COOLDOWN: number,
	read CHANGE_SHAPE_ENABLED: boolean,
	read CHANGE_SHAPE_SECONDS: number,
}
