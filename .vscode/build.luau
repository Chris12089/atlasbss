--!nocheck
local fs = require("@lune/fs")
local luau = require("@lune/luau")
local process = require("@lune/process")

-- const is a newer contextual Luau keyword; publish equivalent local bindings
-- so executors that understand the rest of Luau can still compile the bundle.
local function executor_locals(code: string): string
	local reserved = {
		["and"] = true, ["break"] = true, ["do"] = true, ["else"] = true,
		["elseif"] = true, ["end"] = true, ["export"] = true, ["false"] = true,
		["for"] = true, ["function"] = true, ["if"] = true, ["in"] = true,
		["local"] = true, ["nil"] = true, ["not"] = true, ["or"] = true,
		["repeat"] = true, ["return"] = true, ["then"] = true, ["true"] = true,
		["type"] = true, ["until"] = true, ["while"] = true,
	}
	local function long_end(position: number): number?
		local equals = code:match("^%[(=*)%[", position)
		if equals == nil then return nil end
		local _, finish = code:find("]" .. equals .. "]", position + #equals + 2, true)
		return finish or #code
	end
	local function quoted_end(position: number): number
		local quote = code:sub(position, position)
		local j = position + 1
		while j <= #code do
			local c = code:sub(j, j)
			if c == "\\" then
				j += 2
			elseif c == quote then
				return j
			else
				j += 1
			end
		end
		return #code
	end
	local function statement_start(previous: string): boolean
		if previous == "" or previous == ";" or previous == ")" or previous == "}" or previous == "]" or previous == "?" or previous == ">" or previous == "<literal>" then
			return true
		end
		if previous == "do" or previous == "then" or previous == "else" or previous == "repeat" or previous == "end" then
			return true
		end
		if previous == "true" or previous == "false" or previous == "nil" then
			return true
		end
		return previous:match("^[A-Za-z_][A-Za-z_0-9]*$") ~= nil and not reserved[previous]
	end
	local parts = {}
	local copied = 1
	local previous = ""
	local i = 1
	while i <= #code do
		local c = code:sub(i, i)
		if code:sub(i, i + 1) == "--" then
			local finish = long_end(i + 2)
			if not finish then
				finish = code:find("\n", i + 2, true) or #code + 1
			end
			i = finish + 1
		elseif c == '"' or c == "'" or c == "`" then
			i = quoted_end(i) + 1
			previous = "<literal>"
		elseif c == "[" and long_end(i) then
			i = long_end(i) + 1
			previous = "<literal>"
		elseif c:match("[A-Za-z_]") then
			local token = code:match("^[A-Za-z_][A-Za-z_0-9]*", i)
			local finish = i + #token
			if token == "const" and statement_start(previous) then
				local j = finish
				while j <= #code and code:sub(j, j):match("%s") do j += 1 end
				local next_token = code:match("^[A-Za-z_][A-Za-z_0-9]*", j)
				if next_token and (not reserved[next_token] or next_token == "function") then
					table.insert(parts, code:sub(copied, i - 1))
					table.insert(parts, "local")
					copied = finish
				end
			end
			previous = token
			i = finish
		elseif c:match("[0-9]") then
			local token = code:match("^[A-Za-z_0-9.]+", i)
			previous = "<literal>"
			i += #token
		elseif c:match("%s") then
			i += 1
		else
			previous = c
			i += 1
		end
	end
	table.insert(parts, code:sub(copied))
	return table.concat(parts)
end

local function run(cmd: string, args: { string })
	-- stylua: ignore start
	local res = process.exec(cmd, args, { stdio = "inherit" })
	if not res.ok then process.exit(res.code) end
end

run("lune", {
	"run",
	".vscode/gen_config_types.luau",
	"src/ui_schema",
	"src/core/config.types.luau",
	"src/ui_modals/schema/blooms.luau",
	"src/ui_modals/schema/duped_tokens.luau",
	"src/ui_modals/schema/lobs.luau",
	"src/ui_modals/schema/materials.luau",
	"src/ui_modals/schema/memory_match.luau",
	"src/ui_modals/schema/petals.luau",
	"src/ui_modals/schema/smiley.luau",
	"src/ui_modals/schema/stickers.luau",
	"src/ui_modals/schema/amulets.luau",
	"src/ui_modals/schema/planter_rewards.luau",
	"src/ui_modals/schema/token_priority.luau",
	"src/ui_modals/schema/quest_priority.luau",
})
run("stylua", { "src/core/config.types.luau" })
run("lune", { "run", ".vscode/gen_types.luau" })
run("lune", { "run", ".vscode/gen_task_requires.luau" })

run("darklua", { "process", "-c", "darklua.dev.json", "src/main.luau", "dist/dev.luau" })
run("darklua", { "process", "-c", "darklua.json", "src/main.luau", "dist/script.luau" })

local outputs = { "dist/dev.luau", "dist/script.luau" }
if fs.isFile("priv/mesh_editor/main.luau") then
	run("darklua", { "process", "-c", "darklua.dev.json", "priv/mesh_editor/main.luau", "dist/mesh_editor.luau" })
	table.insert(outputs, "dist/mesh_editor.luau")
end

for _, path in outputs do
	local code = executor_locals(fs.readFile(path))
	-- The analyzer needs the literal service path; executor bundles use a clone
	-- when available. Match renamed locals as well as readable development names.
	local clone_storage = '%1(cloneref and cloneref(game:GetService("ReplicatedStorage")) or game:GetService("ReplicatedStorage"))'
	local replacements = 0
	local count
	code, count = code:gsub(
		'(%f[%a_]local%s+[A-Za-z_][A-Za-z_0-9]*%s*=%s*)game:GetService%s*%(%s*"ReplicatedStorage"%s*%)',
		clone_storage
	)
	replacements += count
	code, count = code:gsub(
		'(%f[%a_]local%s+[A-Za-z_][A-Za-z_0-9]*%s*=%s*)game:GetService%s*"ReplicatedStorage"',
		clone_storage
	)
	replacements += count
	if path ~= "dist/mesh_editor.luau" then
		assert(replacements > 0, `ReplicatedStorage clone was not applied to {path}`)
	end
	code = code:gsub("\n[ \t]*\n[ \t\n]*", "\n\n")
	code = code:gsub("[ \t]+\n", "\n")
	assert(#luau.compile(code) > 0, `Failed to compile {path}`)
	fs.writeFile(path, code)
end

-- Keep the readable Luau outputs and publish executor-friendly .lua aliases.
fs.writeFile("dist/script.lua", fs.readFile("dist/script.luau"))
fs.writeFile("dist/dev.lua", fs.readFile("dist/dev.luau"))
