# Monthly planter reward implementation notes

Atlas tracks full harvests and stores estimated cooldowns per Roblox account in `atlas/planter_rewards_<UserId>.json`. The file includes reward timers and the last eight full-harvest fields per planter. The Configure modal can mark an older harvest or reset a timer. Missing executor filesystem access leaves timers in memory for the current session.

## BSS reference

- `bss/scripts/ReplicatedStorage/NPCs/DapperBearInit/Quests/DapperQuest7.luau`: Dapper says Tacky in Pumpkin Patch and Bamboo Field can grant Swirled Wax and Caustic Wax, almost guaranteed at least once a month.
- `bss/scripts/ReplicatedStorage/NPCs/DapperBearInit/Quests/DapperQuest12.luau`: Dapper gives the Red Clay Clover → Spider → Cactus chain for 10 Stingers, about once every two weeks; Candy in Mountain Top gives Caustic Wax and Tacky there gives Loaded Dice about once a month.
- `bss/scripts/ReplicatedStorage/PlanterTypes.luau`: `SpecialRewards` is populated only under `game.ServerStorage.Planters.PlanterTypeRewards`; the server module is absent from the reference. Client definitions do not expose authoritative cooldowns.
- `bss/scripts/ReplicatedStorage/LocalPlanters/init.luau`: own planters are stored in an upvalue; `PlanterModelLoad`, `PlanterModelGrow`, `PlanterModelCollectFinish` and `PlanterModelUnload` are available; the client considers exactly 100% full before prompting for early harvest.

## Community cross-checks

Cooldowns are treated as estimates, not server-confirmed values. The Fandom and BSSMeta sources differ for some 30/36-day entries; the implementation follows the Fandom values where available and labels the durations as estimates. Pesticide Caustic Wax is a higher-chance option, not guaranteed, and has no timer.

- [1](https://bssmeta.org/guides/planters) — BSSMeta planter/field table and cooldown comparison.
- [2](https://bssoptimizer.github.io/planter-drops/) — independent reward tracker and field-chain reference; used as a cross-check, not as authoritative game data.
- [3](https://bee-swarm-simulator.fandom.com/wiki/Planter) — Fandom planter table, including 30/36-day wax cooldowns.
- [4](https://bee-swarm-simulator.fandom.com/wiki/User_blog:IllumiiNate/Planter_Bonus_Items) — community bonus-drop list; explicitly notes uncertain cooldowns.

## Implementation boundaries

- A full harvest in a known field starts a timer only when no active cooldown exists; repeat harvests do not extend it. A manual Mark action can override it.
- Ordered chains require consecutive full harvests in the stored sequence; a mismatched full harvest resets that progression. This conservative rule avoids falsely marking a chain.
- The scheduler prioritizes selected due rewards, waits for matching planters to reach 100%, and can harvest a fully grown wrong-field planter to free it. It works independently of base Auto Planters; base Manual/Cycles/Nectar behavior remains available when no monthly action is due.
- No live Roblox validation or server-side reward-table access was possible.
