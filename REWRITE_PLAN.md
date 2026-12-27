# Atlas BSS rewrite plan and status

## Scope

The import baseline is `c9158ed55dbb77761b9732458a048967cfe75916` on `main`; the live-testing repository is [amer6767/atlasbss-live](https://github.com/amer6767/atlasbss-live), based on upstream `67720d3`. The original [draft PR #46](https://github.com/Chris12089/atlasbss/pull/46) points to `74e7d9f`; follow-up feature work is published in the live-testing repository. The repository contained 2,357 tracked project files at import. The rewrite targets readable Atlas code under `src/`; BSS is retained as reference data, and root obfuscated artifacts are preserved rather than edited or executed.

## Current progress

- Main progress file: [FEATURE_STATUS.md](FEATURE_STATUS.md), including feature-by-feature status and outstanding work.
- Latest Lune run: **89 passed, 0 failed**. Global Luau analysis, StyLua, index freshness and `git diff --check` are checked after the current edits.
- Workspace: approximately **58 MB** including Git metadata; the refreshed index covers **2,421 project files**. Backup archives are maintained separately and are not published in this public repository.
- Added Glider/mob avoidance/field rotation, planters and nectar (including monthly rewards), quests, stickers, amulets, RBC scheduling, webhook delivery/events and stats including conservative balloon-pollen inference. The latest pass implements badges, boosters, Puffshrooms, Guiding, token priorities, quest toy/Memory Match actions and bear priority, plus combat/Ant Challenge scheduling. Quest feeding/leveling/RJ, crafting, donations and Jelly Beans sharing are now connected and tested. The feature status file distinguishes implementation from live Roblox verification.

## Completed in this phase

- Indexed every project file in `FILE_INDEX.md` and `audit/index.json`, with SHA-256, size, lines, symbols, dependencies, flags and duplicate references.
- Authored explicit descriptions for all 263 current Atlas source files in `audit/source-notes.json` (226 at import), plus key BSS dependency notes in `audit/bss-notes.json`.
- Added a reproducible index generator with a fixed baseline and freshness check.
- Rewrote task registration to enforce unique names across queue/fallback, preserve stable priority ties, validate finite priorities, and expose lookup/removal.
- Hardened listener and coroutine registries: same-listener registration is idempotent, cleanup is snapshot-based, and task failures remain observable without UI state.
- Hardened configuration: independent table defaults, safe slider steps, subscription dispatch during unsubscribe, replacement UI binding cleanup and config-name validation before filesystem access.
- Preserved main-task cancellation through nested fallback farming and improved scheduler error fallback.
- Hardened dropdown destruction so stale UI callbacks cannot clear newer controls.
- Hardened A* search against invalid waypoint IDs.
- Reworked WebSocket reconnects to use an iterative loop and isolate stale close callbacks from replacement sockets; validated incoming JSON messages.
- Hardened Memory Match for missing blacklists, input timeouts, absent button connections and finished games.
- Expanded countdown parsing to M:SS, H:MM:SS and unit strings; hardened number/time formatting for nonfinite and negative values.
- Added 37 Lune tests and enabled index, formatting, tests and source type checks in CI. The build now formats generated config types before bundling.
- Hardened movement: optional path links preserve base edges, nearest-node ties are deterministic, mesh edges cannot cross avoidance zones, and field reloads clear stale unlocked fields. Jump cleanup, shift-lock UI fallback and missing-route reporting are safe when executor/UI state is unavailable.
- Hardened UI behavior: search indexes tab/folder names and matches words in any order; changelogs reopen, modal/console positions stay in view, console copying tolerates missing UI, and sticker/Memory Match modal state is scoped and filtered correctly.
- Hardened integrations: HTTP handles all 2xx statuses and case-insensitive headers; autoload deduplicates/sorts profiles and updates state after default fallback.
- Hardened features: quest planter source lists and missing task entries are handled safely; equipment retry cooldowns are isolated per item.

## Verification

Verified locally with Lune 0.11.2, Darklua 0.19.0, StyLua 2.7.0 and luau-lsp 1.71.0:

- `lune run tests/run.luau`: **89 passed, 0 failed**.
- `lune run .vscode/build.luau`: development and production bundles generated and compiled successfully; latest build reported 671 config keys. The published `script.lua` also uses executor-compatible local bindings.
- `stylua --check src/ tests/`: passed globally.
- `luau-lsp analyze ... --ignore 'bss/**' src/`: passed globally. BSS reference diagnostics are intentionally excluded.
- `python3 tools/index_repository.py --check`: passed after regeneration (2,421 project files; 263 Atlas sources). The index skips uninitialized Git submodule directories.
- `git diff --check`: passed globally.

GitHub Actions is configured to publish `script.lua` from `main` after CI passes; in-game Roblox behavior has not been verified here.

## Remaining backlog

### Feature implementation decisions

- `src/features/amulets.luau`, `src/features/planters.luau` and `src/features/stickers.luau` are now implemented, with targeted Lune tests. Remaining scope is tracked in [FEATURE_STATUS.md](FEATURE_STATUS.md).
- Several UI config-action modules remain placeholders; corresponding functionality is connected in task modules where implemented. The webhook test/graph buttons now have handlers.
- Generic mob avoidance and configured/quest-requested bosses, normal mobs, Vicious, Aphid and Ant Challenge are implemented; Windy/Commando, Baby Love and Demon Mask remain pending, and live combat remains unverified.

### Next rewrite passes

- Movement: continue with face-target selection and route execution; validate remaining path behavior against reference data. Mesh avoidance, link toggling, nearest-node behavior and shift-lock UI fallback are covered by tests.
- UI library: continue with search state and console history; modal reopening and viewport clamping are covered by tests. Keep the existing visual design and public APIs.
- Integrations: continue with WebSocket and profile/autoload edge cases; HTTP responses and default fallback are covered by tests. Preserve endpoint behavior unless explicitly changed.
- Feature modules: continue with toys and farming task coordination; quests and equipment now have targeted tests.
- Reference data: preserve BSS, but continue adding semantic notes for modules Atlas directly depends on.

## Non-goals for this phase

- Do not execute or rewrite the obfuscated root bundles.
- Do not delete or rewrite the BSS decompilation snapshot.
- Do not invent behavior for empty feature modules without a requested specification.
