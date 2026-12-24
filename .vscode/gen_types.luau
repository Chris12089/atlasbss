--!nocheck
--made with ai cause who can bother writing this
local fs = require("@lune/fs")

local SRC_DIR = "src"
local OUTPUT_PATH = "src/types.luau"

local function find_source_files(dir: string, results: { string })
	for _, entry in fs.readDir(dir) do
		local full_path = `{dir}/{entry}`

		if fs.isDir(full_path) then
			find_source_files(full_path, results)
		elseif full_path ~= OUTPUT_PATH and entry:match("%.luau?$") then
			table.insert(results, full_path)
		end
	end
end

local function match_long_bracket_end(src: string, pos: number): number?
	local eqs = src:match("^%[(=*)%[", pos)
	if not eqs then
		return nil
	end
	local close = `]{eqs}]`
	local _, end_pos = src:find(close, pos + #eqs + 2, true)
	return if end_pos then end_pos + 1 else #src + 1
end

local function next_nonempty_line_starts_continuation(src: string, pos: number): boolean
	local len = #src
	while pos <= len do
		local line_end = src:find("\n", pos, true) or (len + 1)
		local line = src:sub(pos, line_end - 1)
		local trimmed = line:match("^%s*(.-)%s*$")

		if trimmed ~= "" and not trimmed:match("^%-%-") then
			local first = trimmed:sub(1, 1)
			return first == "|" or first == "&"
		end

		pos = line_end + 1
	end
	return false
end

local function extract_export_types(src: string): { string }
	local results: { string } = {}
	local len = #src
	local i = 1
	local at_line_start = true

	while i <= len do
		local ch = src:sub(i, i)

		-- Skip block comments --[[ ... ]] / --[=[ ... ]=]
		if src:sub(i, i + 1) == "--" then
			local long_end = match_long_bracket_end(src, i + 2)
			if long_end then
				i = long_end
				at_line_start = false
				continue
			end

			local nl = src:find("\n", i + 2, true)
			i = if nl then nl + 1 else len + 1
			at_line_start = true
			continue
		end

		-- Skip multiline string literals [[ ... ]]
		if ch == "[" then
			local long_end = match_long_bracket_end(src, i)
			if long_end then
				i = long_end
				at_line_start = false
				continue
			end
		end

		-- Match `export type` at the start of a line
		if at_line_start then
			local ws_end = src:match("^[ \t]*()", i) :: number
			if src:match("^export%s+type%f[^%w_]", ws_end) then
				local decl_start = ws_end
				local depth = 0
				local seen_equals = false
				local last_code_token = ""
				local j = decl_start

				while j <= len do
					local c = src:sub(j, j)

					-- Comments inside type declaration
					if src:sub(j, j + 1) == "--" then
						local long_end = match_long_bracket_end(src, j + 2)
						if long_end then
							j = long_end
							continue
						end

						local nl = src:find("\n", j + 2, true)
						j = if nl then nl else len + 1
						continue
					end

					-- Quoted string literals (e.g., kind: "add_node")
					if c == '"' or c == "'" then
						local quote = c
						j += 1
						while j <= len do
							local sc = src:sub(j, j)
							if sc == "\\" then
								j += 2
							elseif sc == quote then
								j += 1
								break
							else
								j += 1
							end
						end
						last_code_token = quote
						continue
					end

					-- Skip function arrow `->` so `>` does not affect depth
					if src:sub(j, j + 1) == "->" then
						last_code_token = "->"
						j += 2
						continue
					end

					if c == "{" or c == "(" or c == "[" or c == "<" then
						depth += 1
						last_code_token = c
					elseif c == "}" or c == ")" or c == "]" or c == ">" then
						if depth > 0 then
							depth -= 1
						end
						last_code_token = c
					elseif c == "=" and depth == 0 then
						seen_equals = true
						last_code_token = "="
					elseif c == "\n" then
						if seen_equals and depth == 0 then
							local continues = last_code_token == "="
								or last_code_token == "|"
								or last_code_token == "&"
								or last_code_token == "->"
								or next_nonempty_line_starts_continuation(src, j + 1)

							if not continues then
								break
							end
						end
					elseif not c:match("%s") then
						last_code_token = c
					end

					j += 1
				end

				local block = src:sub(decl_start, j - 1):gsub("%f[%w_]Types%.", ""):gsub("%s+$", "")

				table.insert(results, block)
				i = j + 1
				at_line_start = true
				continue
			end
		end

		if ch == "\n" then
			at_line_start = true
		elseif ch ~= " " and ch ~= "\t" and ch ~= "\r" then
			at_line_start = false
		end

		i += 1
	end

	return results
end

local files: { string } = {}
find_source_files(SRC_DIR, files)
table.sort(files)

local out = {
	"-- Auto-generated; do not edit manually",
}

for _, path in files do
	local content = fs.readFile(path)
	local types = extract_export_types(content)

	if #types > 0 then
		table.insert(out, `\n-- {path}`)
		table.insert(out, table.concat(types, "\n\n"))
	end
end

table.insert(out, "\nreturn true")
local result = table.concat(out, "\n")

if not fs.isFile(OUTPUT_PATH) or fs.readFile(OUTPUT_PATH) ~= result then
	fs.writeFile(OUTPUT_PATH, result)
end
