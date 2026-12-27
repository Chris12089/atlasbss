#!/usr/bin/env python3
"""Build a bounded, reproducible index of every tracked Atlas project file.

The index never prints whole source files. It records hashes, sizes, static
symbols, dependencies, risk flags, and a per-file purpose summary. Run from any
working directory; the repository root is discovered from this script.
"""

from __future__ import annotations

import argparse
import collections
import hashlib
import json
import re
import struct
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
INDEX_MD = ROOT / "FILE_INDEX.md"
INDEX_JSON = ROOT / "audit" / "index.json"
SOURCE_NOTES = ROOT / "audit" / "source-notes.json"
BSS_NOTES = ROOT / "audit" / "bss-notes.json"
BASELINE = ROOT / "audit" / "baseline.json"
EXCLUDED_PREFIXES = ("audit/", "tools/", "tests/")
EXCLUDED_FILES = {"FILE_INDEX.md", "REWRITE_PLAN.md", "FEATURE_STATUS.md"}

SOURCE_SUMMARIES = {
    "src/main.luau": "Application entry point: waits for game/UI readiness, checks executor support, loads config and UI, claims a hive, installs hooks, and starts tasks.",
    "src/build_title.luau": "Build title string embedded in the UI; CI overwrites it with the current commit identifier.",
    "src/services.luau": "Centralized Roblox service access, optional reference cloning, and a bounded WaitWhile polling helper.",
    "src/state.luau": "Shared runtime state and character lifecycle; tracks the player, task context, config selection, field and UI references.",
    "src/checks/executor_support.luau": "Checks client stat cache, LocalPlanters upvalues and dialog connections before allowing Atlas to start.",
    "src/checks/hive.luau": "Finds and claims an available hive, with fallback handling and UI feedback.",
    "src/core/config.luau": "Configuration state, defaults, value comparison, change events, action dispatch and debounced filesystem persistence.",
    "src/core/config.types.luau": "Generated strict type definitions for configuration keys and their values.",
    "src/core/listeners.luau": "Named RBXScriptConnection registry with replacement, disconnection and cleanup helpers.",
    "src/core/manager.luau": "Priority-sorted task registry; manages queue/fallback membership, enabled flags and cancellation signals.",
    "src/core/tasks.luau": "Named coroutine registry; starts, cancels and reports failures for long-running tasks.",
    "src/tasks/init.luau": "Task scheduler: runs priority queues and fallback farming tasks, applies skip conditions and reports task errors.",
    "src/tasks/setup.luau": "Generated task registration loader; imports numbered tab, main and farm modules in deterministic priority order.",
    "src/features/amulets.luau": "Amulet stat/passive scoring, preservation, tier upgrades and Star generator selection.",
    "src/features/planters.luau": "Planter inventory, manual/cycle planning, harvest thresholds and nectar priorities.",
    "src/features/stickers.luau": "Sticker stack and discard filtering with placed/duplicate guards and deterministic sorting.",
    "src/features/follow.luau": "Follow feature state holder for Field, Following and Followed flags.",
    "src/features/equipment.luau": "Equips configured items, handles movement to shops and isolates retry cooldowns per item.",
    "src/features/face.luau": "Face/face-targeting automation and camera or character orientation logic.",
    "src/features/materials.luau": "Material and egg collection logic, including item buffs and config-driven execution.",
    "src/features/memory_match.luau": "Memory Match solver; tracks revealed pairs and handles missing game data, input timeouts and button connections.",
    "src/features/quests.luau": "Quest state and NPC progression; classifies available quests and supports planter source lists.",
    "src/features/toys.luau": "Toy cooldowns, readiness checks, collection logic and execution of configured toy actions.",
    "src/integrations/init.luau": "HTTP integration helpers with 2xx status handling, case-insensitive headers and URL selection for external Atlas services.",
    "src/integrations/websocket.luau": "WebSocket connection lifecycle, reconnect handling and remote-control message processing.",
    "src/library/init.luau": "Main UI library: creates the Atlas window, tab layout, theme state and lifecycle controls.",
    "src/library/render_schema.luau": "Converts declarative UI schemas into rendered controls and navigation items searchable by title, ID, tab and folder.",
    "src/library/show_if.luau": "Conditional UI visibility and animated transitions based on config state.",
    "src/library/utils.luau": "Shared UI construction helpers for corners, padding, layout and theme colors.",
    "src/listeners/hooks.luau": "Registers game event and function hooks, then connects state listeners and cleanup behavior.",
    "src/movement/init.luau": "Movement facade: pathfinding, walking, field movement and particle-routing helpers.",
    "src/movement/field.luau": "Field lookup, selection and bee-gated metadata loading; reloads clear stale unlocked fields.",
    "src/movement/face.luau": "Camera/shift-lock and facing helpers used while moving or farming.",
    "src/movement/walk.luau": "Low-level walking, jumping, landing and movement-distance helpers with safe jump cleanup.",
    "src/movement/shops.luau": "Shop destination lookup data and movement helpers.",
    "src/movement/pathfinding/init.luau": "Pathfinding facade: caches optional links without mutating base edges, applies route rules and drives movement.",
    "src/movement/pathfinding/search.luau": "A* path search with an indexed priority heap, blocked edges/nodes and cannon-link discounts.",
    "src/movement/pathfinding/mesh.luau": "Builds a field navigation grid; rejects edges crossing avoidance zones and removes isolated nodes.",
    "src/movement/pathfinding/mesh_cache.luau": "Caches generated field meshes with sorted waypoint IDs and invalidates when field geometry or avoid zones change.",
    "src/movement/pathfinding/nearest.luau": "Spatial nearest-node lookup with deterministic ties and traversal for pathfinding waypoints.",
    "src/movement/pathfinding/find_nodes.luau": "Finds reachable navigation nodes near a position with deterministic ties and obstacle checks.",
    "src/movement/pathfinding/route_rules.luau": "Config-dependent route edge blocking and conditional path rules.",
    "src/movement/pathfinding/draw_route.luau": "Development-only route visualization and cleanup helpers.",
    "src/remotes/init.luau": "Remote/cache facade for game data, player state, gates, mobs, planters and other gameplay APIs.",
    "src/remotes/secure_call.luau": "Executor-specific secure function invocation wrapper using a masked script environment and identity restoration.",
    "src/ui_schema/builder.luau": "Declarative UI schema builders for tabs, folders, controls and options.",
    "src/ui_schema/builder.types.luau": "Strict types for UI schema nodes, controls, options and visibility rules.",
    "src/ui_schema/init.luau": "Aggregates all UI tab schemas into the main configuration schema.",
    "src/ui_config_actions/init.luau": "Loads UI config action modules and exposes the action-registration entry point.",
    "src/ui_config_actions/library.luau": "Binds UI library actions such as title updates and modal opening to configuration state.",
    "src/ui_modals/init.luau": "Aggregates modal controllers and schemas for the UI library.",
    "src/utils/autoload.luau": "Per-profile autoload mapping, sorted/deduplicated names, fallback state and persistence for selected configurations.",
    "src/utils/config.luau": "Config file CRUD, validation, import/export and profile switching helpers.",
    "src/utils/format.luau": "Number and duration formatting helpers with nonfinite and negative-duration handling.",
    "src/utils/hit.luau": "Geometry helper for checking whether a segment intersects an avoidance radius.",
    "src/utils/time.luau": "Parses countdown strings, including M:SS, H:MM:SS and unit strings, into seconds.",
    "src/utils/leopard-syn.luau": "Vendored value serializer/formatter for console output, adapted for rich-text rendering.",
}

MANUAL_REVIEWED = {
    "src/main.luau", "src/services.luau", "src/state.luau", "src/core/config.luau",
    "src/core/listeners.luau", "src/core/manager.luau", "src/core/tasks.luau",
    "src/tasks/init.luau", "src/tasks/setup.luau", "src/tasks/main/2.menus.luau", "src/tasks/main/23.toys.luau", "src/tasks/main/39.setfield.luau", "src/tasks/farm/avoid/8.mobs.luau", "src/listeners/events/monsters.luau",
    "src/movement/field.luau", "src/movement/face.luau", "src/movement/walk.luau",
    "src/movement/pathfinding/init.luau", "src/movement/pathfinding/search.luau", "src/movement/pathfinding/mesh.luau",
    "src/movement/pathfinding/mesh_cache.luau", "src/movement/pathfinding/nearest.luau",
    "src/movement/pathfinding/find_nodes.luau", "src/movement/pathfinding/glider.luau", "src/movement/pathfinding/paths/glider.luau", "src/remotes/secure_call.luau",
    "src/features/equipment.luau", "src/features/quests.luau", "src/features/follow.luau", "src/features/memory_match.luau", "src/features/toys.luau", "src/features/field_rotation.luau", "src/features/mob_avoidance.luau", "src/integrations/init.luau", "src/integrations/websocket.luau",
    "src/utils/time.luau", "src/utils/format.luau", "src/utils/config.luau", "src/utils/autoload.luau",
    "src/library/elements/dropdown.luau", "src/library/elements/modal.luau", "src/library/render_schema.luau",
    "src/library/features/console/init.luau", "src/library/features/console/output.luau", "src/library/features/search/init.luau",
    "src/ui_modals/changelogs.luau", "src/ui_modals/memory_match.luau", "src/ui_modals/stickers.luau", "src/ui_modals/schema/stickers.luau",
    "src/checks/executor_support.luau",
    ".vscode/build.luau", ".vscode/gen_config_types.luau", ".vscode/gen_task_requires.luau",
    ".vscode/gen_types.luau", "README.md", "CONTRIBUTING.md", "darklua.json", "darklua.dev.json",
    ".github/workflows/ci.yml", ".luaurc", ".gitignore",
}

def source_notes() -> dict[str, str]:
    notes = json.loads(SOURCE_NOTES.read_text(encoding="utf-8")) if SOURCE_NOTES.exists() else {}
    if BSS_NOTES.exists():
        notes.update(json.loads(BSS_NOTES.read_text(encoding="utf-8")))
    return notes


def baseline() -> dict:
    return json.loads(BASELINE.read_text(encoding="utf-8")) if BASELINE.exists() else {}


EXECUTOR_APIS = (
    "getgenv", "getrenv", "getfenv", "setfenv", "getsenv", "getthreadidentity", "setthreadidentity",
    "hookfunction", "hookmetamethod", "getgc", "getconnections", "getupvalues", "setupvalue",
    "loadstring", "cloneref", "request", "http_request", "WebSocket", "writefile", "readfile",
    "isfile", "isfolder", "makefolder", "listfiles", "delfile", "setclipboard", "gethui",
)


def git(*args: str) -> str:
    return subprocess.check_output(["git", "-C", str(ROOT), *args], text=True).strip()


def tracked_files() -> list[str]:
    data = subprocess.check_output(["git", "-C", str(ROOT), "ls-files", "-z", "--cached", "--others", "--exclude-standard"])
    paths = sorted({p.decode("utf-8", "surrogateescape") for p in data.split(b"\0") if p})
    return [p for p in paths if p not in EXCLUDED_FILES and not p.startswith(EXCLUDED_PREFIXES) and (ROOT / p).is_file()]


def unique(values):
    return list(dict.fromkeys(values))


def human_name(value: str) -> str:
    value = re.sub(r"^\d+\.", "", value)
    value = re.sub(r"\.(?:client|server)$", "", value)
    value = value.replace("_", " ")
    value = re.sub(r"([a-z0-9])([A-Z])", r"\1 \2", value)
    return value.strip() or "init"


def png_dimensions(data: bytes) -> tuple[int, int] | None:
    if len(data) >= 24 and data[:8] == b"\x89PNG\r\n\x1a\n":
        return struct.unpack(">II", data[16:24])
    return None


def summary_for(path: str, text: str, flags: list[str], symbols: list[str], notes: dict[str, str]) -> str:
    if path in notes:
        return notes[path]
    if path in SOURCE_SUMMARIES:
        return SOURCE_SUMMARIES[path]
    if path == "README.md":
        return "Project overview, loader snippet, screenshots, contribution link and AGPL-3.0-only license notice."
    if path == "CONTRIBUTING.md":
        return "Contribution policy, including rules for AI-generated pull requests and credit."
    if path == "LICENSE":
        return "Full GNU AGPL version 3 license text used by the project."
    if path == ".gitattributes":
        return "Git attributes for repository text and line-ending handling."
    if path == ".gitignore":
        return "Ignores generated types/build output and local backup archives so private Drive records are not published."
    if path == ".luaurc":
        return "Luau strict-mode and source alias configuration for @s and @m."
    if path == "stylua.toml":
        return "StyLua formatting configuration."
    if path == "watch.fish":
        return "Fish-shell file watcher that invokes the build when source files change."
    if path == "darklua.json":
        return "Production Darklua bundle configuration: source aliases, dev=false, variable renaming and executor-compatible interpolation/optimization rules."
    if path == "darklua.dev.json":
        return "Development Darklua bundle configuration: source aliases, dev=true, non-renaming optimization and executor-compatible interpolation rules."
    if path in {"script.lua", "rewrite.lua"}:
        return "Legacy obfuscated release artifact (Luraph-protected); not a maintainable source file. The readable implementation is under src/."
    if path == "bss/sourcemap.json":
        return "Rojo-style game object tree mapping decompiled BSS scripts to Roblox services and instances."
    if path.startswith(".github/assets/"):
        return "Repository documentation image asset used by README screenshots or branding."
    if path.startswith(".github/workflows/"):
        return "GitHub Actions workflow for " + ("CI checks, build artifacts and latest live release publication" if path.endswith("ci.yml") else "manual release drafting and labeling") + "."
    if path.startswith(".github/"):
        return "Repository metadata or contribution template: " + human_name(Path(path).stem) + "."
    if path.startswith(".vscode/"):
        vscode = {
            "build.luau": "Lune build orchestrator: generates types/task imports, compiles executor-compatible dev/production Darklua bundles and publishes .lua aliases.",
            "gen_config_types.luau": "Generates strict configuration types by evaluating UI schemas with safe proxies.",
            "gen_task_requires.luau": "Generates deterministic task imports from numbered task filenames and rejects duplicate priorities.",
            "gen_types.luau": "Collects exported Luau types from src into the ignored generated src/types.luau module.",
            "exploit.types.luau": "Executor API type declarations for editor/type-checking support.",
            "extensions.json": "Recommended VS Code extensions.",
            "keybindings.json": "VS Code keybindings for development tasks.",
            "settings.json": "Workspace editor settings and Luau tooling configuration.",
        }
        return vscode.get(Path(path).name, "VS Code workspace tooling or configuration.")

    parts = path.split("/")
    stem = Path(path).stem
    name = human_name(stem)
    if path.startswith("src/"):
        if "empty" in flags:
            return f"Empty source module for {name}; no implementation is present."
        if "stub" in flags:
            return f"Stub module for {name}; currently returns a constant without registering behavior."
        if path.startswith("src/tasks/farm/"):
            return f"Farm task module for {name}; registers or implements farming behavior and checks shared state/config."
        if path.startswith("src/tasks/main/"):
            return f"Main scheduler task for {name}; registers a priority task and handles its gameplay workflow."
        if path.startswith("src/tasks/tabs/"):
            return f"Tab task wiring for {name}; connects UI/config actions to runtime task state."
        if path.startswith("src/ui_schema/"):
            return f"Declarative UI schema for {name}; defines controls, defaults, options and visibility rules."
        if path.startswith("src/ui_config_actions/"):
            return f"Config action handlers for {name}; reacts to setting changes and updates runtime/UI state."
        if path.startswith("src/ui_modals/schema/"):
            return f"Declarative modal schema for {name}; defines modal controls and generated config defaults."
        if path.startswith("src/ui_modals/"):
            return f"Modal controller for {name}; binds UI controls to config and feature state."
        if path.startswith("src/listeners/events/"):
            return f"Game event listener for {name}; updates listener state and task cancellation as needed."
        if path.startswith("src/listeners/functions/"):
            return f"Function/remote hook for {name}; observes game calls and updates listener state."
        if path.startswith("src/listeners/state/"):
            return f"Typed runtime state container for {name} events and data."
        if path.startswith("src/library/elements/"):
            return f"UI element implementation for {name}; creates and binds a reusable control."
        if path.startswith("src/library/features/"):
            return f"UI feature implementation for {name}; provides a reusable library feature or prefab."
        if path.startswith("src/movement/pathfinding/mesh_data/"):
            return f"Static pathfinding data for {name}; consumed by movement/pathfinding modules."
        if path.startswith("src/movement/pathfinding/paths/"):
            return f"Pathfinding action handler for {name}; executes a special movement/link behavior."
        if path.startswith("src/remotes/types/"):
            return f"Generated Roblox game-data type definitions for {name}."
        if path.startswith("src/remotes/"):
            return f"Remote API/type module for {name}; describes or accesses game data and remote behavior."
        if path.startswith("src/utils/constants/"):
            return f"Constant lookup data for {name}."
        if path.startswith("src/features/"):
            return f"Gameplay feature module for {name}; implements config-driven automation or state helpers."
        return f"Atlas source module for {name}" + (f"; defines {', '.join(symbols[:4])}." if symbols else ".")

    if path.startswith("bss/"):
        rel = parts[2:] if len(parts) > 2 else parts[1:]
        service = rel[0] if rel else "BSS"
        parent = rel[-2] if len(rel) > 1 else service
        context = human_name(parent)
        if "decompile-placeholder" in flags:
            return f"Game-reference script for {context} ({service}); decompilation failed, so only a placeholder is available."
        if "empty-table" in flags:
            return f"Game-reference module for {context} ({service}); contains only an empty table return and no implementation/data."
        if service == "ReplicatedFirst":
            if stem == "FieldNames":
                return "Client boot reference: field-name lookup data loaded before the game UI."
            if stem.startswith("LoadingGui"):
                return "Client boot reference: loading-screen GUI setup or initialization."
            if context == "PlaceInfo":
                return "Client boot reference: place/game metadata used during startup."
            return f"Client boot/loading reference for {name}; part of the BSS ReplicatedFirst snapshot."
        if service == "StarterGui":
            return f"Starter GUI reference script for {name}; part of the BSS client UI snapshot."
        if len(rel) >= 2 and rel[1] == "Accessories":
            return f"Accessory reference script for {context}; " + ("updates a backpack meter." if "UpdateMeter" in stem else "defines accessory data or behavior.")
        if len(rel) >= 2 and rel[1] == "Quests":
            return f"Quest definition reference for {name}; contains quest requirements, rewards or progression data."
        if len(rel) >= 2 and rel[1] == "NPCs":
            return f"NPC initialization/dialogue reference for {name}; defines NPC behavior or quest interactions."
        if len(rel) >= 2 and rel[1] == "Gui":
            return f"Game UI reference for {name}; defines GUI behavior, rendering or data."
        if len(rel) >= 2 and rel[1] == "MonsterTypes":
            return f"Monster type reference for {name}; defines monster configuration or behavior."
        if len(rel) >= 2 and rel[1] == "StatModifiers":
            return f"Stat modifier reference for {name}; defines a stat effect or modifier."
        if len(rel) >= 2 and rel[1] == "BackpackModels":
            return f"Backpack model reference for {name}; defines accessory/model behavior or data."
        if service == "Workspace" and len(rel) >= 2 and rel[1] == "Toys":
            toy = human_name(rel[2]) if len(rel) > 2 else name
            effect = {
                "ClientEffect": "client-side effect", "ServerEffect": "server-side effect",
                "Requirements": "usage requirements", "HideRequirements": "requirement visibility rules",
                "PresentRewards": "reward presentation data", "UseMessage": "usage message",
            }.get(stem, name + " behavior")
            return f"Toy reference for {toy}; defines its {effect}."
        if service == "Workspace" and len(rel) >= 2 and rel[1] == "ClassicMinigame":
            if len(rel) > 2 and rel[2] == "TycoonButtons":
                button = human_name(rel[3]) if len(rel) > 3 else name
                effect = {"Cost": "purchase cost", "Description": "description", "ActivationEffect": "activation effect", "Requirements": "purchase requirements"}.get(stem, name + " behavior")
                return f"Classic minigame tycoon button reference for {button}; defines its {effect}."
            return f"Classic minigame reference for {name}; defines minigame behavior or data."
        if len(rel) >= 2 and rel[1] == "ClientScripts":
            return f"Client-side game reference for {context}/{name}; implements or initializes client event listeners and UI behavior."
        if len(rel) >= 2 and rel[1] == "GameEffects":
            return f"Game effect reference for {context if stem == 'init' else name}; defines effect behavior or data."
        if len(rel) >= 2 and rel[1] == "LocalFX":
            return f"Client effect reference for {context if stem == 'init' else name}; defines local visual or particle behavior."
        if len(rel) >= 2 and rel[1] == "LocalAnimation":
            return f"Client animation reference for {context if stem == 'init' else name}; defines local animation behavior."
        if len(rel) >= 2 and rel[1] == "Beequips":
            return f"Beequip reference for {context if stem == 'init' else name}; defines equipment data or behavior."
        if len(rel) >= 2 and rel[1] == "Collectibles":
            return f"Collectible reference for {context if stem == 'init' else name}; defines collectible data or behavior."
        if len(rel) >= 2 and rel[1] == "StatReqs":
            return f"Stat requirement reference for {context if stem == 'init' else name}; defines requirement logic or data."
        if len(rel) >= 2 and rel[1] == "Utils":
            return f"Shared game utility for {context if stem == 'init' else name}; defines utility functions or data."
        if service == "Workspace" and len(rel) >= 2 and rel[1] == "Gates":
            return f"Gate reference for {context}; defines its {name} condition or behavior."
        if len(rel) >= 2 and rel[1] == "Stickers":
            return f"Sticker reference for {context if stem == 'init' else name}; defines sticker data or behavior."
        if len(rel) >= 2 and rel[1] == "ItemPackages":
            return f"Item package reference for {context if stem == 'init' else name}; defines package contents or behavior."
        if len(rel) >= 2 and rel[1] == "Buffs":
            return f"Buff reference for {context if stem == 'init' else name}; defines buff data or initialization."
        if len(rel) >= 2 and rel[1] == "Activatables":
            return f"Activatable reference for {context if stem == 'init' else name}; defines button or interaction behavior."
        if len(rel) >= 2 and rel[1] == "DigitalBeeQuests":
            return f"Digital Bee quest reference for {context if stem == 'init' else name}; defines quest/puzzle data or behavior."
        if len(rel) >= 2 and rel[1] == "BundleTypes":
            return f"Bundle reference for {context if stem == 'init' else name}; defines catalog or bundle data."
        if len(rel) >= 2 and rel[1] == "Collectors":
            return f"Collector reference for {context if stem == 'init' else name}; defines collector behavior or data."
        if len(rel) >= 2 and rel[1] == "RepeatQuests":
            return f"Repeatable quest reference for {context if stem == 'init' else name}; defines quest requirements or progression."
        if len(rel) >= 2 and rel[1] == "ShopTools":
            return f"Shop tool reference for {context if stem == 'init' else name}; defines shop data or behavior."
        if len(rel) >= 2 and rel[1] == "Trading":
            return f"Trading reference for {context if stem == 'init' else name}; defines trade data or behavior."
        if "client-script" in flags:
            return f"Client script reference for {context}/{name} under {service}; runs client-side behavior."
        if "server-script" in flags:
            return f"Server script reference for {context}/{name} under {service}; runs server-side behavior."
        if symbols:
            return f"BSS module for {context if stem == 'init' else name} under {service}; defines {', '.join(symbols[:4])}."
        if "data-table" in flags:
            return f"BSS reference data module for {context if stem == 'init' else name} under {service}; returns a static table."
        return f"BSS game-reference module for {context if stem == 'init' else name} under {service}."
    return f"Repository file for {name}."


def analyze(path: str, notes: dict[str, str]) -> dict:
    file = ROOT / path
    data = file.read_bytes()
    is_binary = b"\0" in data or path.lower().endswith(".png")
    text = "" if is_binary else data.decode("utf-8", errors="replace")
    lines = text.splitlines() if text else []
    is_luau = path.endswith((".luau", ".lua"))
    is_obfuscated = path in {"script.lua", "rewrite.lua"} or "Luraph Obfuscator" in text[:400]
    scan_text = text[:400] if is_obfuscated else text if is_luau or len(text) < 100_000 else ""
    flags = []
    if not data:
        flags.append("empty")
    if "Script failed to decompile or ignored" in text:
        flags.append("decompile-placeholder")
    if is_obfuscated:
        flags.append("obfuscated")
    if "Auto-generated" in text[:500] or path == "src/core/config.types.luau" or path.startswith("src/remotes/types/"):
        flags.append("generated")
    if re.search(r"\b(?:TODO|FIXME|XXX|HACK)\b", scan_text, re.I):
        flags.append("todo")
    if len(data) > 100_000:
        flags.append("large")
    if is_luau and not is_obfuscated and text.strip() and re.fullmatch(r"\s*(--[^\n]*\n)*\s*return\s+(?:true|false|\{\s*\})\s*", text, re.S):
        flags.append("stub")
    if path.startswith("bss/"):
        flags.append("game-reference")
        if path.endswith(".client.luau"):
            flags.append("client-script")
        elif path.endswith(".server.luau"):
            flags.append("server-script")
        if re.fullmatch(r"\s*(--[^\n]*\n)*\s*return\s*\{\s*\}\s*;?\s*", text, re.S):
            flags.append("empty-table")
        elif re.search(r"(?m)^\s*return\s*\{", scan_text):
            flags.append("data-table")
    elif path.startswith("src/"):
        flags.append("atlas-source")

    functions = unique(re.findall(r"(?m)^\s*(?:(?:local|const)\s+)?function\s+([A-Za-z_][\w.:]*)", scan_text))
    functions += unique(re.findall(r"(?m)^\s*(?:local|const)\s+([A-Za-z_][\w.]*)\s*=\s*function", scan_text))
    functions = unique(functions)
    types = unique(re.findall(r"(?m)^\s*(?:export\s+)?type\s+([A-Za-z_]\w*)", scan_text))
    requires = unique(re.findall(r"require\s*\(?\s*[\"']([^\"']+)[\"']", scan_text))
    if path.startswith("bss/"):
        requires += unique(re.findall(r"require\s*\(\s*((?:game|script)\.[A-Za-z_][\w.]*)", scan_text))
        requires = unique(requires)
    services = unique(re.findall(r"(?:GetService|\bgs)\s*\(?\s*[\"']([^\"']+)[\"']", scan_text))
    apis = [api for api in EXECUTOR_APIS if re.search(r"\b" + re.escape(api) + r"\b", scan_text)]
    if apis:
        flags.append("executor-api")
    if re.search(r"\b(?:HttpGet|HttpPost|request|http_request|WebSocket)\b", scan_text):
        flags.append("network")
    if re.search(r"\b(?:writefile|readfile|isfile|isfolder|makefolder|listfiles|delfile)\b", scan_text):
        flags.append("filesystem")
    if re.search(r"\b_G\b|\bgetgenv\b|\bgetrenv\b", scan_text):
        flags.append("global-state")
    if re.search(r"while\s+true\s+do", scan_text):
        flags.append("infinite-loop")

    exports = []
    return_match = list(re.finditer(r"(?m)^return\s*\{", scan_text))
    if return_match:
        tail = scan_text[return_match[-1].start():]
        exports = unique(re.findall(r"(?m)^\s*([A-Za-z_]\w*)\s*=\s*[A-Za-z_]", tail))[:40]
    table_entries = len(re.findall(r"(?m)^\s*\[\d+\]\s*=", scan_text))
    comments = []
    for line in lines[:25]:
        stripped = line.strip()
        if stripped.startswith("--") and not stripped.startswith(("--!", "-- stylua", "-- Auto-generated")):
            value = stripped.lstrip("- ")
            if value and value not in comments:
                comments.append(value)
        if len(comments) >= 3:
            break

    result = {
        "path": path,
        "bytes": len(data),
        "lines": len(lines),
        "sha256": hashlib.sha256(data).hexdigest(),
        "kind": "binary" if is_binary else "text",
        "summary": summary_for(path, text, flags, functions or types, notes),
        "review": "manual" if path in MANUAL_REVIEWED else "documented" if path in notes else "static",
        "functions": functions[:60],
        "types": types[:60],
        "requires": requires[:80],
        "services": services[:40],
        "exports": exports,
        "executor_apis": apis,
        "table_entries": table_entries,
        "flags": flags,
        "comments": comments,
    }
    if path.endswith(".png"):
        result["dimensions"] = png_dimensions(data)
    if path == "bss/sourcemap.json":
        try:
            tree = json.loads(text)
            classes = collections.Counter()
            file_paths = []
            def visit(node):
                classes[node.get("className", "unknown")] += 1
                file_paths.extend(node.get("filePaths", []))
                for child in node.get("children", []):
                    visit(child)
            visit(tree)
            result["sourcemap"] = {"nodes": sum(classes.values()), "classes": dict(classes), "file_paths": len(file_paths)}
        except (json.JSONDecodeError, AttributeError):
            result["flags"].append("invalid-json")
    return result


def render_markdown(records: list[dict], head: str) -> str:
    counts = collections.Counter(r["flags"][0] if r["flags"] else "other" for r in records)
    flags = collections.Counter(flag for r in records for flag in r["flags"])
    categories = collections.Counter(r["path"].split("/")[0] if "/" in r["path"] else "root" for r in records)
    duplicate_groups = collections.Counter(r["sha256"] for r in records)
    output = [
        "# Atlas BSS — Complete File Index",
        "",
        f"Baseline commit: `{head}`. This index covers **{len(records)} Git-tracked or new nonignored project files**; Git metadata, audit tooling and tests are excluded.",
        "",
        "## How to use this file",
        "- Search for a path with `grep -n 'src/core/manager.luau' FILE_INDEX.md`.",
        "- `audit/index.json` contains the same data in machine-readable form, including full hashes and duplicate references.",
        "- `review: manual` means the file was read directly; `documented` means a substantive source note was authored from a full static scan; `static` means path/content-based classification only.",
        "- `game-reference` files under `bss/` are a decompiled snapshot, not Atlas application source. They are indexed but preserved.",
        "- Root `script.lua` and `rewrite.lua` are obfuscated legacy artifacts; rewrites target readable `src/` and are rebuilt through Darklua.",
        "- Regenerate with `python3 tools/index_repository.py`; check freshness with `python3 tools/index_repository.py --check`.",
        "",
        "## Inventory",
        f"- Atlas source files: **{flags['atlas-source']}**",
        f"- BSS reference files: **{flags['game-reference']}**",
        f"- Decompilation placeholders: **{flags['decompile-placeholder']}**",
        f"- Decompilation empty-table modules: **{flags['empty-table']}**",
        f"- Empty source modules: **{sum('empty' in r['flags'] and r['path'].startswith('src/') for r in records)}**",
        f"- Source stub modules: **{sum('stub' in r['flags'] and r['path'].startswith('src/') for r in records)}**",
        f"- Files containing TODO/FIXME markers: **{flags['todo']}**",
        f"- Exact duplicate content groups: **{sum(n > 1 for n in duplicate_groups.values())}**",
        f"- Total bytes: **{sum(r['bytes'] for r in records):,}**",
        "",
        "## Top-level groups",
    ]
    for key, count in sorted(categories.items()):
        output.append(f"- `{key}`: {count} files")
    output.extend(["", "## Duplicate groups", ""])
    grouped = collections.defaultdict(list)
    for record in records:
        grouped[record["sha256"]].append(record["path"])
    for paths in sorted((group for group in grouped.values() if len(group) > 1), key=lambda group: (-len(group), group[0])):
        output.append(f"- **{len(paths)} copies** — representative: `{paths[0]}`; SHA: `{hashlib.sha256((ROOT / paths[0]).read_bytes()).hexdigest()[:12]}`.")
    output.extend(["", "## Per-file notes", ""])

    current_group = None
    for record in records:
        path = record["path"]
        group = path.split("/")[0] if "/" in path else "root"
        if group != current_group:
            current_group = group
            output.extend([f"### {group}", ""])
        details = []
        if record["functions"]:
            details.append("functions: " + ", ".join(record["functions"][:8]))
        if record["types"]:
            details.append("types: " + ", ".join(record["types"][:8]))
        if record["requires"]:
            details.append("requires: " + ", ".join(record["requires"][:6]))
        if record["services"]:
            details.append("services: " + ", ".join(record["services"][:6]))
        if record["exports"]:
            details.append("exports: " + ", ".join(record["exports"][:10]))
        if record["executor_apis"]:
            details.append("executor APIs: " + ", ".join(record["executor_apis"][:10]))
        if record.get("duplicate_count"):
            details.append(f"identical copies: {record['duplicate_count']}")
        if record.get("duplicate_of"):
            details.append("identical to: " + record["duplicate_of"])
        if record.get("dimensions"):
            details.append("image: %dx%d" % tuple(record["dimensions"]))
        if record.get("sourcemap"):
            details.append("sourcemap: %d nodes, %d file paths" % (record["sourcemap"]["nodes"], record["sourcemap"]["file_paths"]))
        if record["table_entries"]:
            details.append(f"indexed table entries: {record['table_entries']}")
        flags = ", ".join(record["flags"]) or "none"
        output.append(f"- `{path}` — {record['summary']} **{record['lines']} lines / {record['bytes']:,} bytes**; review: {record['review']}; flags: {flags}; SHA: `{record['sha256'][:12]}`.")
        if details:
            output.append("  - " + "; ".join(details) + ".")
    return "\n".join(output) + "\n"


def build() -> tuple[str, str]:
    notes = source_notes()
    paths = tracked_files()
    source_paths = {path for path in paths if path.startswith("src/")}
    missing = sorted(source_paths - notes.keys())
    extra = sorted(path for path in notes if path.startswith("src/") and path not in source_paths)
    if missing or extra:
        raise ValueError(f"Source notes mismatch; missing={missing}, stale={extra}")
    records = [analyze(path, notes) for path in paths]
    groups = collections.defaultdict(list)
    for record in records:
        groups[record["sha256"]].append(record["path"])
    for record in records:
        copies = groups[record["sha256"]]
        if len(copies) > 1:
            record["duplicate_of"] = copies[0] if copies[0] != record["path"] else None
            record["duplicate_count"] = len(copies)
    base = baseline()
    head = base.get("commit") or git("rev-parse", "HEAD")
    branch = base.get("branch") or git("branch", "--show-current")
    markdown = render_markdown(records, head)
    payload = {"commit": head, "branch": branch, "file_count": len(records), "files": records}
    return markdown, json.dumps(payload, ensure_ascii=False, indent=2) + "\n"


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="fail if generated index files are stale")
    args = parser.parse_args()
    markdown, payload = build()
    if args.check:
        if not INDEX_MD.exists() or not INDEX_JSON.exists():
            print("Index files are missing; run python3 tools/index_repository.py")
            return 1
        if INDEX_MD.read_text() != markdown or INDEX_JSON.read_text() != payload:
            print("Index is stale; run python3 tools/index_repository.py")
            return 1
        print("Index is current.")
        return 0
    INDEX_JSON.parent.mkdir(parents=True, exist_ok=True)
    INDEX_MD.write_text(markdown, encoding="utf-8")
    INDEX_JSON.write_text(payload, encoding="utf-8")
    print(f"Indexed {json.loads(payload)['file_count']} files into FILE_INDEX.md and audit/index.json")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
