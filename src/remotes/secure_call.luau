--!nocheck
--dont ask me to explain this, I don't know how it works and don't have time to learn, credits go to semtex: https://v3rmillion.net/threads/release-secure_call.29648/
--also deepseek changed it because it hung at args = table.pack(coroutine.yield(unpack(result, 2, result.n)))

const LAYERS = 2
const lines: { string } = {
	"return function(__renv, __func, ...)",
	"\tsetfenv(0, __renv)",
	`\tlocal function l{LAYERS}(...) return __func(...) end`,
}
for count = LAYERS - 1, 1, -1 do
	lines[#lines + 1] = `\tlocal function l{count}(...) return l{count + 1}(...) end`
end
lines[#lines + 1] = "\treturn l1(...)"
lines[#lines + 1] = "end"

const TEMPLATE = table.concat(lines, "\n")
local cache = setmetatable({}, { __mode = "k" })

local function buildArtifacts(mask: Instance, renv: { [any]: any })
	local path = mask:GetFullName()
	local ok, env: any = pcall(getsenv, mask)

	if not ok or type(env) ~= "table" then
		env = setmetatable({ script = mask }, { __index = renv, __newindex = renv })
	end

	local loader, err = loadstring(TEMPLATE, `={path}`)
	if not loader then
		error(`synthetic sentinel build failed: {err}`, 2)
	end

	setfenv(loader, env)
	return (loader :: (...any) -> ...any)()
end

return function(func: (...any) -> ...any, mask: Instance, ...: any): ...any
	assert(type(func) == "function", `invalid argument #1 to 'secure_call' (function expected, got {typeof(func)})`)
	assert(
		debug.info(func, "s") ~= "[C]",
		"invalid argument #1 to 'secure_call' (Luau closure expected, got C closure)"
	)
	assert(
		typeof(mask) == "Instance" and mask:IsA("LuaSourceContainer"),
		`invalid argument #2 to 'secure_call' (LuaSourceContainer expected, got {typeof(mask)})`
	)

	local level: number = getthreadidentity()
	local renv: { [any]: any } = getrenv()
	local cached = cache[mask]

	if not cached then
		cached = buildArtifacts(mask, renv)
		cache[mask] = cached
	end

	local sentinel = cached
	local masked: { [number]: Instance } = {}

	for index, value in debug.getupvalues(func) do
		if typeof(value) == "Instance" and value:IsA("LuaSourceContainer") then
			masked[index] = value
			debug.setupvalue(func, index, mask)
		end
	end

	local haveSavedEnv, savedThreadEnv = pcall(getfenv, 0)
	setthreadidentity(2)

	local args = table.pack(...)
	local response = table.pack(pcall(sentinel, renv, func, table.unpack(args, 1, args.n)))
	setthreadidentity(level)

	if haveSavedEnv then
		pcall(setfenv, 0, savedThreadEnv)
	end

	--only the masked ones, the function may have changed the others itself
	for index, value in masked do
		debug.setupvalue(func, index, value)
	end

	if not response[1] then
		error(response[2], 2)
	end
	return table.unpack(response, 2, response.n)
end
