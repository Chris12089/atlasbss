const Types = require("@s/types")
const Hooks: { [(...any) -> ...any]: boolean? } = setmetatable({}, { __mode = "k" }) :: any

export type ItemsState =
	Types.AlertsState
	& Types.AnomaliesState
	& Types.BalloonsState
	& Types.BloomsState
	& Types.CloudsState
	& Types.DupedState
	& Types.FlowersState
	& Types.MarksState
	& Types.MonstersState
	& Types.ParticlesState
	& Types.PassivesState
	& Types.PuffshroomsState
	& Types.PuppyBallState
	& Types.RbcMobsState
	& Types.SproutsState
	& Types.TokensState

const Items: ItemsState = {} :: ItemsState

--darklua breaks if I do require()()
const list = {
	require("@s/listeners/state/alerts"),
	require("@s/listeners/state/anomalies"),
	require("@s/listeners/state/balloons"),
	require("@s/listeners/state/blooms"),
	require("@s/listeners/state/clouds"),
	require("@s/listeners/state/duped"),
	require("@s/listeners/state/flowers"),
	require("@s/listeners/state/marks"),
	require("@s/listeners/state/monsters"),
	require("@s/listeners/state/particles"),
	require("@s/listeners/state/puffshrooms"),
	require("@s/listeners/state/puppy_ball"),
	require("@s/listeners/state/rbc_mobs"),
	require("@s/listeners/state/sprouts"),
	require("@s/listeners/state/tokens"),
}

for _, fn in list do
	fn(Items)
end

return {
	Items = Items,
	List = Hooks,
}
