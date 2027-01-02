const Types = require("@s/types")

export type StatTools = {
	CountBees: (data: Types.ClientStatCache?, filter: unknown?) -> number,
	CheckReqs: (data: Types.ClientStatCache?, requirements: { Types.StatReq }) -> boolean,
	GetTotalPlaytime: (data: Types.ClientStatCache?, include_offline: boolean?) -> number?,
	CheckIfRoboBearChallengeRoundIsRunning: (data: Types.ClientStatCache?) -> boolean?,
}
