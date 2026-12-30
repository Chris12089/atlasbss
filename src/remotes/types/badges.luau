export type BadgeSet = {
	Name: string,
	Task: {
		Type: string,
		Zone: string?,
	},
}

export type BadgeData = {
	LastTier: number?,
	NextTier: number?,
	CurrentAmount: number,
	GoalAmount: number?,
	Collectible: boolean?,
}
