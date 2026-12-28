local fs = require("@lune/fs")
local luau = require("@lune/luau")
local config = { field = "Home", quest_enabled = true, quest_blackbear = true, quest_pollen = true, quest_boosted_fields = true }
local state = { FieldName = "Home", Console = { Status = function() end, Warn = error } }
local now = 0
local done = false
local calls = 0
local route
local starts = { 7 }
local function empty() return {} end
local modules = {
	["@s/types"] = {},
	["@s/core/config"] = { State = config },
	["@s/state"] = state,
	["@s/core/manager"] = { EnabledTasks = {}, Add = function(_, fn) route = fn end },
	["@s/features/quest_fields"] = require("../src/features/quest_fields"),
	["@s/listeners/state"] = { Items = {} },
	["@s/services"] = { ReplicatedStorage = {} },
	["@s/remotes/secure_call"] = function(fn, _, data) return fn(data) end,
	["@s/movement/field"] = {
		FieldNames = { A = true, B = true, Home = true },
		ListBlue = empty, ListRed = empty, ListWhite = empty,
		Set = function(name) state.FieldName = name end,
	},
	["@s/remotes"] = {
		Cache = function() return { Quests = { Active = { { Name = "Q", StartValues = starts } } } } end,
		QuestData = { Q = { Name = "Q", NPC = "Black Bear", Tasks = function()
			calls += 1
			return { { Type = "Collect Pollen", Zone = "A" }, { Type = "Collect Pollen", Zone = "B" } }
		end } },
		QuestProgress = function(tasks, _, copy, name)
			assert(#tasks == 2 and copy ~= starts and name == nil)
			copy[1] = 0
			local progress = if done then 1 else 0
			return { { progress, 0, 20 }, { progress, 0, 10 } }
		end,
		GetBuffTile = function(name)
			if name == "B Boost" then return { TimerStart = 0, TimerDur = 3, Combo = 2 } end
		end,
	},
}
local function loadModule(path)
	local code = fs.readFile(path):gsub("%f[%a]const%f[%A]", "local")
	return luau.load(code, { environment = {
		require = function(name) return assert(modules[name], name) end,
		os = { clock = function() return now end },
		workspace = { GetServerTimeNow = function() return now end },
	} })()
end
modules["@s/features/quests"] = loadModule("src/features/quests.luau")
loadModule("src/tasks/main/39.setfield.luau")
route()
assert(state.FieldName == "B" and starts[1] == 7 and calls == 1)
route()
assert(calls == 1)
config.quest_enabled = false
route()
assert(state.FieldName == "Home")
config.quest_enabled = true
now = 4
route()
assert(state.FieldName == "A")
done = true
now = 8
route()
assert(state.FieldName == "Home" and config.field == "Home")
print("Quest routing passed")
