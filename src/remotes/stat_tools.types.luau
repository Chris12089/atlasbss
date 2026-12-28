const Types = require("@s/types")

export type StatTools = {
	CountBees: (data: Types.ClientStatCache?, filter: unknown?) -> number,
	CheckReqs: (data: Types.ClientStatCache?, requirements: { Types.StatReq }) -> boolean,
	GetBeeFile: (data: Types.ClientStatCache?, x: string | number, y: string | number) -> Types.BeeFile?,
	HasEventBee: (data: Types.ClientStatCache?, name: string) -> boolean?,
	GetTotalPlaytime: (data: Types.ClientStatCache?, include_offline: boolean?) -> number?,
}
