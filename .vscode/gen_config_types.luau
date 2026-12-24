--!nocheck
--made with ai cause who can bother writing this
local fs = require("@lune/fs")
local luau = require("@lune/luau")
local process = require("@lune/process")

local schema_path = process.args[1]
local output_path = process.args[2]

local proxies: { [any]: boolean } = setmetatable({}, { __mode = "k" })
local loaded_modules: { [string]: any } = {}

local builders = {
	Tab = function(title, icon, children)
		return { "tab", title, icon, children }
	end,
	NavBar = function(title, children)
		return { "navbar", title, children }
	end,
	Folder = function(title, children, options)
		return { "folder", title, children, options }
	end,
	Space = function(height)
		return { "space", height }
	end,
	Label = function(text, id)
		return { "label", text, id }
	end,
	Button = function(title, id, options)
		return { "button", title, id, options }
	end,
	Switch = function(title, id, default, options)
		return { "switch", title, id, default, options }
	end,
	Dropdown = function(title, id, values, default, options)
		return { "dropdown", title, id, values, default, options }
	end,
	Slider = function(title, id, min, max, default, options)
		return { "slider", title, id, min, max, default, options }
	end,
	TextBox = function(title, id, default, options)
		return { "textbox", title, id, default, options }
	end,
	ColorPicker = function(title, id, default, options)
		return { "colorpicker", title, id, default, options }
	end,
}

local proxy_mt
local function make_proxy(overrides: { [string]: any }?): any
	local proxy = {}
	proxies[proxy] = true
	if overrides then
		return setmetatable(proxy, {
			__index = function(_, key)
				if overrides[key] ~= nil then
					return overrides[key]
				end
				return make_proxy()
			end,
			__call = function()
				return make_proxy()
			end,
			__tostring = function()
				return ""
			end,
			__concat = function()
				return ""
			end,
			__len = function()
				return 0
			end,
			__add = function()
				return 0
			end,
			__sub = function()
				return 0
			end,
			__mul = function()
				return 0
			end,
			__div = function()
				return 0
			end,
			__unm = function()
				return 0
			end,
			__iter = function()
				return function()
					return nil
				end
			end,
		})
	end
	return setmetatable(proxy, proxy_mt)
end

proxy_mt = {
	__index = function()
		return make_proxy()
	end,
	__call = function()
		return make_proxy()
	end,
	__tostring = function()
		return ""
	end,
	__concat = function()
		return ""
	end,
	__len = function()
		return 0
	end,
	__add = function()
		return 0
	end,
	__sub = function()
		return 0
	end,
	__mul = function()
		return 0
	end,
	__div = function()
		return 0
	end,
	__unm = function()
		return 0
	end,
	__iter = function()
		return function()
			return nil
		end
	end,
}

local function make_color3(r: number, g: number, b: number): any
	local color = { __color3 = true, R = r, G = g, B = b }
	return setmetatable(color, {
		__index = {
			ToHex = function(self: any)
				return string.format(
					"%02X%02X%02X",
					math.floor(self.R * 255 + 0.5),
					math.floor(self.G * 255 + 0.5),
					math.floor(self.B * 255 + 0.5)
				)
			end,
			FromRGB = function(_: any, r8: number, g8: number, b8: number)
				return make_color3(r8 / 255, g8 / 255, b8 / 255)
			end,
			FromHSV = function(_: any, h: number, s: number, v: number)
				local c = v * s
				local x = c * (1 - math.abs((h * 6) % 2 - 1))
				local m = v - c
				local r, g, b
				if h < 1 / 6 then
					r, g, b = c, x, 0
				elseif h < 2 / 6 then
					r, g, b = x, c, 0
				elseif h < 3 / 6 then
					r, g, b = 0, c, x
				elseif h < 4 / 6 then
					r, g, b = 0, x, c
				elseif h < 5 / 6 then
					r, g, b = x, 0, c
				else
					r, g, b = c, 0, x
				end
				return make_color3(r + m, g + m, b + m)
			end,
			FromHex = function(_: any, hex: string)
				hex = string.gsub(hex, "^#?", "")
				if #hex == 3 then
					hex = string.gsub(hex, "(.)", "%1%1")
				end
				if #hex ~= 6 then
					return make_color3(0, 0, 0)
				end
				return make_color3(
					tonumber(string.sub(hex, 1, 2), 16) / 255,
					tonumber(string.sub(hex, 3, 4), 16) / 255,
					tonumber(string.sub(hex, 5, 6), 16) / 255
				)
			end,
			Lerp = function(self: any, other: any, alpha: number)
				return make_color3(
					self.R + (other.R - self.R) * alpha,
					self.G + (other.G - self.G) * alpha,
					self.B + (other.B - self.B) * alpha
				)
			end,
			ToHSV = function(self: any)
				local r, g, b = self.R, self.G, self.B
				local mx = math.max(r, g, b)
				local mn = math.min(r, g, b)
				local d = mx - mn
				local h = 0
				if d ~= 0 then
					if mx == r then
						h = (((g - b) / d) % 6) / 6
					elseif mx == g then
						h = ((b - r) / d + 2) / 6
					else
						h = ((r - g) / d + 4) / 6
					end
				end
				local s = if mx == 0 then 0 else d / mx
				return h, s, mx
			end,
		},
	})
end

local color3_stub = make_proxy({
	fromRGB = function(r8: number, g8: number, b8: number)
		return make_color3(r8 / 255, g8 / 255, b8 / 255)
	end,
	fromHSV = function(h: number, s: number, v: number)
		return make_color3(0, 0, 0):FromHSV(h, s, v)
	end,
	fromHex = function(hex: string)
		return make_color3(0, 0, 0):FromHex(hex)
	end,
	new = function(r: number, g: number, b: number)
		return make_color3(r or 0, g or 0, b or 0)
	end,
})

local function load_luau_file(path: string): any
	local source = fs.readFile(path)
	source = string.gsub(source, "(%f[%w_])const(%f[^%w_])", "local")
	source = "setmetatable(getfenv(1), { __index = __env_fallback }); " .. source

	local env = {
		__env_fallback = function()
			return make_proxy()
		end,
		table = table,
		string = string,
		math = math,
		ipairs = ipairs,
		pairs = pairs,
		next = next,
		select = select,
		tostring = tostring,
		tonumber = tonumber,
		type = type,
		pcall = pcall,
		error = error,
		assert = assert,
		print = print,
		-- Roblox globals
		game = make_proxy(),
		workspace = make_proxy(),
		script = make_proxy(),
		Enum = make_proxy(),
		Instance = make_proxy(),
		Color3 = color3_stub,
		BrickColor = make_proxy(),
		Vector2 = make_proxy(),
		Vector3 = make_proxy(),
		UDim = make_proxy(),
		UDim2 = make_proxy(),
		CFrame = make_proxy(),
		TweenInfo = make_proxy(),
		NumberRange = make_proxy(),
		NumberSequence = make_proxy(),
		NumberSequenceKeypoint = make_proxy(),
		ColorSequence = make_proxy(),
		ColorSequenceKeypoint = make_proxy(),
		Rect = make_proxy(),
		Ray = make_proxy(),
		Region3 = make_proxy(),
		PhysicalProperties = make_proxy(),
		Font = make_proxy(),
		Random = make_proxy(),
		OverlapParams = make_proxy(),
		RaycastParams = make_proxy(),
		SharedTable = make_proxy(),
		task = make_proxy(),
		tick = function()
			return 0
		end,
		time = function()
			return 0
		end,
		elapsedTime = function()
			return 0
		end,
		wait = function()
			return 0
		end,
		delay = function() end,
		spawn = function() end,
		warn = function() end,
		-- Executor globals
		cloneref = function(obj)
			return obj
		end,
		getgenv = function()
			return {}
		end,
		getrenv = function()
			return {}
		end,
		gethui = function()
			return make_proxy()
		end,
		isfolder = function()
			return false
		end,
		makefolder = function() end,
		delfolder = function() end,
		listfiles = function()
			return {}
		end,
		isfile = function()
			return false
		end,
		readfile = function()
			return "{}"
		end,
		writefile = function() end,
		appendfile = function() end,
		delfile = function() end,
		loadstring = function()
			return function() end
		end,
		request = make_proxy(),
		http_request = make_proxy(),
		Drawing = make_proxy(),
		syn = make_proxy(),
		fluxus = make_proxy(),
		require = function(target: any)
			if type(target) ~= "string" then
				return make_proxy()
			end
			if target == "@s/types" then
				return make_proxy()
			end

			local resolved = string.gsub(target, "^@s/", "src/")
			if resolved == "src/ui_schema/builder" or resolved == "src/ui_schema/builder.luau" then
				return builders
			end

			if loaded_modules[resolved] ~= nil then
				return loaded_modules[resolved]
			end

			local file_path = if fs.isFile(resolved)
				then resolved
				elseif fs.isFile(resolved .. ".luau") then resolved .. ".luau"
				elseif fs.isFile(resolved .. "/init.luau") then resolved .. "/init.luau"
				else nil

			if file_path then
				local mod = load_luau_file(file_path)
				loaded_modules[resolved] = mod
				return mod
			end

			return make_proxy()
		end,
	}

	local bytecode = luau.compile(source)
	local fn = luau.load(bytecode, {
		debugName = path,
		environment = env,
		injectGlobals = true,
	})

	return fn()
end

local function is_real_table(v: any): boolean
	return type(v) == "table" and not proxies[v]
end

local function infer_dropdown_type(values: any, default: any, options: any): string
	if (is_real_table(options) and (options.Multiple == true or options.Blacklist == true)) or is_real_table(default) then
		return "{ [string]: boolean? }"
	end

	local list = if is_real_table(values) and #values > 0
		then values
		elseif is_real_table(options) and is_real_table(options.Values) and #options.Values > 0 then options.Values
		else nil

	if list then
		local literals = {}
		for _, v in ipairs(list) do
			if type(v) == "string" then
				table.insert(literals, string.format("%q", v))
			elseif type(v) == "number" then
				table.insert(literals, tostring(v))
			else
				return "string"
			end
		end
		return table.concat(literals, " | ")
	end

	return "string"
end

local function format_key(id: string): string
	if string.match(id, "^[%a_][%w_]*$") then
		return id
	end
	return string.format("[%q]", id)
end

local entries: { { id: string, type_str: string } } = {}
local seen: { [string]: boolean } = {}

local function scan(node: any)
	if not is_real_table(node) then
		return
	end

	if type(node[1]) == "string" then
		local kind = node[1]

		if kind == "tab" then
			local children = node[4]
			if is_real_table(children) then
				for _, child in ipairs(children) do
					scan(child)
				end
			end
		elseif kind == "folder" or kind == "navbar" then
			local children = node[3]
			if is_real_table(children) then
				for _, child in ipairs(children) do
					scan(child)
				end
			end
		elseif
			kind == "switch"
			or kind == "dropdown"
			or kind == "slider"
			or kind == "textbox"
			or kind == "colorpicker"
		then
			local id = node[3]
			assert(type(id) == "string", `Invalid ID in schema node: {tostring(id)}`)

			local type_str: string
			if kind == "switch" then
				if node[4] == nil then
					return
				end
				type_str = "boolean"
			elseif kind == "slider" then
				local default = if node[6] ~= nil then node[6] else node[4]
				if default == nil then
					return
				end
				type_str = "number"
			elseif kind == "textbox" then
				local default = node[4]
				if default == nil then
					return
				end
				type_str = if type(default) == "number" then "number" else "string"
			elseif kind == "colorpicker" then
				local default = node[4]
				if default == nil then
					return
				end
				type_str = if is_real_table(default) and default.__color3 then "Color3" else "string"
			elseif kind == "dropdown" then
				local default = node[5]
				local opts = node[6]
				if default == nil and not (is_real_table(opts) and (opts.Multiple == true or opts.Blacklist == true)) then
					return
				end
				type_str = infer_dropdown_type(node[4], default, node[6])
			end

			assert(not seen[id], `Duplicate ID: {id}`)
			seen[id] = true
			table.insert(entries, { id = id, type_str = type_str })
		end
		return
	end

	for _, child in ipairs(node) do
		scan(child)
	end
end

if fs.isDir(schema_path) then
	local files = fs.readDir(schema_path)
	table.sort(files)

	for _, file in ipairs(files) do
		if file ~= "builder.luau" and file ~= "init.luau" and string.match(file, "%.luau?$") then
			scan(load_luau_file(`{schema_path}/{file}`))
		end
	end
else
	scan(load_luau_file(schema_path))
end

for i = 3, #process.args do
	scan(load_luau_file(process.args[i]))
end

local lines = {
	"-- Auto-generated by gen_config_types.luau. Do not edit manually.",
	"export type StateConfig = {",
}

for _, entry in ipairs(entries) do
	table.insert(lines, `\t{format_key(entry.id)}: {entry.type_str},`)
end

table.insert(lines, "}")
table.insert(lines, "")

local out_dir = string.match(output_path, "^(.*)[/\\][^/\\]+$")
if out_dir and not fs.isDir(out_dir) then
	fs.writeDir(out_dir)
end

fs.writeFile(output_path, table.concat(lines, "\n"))
print(`Generated {output_path} ({#entries} keys)`)
