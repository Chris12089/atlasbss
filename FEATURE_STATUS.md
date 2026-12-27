# Atlas BSS — feature status and completed work

This is the live progress file for the readable Atlas source. **Implemented** means the code exists; it does not mean it was tested in Roblox. **Partial** means some behavior is implemented, and **UI only / missing** means there is no corresponding execution code. The preserved BSS reference is not an Atlas implementation.

## Latest snapshot

- **Workspace:** the active checkout is preserved. The refreshed repository index covers **2,428 files**, including **270 Atlas sources**.
- **Repository:** [amer6767/atlasbss-live](https://github.com/amer6767/atlasbss-live), `main`; published release remains `v1.3.2`. The local review branch includes upstream through `2c80ec0`; the latest token/Lob changes are not published. The original [draft PR #46](https://github.com/Chris12089/atlasbss/pull/46) points to `74e7d9f`. No live Roblox or external webhook validation.
- **Tests:** latest completed run: **96 passed, 0 failed** (`lune run tests/run.luau`). Global Luau analysis, StyLua, index freshness and `git diff --check` pass.
- **Backups:** incremental archives are maintained separately and are not published in this public repository.
- **Current focus:** token chasing/cleanup and Farm Lobs integration. The latest local pass also verifies upstream UI drag and bubble behavior. Other work remains tracked below; field/hive balloon-pollen inference remains conservative and monthly reward cooldowns are estimates.

## What is done

| Area | Completed implementation |
| --- | --- |
| Glider / movement | Optional Glider pathfinding, equipped-item and airspace checks, downhill shortcuts, ground fallback, and routes for Royal Jelly Dispenser and Meteor Shower. Also hardened mesh/pathfinding, deterministic nearest-node ties, movement cleanup and ShiftLock fallback. |
| Multi-field farming | `src/features/field_rotation.luau`: primary field plus Field 2/3, 1–60 minute interval (default 10), duplicate/locked/None filtering and reset when autofarm is disabled. Existing single-field mode remains default. |
| Generic mob avoidance | `src/features/mob_avoidance.luau`: targeted Ladybugs, Rhino Beetles, Spiders, Mantises, Scorpions and Werewolves; retargeting, BSS attack-radius buffers, escape routing and farming context preservation. |
| Toys and dispensers | Per-toy retry cooldowns, optional-console safety, loot cancellation/context restoration, Glider access, and existing handlers for dispensers, Wealth Clock, Honeystorm, Meteor Shower, Sprout Summoner and seasonal toys. |
| Planters and nectar | `src/features/planters.luau` and `src/tasks/main/25.planters.luau`: manual 1–3, cycles 1–5, field rotation/blacklist, owned-planter lookup, harvest thresholds, smoking/Puffshroom checks, planting, inventory/reusable checks, and nectar priorities/field selection. |
| Monthly planter rewards | `src/features/planter_rewards.luau`, account-persistent store, listener, scheduler and Configure/Print controls: selected wax planters, non-wax reward selection, ordered field chains, full-harvest tracking, cooldowns, manual Mark/Reset and timer output. Cooldowns are estimates; Pesticide Caustic Wax is a chance-based option with no timer. |
| Nectar Condenser | `src/tasks/main/23.toys.luau` and `src/features/toys.luau`: Nectar Condenser inventory selection and cooldown handling. |
| Quests | `src/features/quests.luau` / `src/tasks/main/20.quests.luau`: task classification, field selection, Gumdrops, selected-NPC auto-claim/accept, pool quest remotes and NPC phase/override handling; configurable bear/Xmas priority, quest toy/Memory Match actions, and Puffshroom rarity/level matching. Repeatable Black Bear is separate from the main setting. |
| Badges / boosters | Badge field progression/blacklist/claim scheduling and booster field selection, toy choice, dice/Glitter gating and cooldowns. |
| Puffshrooms / Guiding | Puffshroom model/GUI scanning, rarity/level/time/field filters, quest overrides and Blessing maintenance; Guiding Star field selection from explicit events and existing visual instances. |
| Token priority / chasing | Separate auto/loot priority dropdowns, icon categories, synchronized primary/auto/loot cleanup, expiry/retry checks, 3D collection confirmation and center/nudge movement for the reported two-stud stop. |
| Farm Lobs / bubbles / UI drag | Per-type Lob switches/priorities, bomb icon/color classification, bounce/caught tracking and unknown-lob fallback; bubble spawn/gold/pop/expiry handling and coalesced title-bar dragging are covered by tests. |
| Combat / Ant Challenge | Configured/quest-requested boss and mob farming, Vicious filters, Aphid tracking, Ant Challenge/pass purchasing, and combat material guards. Windy, Commando, Baby Love and Demon Mask remain incomplete. |
| Stickers | `src/features/stickers.luau` / `src/tasks/main/24.stickers.luau`: sticker stacker and discard; selected-only behavior, duplicate/placed filtering, stack cooldown/animation checks and retry isolation. Printer remains implemented. |
| Amulets | `src/features/amulets.luau`, `src/tasks/main/26.amulets.luau`, listener and modal: stat/passive criteria, old-amulet preservation, tier upgrades, Star generator selection, double-passive cost/prompt and accept/reject reward handling. Moon remains pending pathfinding. |
| RBC | `src/features/rbc.luau`, listener, scheduler and menu support: start/continuation, round completion/quit, reward claiming, quest/bee/upgrade selection, rerolls, field selection, Goo, equipment, materials and drive purchase checks. Drive costs/requirements are tested; live lifecycle remains unvalidated. |
| Webhooks | `src/integrations/webhook.luau` and `src/listeners/events/webhook.luau`: 2xx HTTPS sending, test/status buttons, categories, item/sticker/beequip/drive/Dapper/quest/nectar/planter events, console history, disconnect ping, graph forwarding and reconnect/disconnect throttling. Balloon pollen is recorded from explicit sources/tags and conservative field/hive deltas; baseline and ambiguous UI values are not counted. |
| Stats and console | Console webhook history; bug/boss/Windy/Vicious kill counters; sprout planting/appearance statistics. |
| Core / UI / integrations | Task manager, listener and coroutine cleanup, configuration, dropdown, A*, WebSocket reconnects, Memory Match, time/format, search/changelogs/modal/console UI, HTTP response handling and autoload hardening. |
| Verification infrastructure | Lune regression suite, CI type/format/test/index checks and build generation for config keys and bundles. The refreshed index covers 2,428 project files and 270 Atlas sources. The BSS reference was archived; root obfuscated bundles are preserved and not executed. |

## Feature-by-feature status

| Requested area | Current status / next work |
| --- | --- |
| Autofarm and autodig | **Implemented:** `src/tasks/tabs/2.farming.luau` and `src/tasks/main/39.setfield.luau`; Roblox handoff still unverified. |
| Single / multi-field, interval | **Implemented:** single field remains default; 3-field rotation and interval are implemented and tested. |
| Custom patterns, blacklist, start position | **Missing:** no Atlas custom-pattern editor or specification; `src/tasks/farm/avoid/34.flower.luau` is a helper, not an editor. |
| Auto sprinklers and position | **Implemented:** predefined field-relative positions and sprinkler-only follow; user-selectable position is not exposed. |
| Bubbles, clouds, coconuts, combo, duped, fuzz bombs, leaves, marks, petals, precise/mark, showers, blooms, balloons | **Partial / implemented per target:** dedicated farm/listener modules exist. Fireflies, flames/fires, meteors, Puppy Ball and triangulation are separate entries below. |
| Fireflies, fires/flames, meteor showers, Puppy Ball, triangulation | **Partial / TODO:** `src/tasks/farm/red/30.flames.luau` exists; meteor and triangulation listener handling are still TODO; no dedicated firefly or Puppy Ball handler found. |
| Token priority and ignore honey tokens | **Implemented:** separate auto/loot dropdowns and buckets, icon categories, tracked-ID existence, expiry, retries and ignore-honey fallback. 3D confirmation and nudge handling are covered by mocks; live Roblox collection is unverified. |
| Farm Lobs | **Implemented / partial:** per-type switches/priorities, bomb color and icon mapping, flight/bounce/caught tracking, unknown-lob fallback and scheduler integration. Some non-bomb icons are unknown; live Roblox behavior is unverified. |
| Guiding, Gummy, Pop, Scorching Star, X-Flame | **Implemented / partial:** Guiding event/visual tracking and field selection are implemented; Gummy/Pop/Scorching passives and X-Flame tasks exist. |
| Badges and claiming, priority/blacklist | **Implemented:** field progression priority/blacklist and auto-claim scheduler; live Roblox behavior unverified. |
| Honey conversion, thresholds, instant converters, masks | **Implemented / partial:** thresholds, field conversion, instant converters, coconuts, precise and Honey Mask exist; “always convert balloon” has no dedicated control. |
| Hive balloon, 6x Bubble Bloat, Enzymes | **Partial:** Bloat UI-bar threshold, balloon conversion and Enzymes controls exist; explicit 6x Bloat count is not verified. |
| Walk/Tween, speed, smart coconut/combo/shower, outside field | **Partial / missing:** walk, cannon, jumps and Glider exist; dedicated Tween mode, speed controls and smart/outside-field options are not implemented. |
| UI theme, title, background, scale | **Implemented controls:** `src/ui_schema/9.settings.luau` and `src/ui_config_actions/9.settings.luau`; in-game visual behavior is unverified. |
| Auto-face, ShiftLock, face targets, refresh | **Partial / implemented:** balloons, bubbles, blooms, fires, center, direction and method controls exist; generic refresh-rate control not found. |
| Bear quests, claiming, priority and quest tasks | **Partial / implemented:** auto-accept/claim, field selection, Goo, classification, configurable bear/Xmas priority, and quest toy/Memory Match actions are implemented. Stick Bug and remaining quest actions are not. |
| Quest craft/feed/level/buy/RJ, toys, planters, mobs, ants, Wind Shrine, beans, blooms | **Partial / implemented:** planter/nectar, toy/Memory Match, mob and Ant actions are connected. Feeding, leveling, Treat purchases, Royal Jelly (including Auto-Jelly guards), Blender crafting, Wind Shrine donations and Jelly Beans sharing have dedicated scheduling and inventory/cooldown checks; sharing waits for another player in the same field. Blooms and generic item purchasing remain unfinished. |
| Combat and mobs | **Partial / implemented:** monster tracking, generic avoidance and scheduler for configured/quest-requested bosses, normal mobs, Vicious and Aphid are implemented; live combat remains unverified. |
| Bosses, Ant Challenge, Baby Love, stingers/Star Saw/Demon Mask | **Partial:** King Beetle, Tunnel Bear, Coconut Crab, Stump Snail, Mondo, Vicious and Ant Challenge/pass purchasing are connected; configured Stingers/Star Saw/Oil guards are used. Baby Love, Demon Mask, Commando and Windy remain unfinished. |
| Planters / nectar / monthly rewards | **Implemented / partial:** manual, cycles, harvest/plant and nectar logic are implemented. Monthly reward automation, selection, account-specific timers and Configure/Print are implemented; server-side cooldown data is unavailable, so estimates and manual correction are used. |
| Puffshrooms | **Implemented:** model/GUI scanning, rarity/level/time/field filters, priority, quest overrides and Blessing maintenance; live model timing remains unverified. |
| Sprouts | **Implemented:** planting/collecting, rarity/field/day-night/amount filters and webhook planting/appearance counters. |
| Boosters | **Implemented:** field/toy selection, allowed/wanted/minimum/required checks, dice/Glitter gating and cooldowns. |
| Dispensers | **Implemented:** Ant Pass, Blueberry, Coconut, Glue, Honey, Robo Pass, Royal Jelly, Strawberry and Treat are connected. |
| Wealth Clock, Honeystorm, Meteor, Sprout Summoner, Nectar Condenser | **Implemented:** all five are connected to the toy task. |
| Wind Shrine, sticker printer/stacker/discard/hidden, ticket shop, materials, route | **Partial:** printer, stacker and discard are implemented; quest-specific Wind Shrine donations are connected, but standalone Wind Shrine automation, hidden stickers, ticket shop and progression route remain unimplemented. |
| Memory Match | **Implemented:** Basic/Mega/Night/Extreme and Winter, solver/blacklist, missing connections and finished-game guards. |
| RBC | **Partial:** scheduler, menu, listener, selection/rerolls, Cog scoring, drive checks/purchases and reward-claim UI cleanup are implemented. Dedicated scheduler/listener tests pass; live Roblox validation remains pending. |
| Beesmas toys, Snowbear, snowflakes, Cool Breeze, Gummy Beacon, Robo Party | **Partial / UI only:** Feast, Candles, Gingerbread House, Onett’s Lid Art, Samovar, Stockings, Snow Machine and Winter Memory Match are connected; Gummy Beacon, Snowbear and Robo Party lack dedicated execution. |
| Amulet auto-roll | **Partial:** Ant, Cog, King Beetle, Snail and Star reward criteria/accept-reject are implemented; Star auto-rolling is implemented. Moon is pending pathfinding; other generators are not automatically farmed. |
| Hive / Beequips | **UI only / partial:** hive purchase/RJ/feeding/level/mutation controls exist; no dedicated hive automation task found. Dapper/beequip shop and wax predictor remain UI only. |
| Anti-lag | **Partial:** bees, flowers, balloons, players, BSS UI, textures, decorations, particles and rendering controls exist; station/precise-specific and no-render behavior require verification. |
| Misc: rejoin, anonymous, console/mobile, follow, patterns, sprinkler-only | **Partial:** console/mobile, follow, sprinkler-only follow and some rejoin/anonymous controls exist; full behavior needs verification. |
| Webhooks / dashboard / Natro | **Partial:** webhook sender, categories, stats, graph, test/status buttons and disconnect ping are implemented. Explicit balloon source/tag pollen and conservative field/hive deltas are tracked; dashboard and Natro compatibility remain unimplemented. |

## Verification and boundaries

- `PATH=/tmp/atlas-tools:$PATH lune run tests/run.luau`: **96 passed, 0 failed**.
- Global `luau-lsp analyze`, `stylua --check src/ tests/`, `python3 tools/index_repository.py --check` and `git diff --check`: checked after the latest edits.
- Latest build passed: **704 config keys**, development and production bundles generated; both `.luau` and `.lua` aliases match. GitHub Actions publishes `script.lua` from `main` after CI passes; Roblox gameplay and external webhook/dashboard services have not been tested here.
- The original draft PR #46 remains separate from the live-testing repository. The BSS reference and root obfuscated bundles were not executed or rewritten; the full reference is preserved in the checkout.

## Next work

1. Finish remaining quest actions: generic item purchasing and blooms, plus further NPC override/phase and toy-alias coverage; live-validate feeding/leveling/RJ, crafting, donations and Jelly Beans sharing.
2. Validate Puffshroom, Guiding, badge and booster decisions and priorities in live Roblox when an environment is available; keep BSS-derived timing/rarity constants explicit.
3. Finish Windy/Commando, Baby Love and Demon Mask if in scope; validate boss combat and Ant Challenge material guards/round behavior in Roblox.
4. Finish status/loot/notification verification for Discord webhooks, and test autoload/export/dupe UX in live Roblox if an account/environment becomes available.
5. Expand automated validation for edge cases; regenerate the index and refresh the draft PR/Drive backup after meaningful edits.
