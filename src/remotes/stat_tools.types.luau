const Types = require("@s/types")

export type StatTools = {
	CountBees: (data: Types.ClientStatCache?, filter: unknown?) -> number,
	CheckReqs: (data: Types.ClientStatCache?, requirements: { Types.StatReq }) -> boolean,
	GetTotalPlaytime: (data: Types.ClientStatCache?, include_offline: boolean?) -> number?,
	GetDiscoveredGiftedTypesCount: (data: Types.ClientStatCache?) -> number,
	GetBeeFile: (
		data: Types.ClientStatCache?,
		x: number | string,
		y: number | string
	) -> { Type: string, Lvl: number? }?,
	GetActiveRoboBearChallenge: (data: Types.ClientStatCache?) -> Types.RBCChallenge?,
	CheckIfRoboBearChallengeRoundIsRunning: (data: Types.ClientStatCache?) -> boolean,
}
