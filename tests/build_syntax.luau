local fs = require("@lune/fs")
local luau = require("@lune/luau")

for _, path in ipairs({ "dist/dev.luau", "dist/script.luau" }) do
	local bytecode = luau.compile(fs.readFile(path))
	assert(#bytecode > 0, path)
	print(path .. ": syntax check passed")
end
