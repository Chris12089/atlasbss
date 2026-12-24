const Types = require("@s/types")

export type StatTools = {
	CountBees: (data: Types.ClientStatCache?, filter: unknown?) -> number,
}
