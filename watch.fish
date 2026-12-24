#!/usr/bin/fish
clear

watchexec -w src -w priv/mesh_editor \
	-i src/types.luau \
	-i src/tasks/setup.luau \
	-i src/core/config.types.luau \
	-d 200ms --shell=fish -- 'lune run .vscode/build.luau'