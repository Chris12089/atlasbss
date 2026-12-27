# Atlas audit notes

This directory is the persistent audit record for the Atlas BSS rewrite. It is intentionally separate from the decompiled game snapshot and the generated bundles.

## Start here

- `../FEATURE_STATUS.md`: current completed work, feature-by-feature status, tests and workspace limits.
- Drive backup records are maintained separately and are not published in this public repository.
- `planter-rewards.md`: monthly reward implementation boundaries, BSS evidence and community cooldown references.
- `../FILE_INDEX.md`: searchable description for every project file, with size, line count, SHA-256 prefix, flags, symbols and duplicate references.
- `index.json`: machine-readable version of the same inventory, including full hashes and dependency symbols.
- `source-notes.json`: explicit descriptions for all 263 current Atlas source files (226 at import).
- `bss-notes.json`: deeper descriptions for the BSS modules Atlas directly depends on; all remaining reference files still have per-file static descriptions in the index.
- `baseline.json`: fixed import baseline so index freshness checks remain stable across future commits.
- `../REWRITE_PLAN.md`: completed changes, verification and remaining rewrite backlog; the latest local Lune run passed **89 tests**.

## Inventory facts

- 2,357 Git-tracked project files at import: 226 Atlas source files, 2,104 BSS reference files, 12 root files, 8 `.vscode` files and 7 `.github` files.
- Current index: 2,421 Git-tracked or new nonignored project files, including 263 Atlas source files and 2,130 BSS reference files; the fixed baseline commit remains the import commit.
- 657 BSS files are identical decompilation placeholders; 17 additional reference modules contain only `return {};` at import.
- 62 exact duplicate-content groups existed at import: 60 in BSS and 2 in Atlas source (the three empty feature modules and the six placeholder config-action modules); implemented feature modules are no longer empty.
- `script.lua` and `rewrite.lua` are Luraph-obfuscated legacy artifacts. They are indexed but not executed or treated as authoritative source.
- `src/types.luau` is generated and ignored; `dist/` is generated and ignored. `priv/` is an uninitialized Git submodule at the current HEAD and is excluded from the file index; its contents are absent.

## Review labels

- `manual`: the file was directly inspected in the working session.
- `documented`: a substantive note was authored from a full static scan and symbol/dependency extraction.
- `static`: path/content-based classification for reference files without a dedicated note; functions, dependencies and flags are still recorded.

## Commands

Run from the repository root:

```sh
python3 tools/index_repository.py
python3 tools/index_repository.py --check
lune run .vscode/build.luau
lune run tests/run.luau
stylua --check src/ tests/
```

Type checking uses the Roblox global definitions matching the installed `luau-lsp` release. CI downloads them automatically. The equivalent local command is:

```sh
luau-lsp analyze --platform roblox \
  --definitions @roblox=/path/to/globalTypes.d.luau \
  --definitions @exploit="$PWD/.vscode/exploit.types.luau" \
  --sourcemap "$PWD/bss/sourcemap.json" \
  --ignore 'bss/**' src/
```

BSS diagnostics are intentionally ignored: the decompiled reference snapshot is not Atlas application source and contains incomplete or non-strict decompiler output.
