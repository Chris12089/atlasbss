local Store = require("../src/utils/autoload_store")

local disk = {
	["101"] = { "profile-101", "Alice" },
}

local function read_map()
	local result = {}
	for key, entry in pairs(disk) do
		result[key] = { entry[1], entry[2] }
	end
	return result
end

local function write_map(map)
	disk = map
	return true
end

local first_snapshot = read_map()
local second_snapshot = read_map()
assert(not second_snapshot["202"])

assert(Store.Update(read_map, write_map, function(map)
	map["202"] = { "profile-202", "Bob" }
end))

assert(Store.Update(read_map, write_map, function(map)
	map["101"] = { "new-profile", "Alice" }
end))

assert(first_snapshot["101"][1] == "profile-101")
assert(disk["101"][1] == "new-profile")
assert(disk["202"][1] == "profile-202")

local wrote = false
local ok, err = Store.Update(function()
	return nil, "Invalid autoload JSON"
end, function()
	wrote = true
	return true
end, function()
	error("Edit must not run after read failure")
end)
assert(not ok and err == "Invalid autoload JSON" and not wrote)

local missing = Store.Read(function() return false end, function() error("Unexpected read") end, function() end, "file")
assert(type(missing) == "table" and next(missing) == nil)

local invalid = Store.Read(function() return true end, function() return "[1]" end, function() return {} end, "file")
assert(invalid == nil)

local decoded = Store.Read(function() return true end, function() return "{}" end, function()
	return { ["101"] = { "profile-101", "Alice" }, invalid = false }
end, "file")
assert(decoded["101"][1] == "profile-101")
assert(decoded.invalid == nil)

print("Autoload store tests passed")
