-- Run from the repo root with lune run tests/vicious.luau
local fs = require("@lune/fs")
local luau = require("@lune/luau")
local vec = require("@lune/roblox").Vector3
local now, saved = 100, nil
local function node(name, x)
	local n = { Name = name, Parent = true, AssemblyLinearVelocity = vec.zero, Size = vec.new(2,2,2), Position = vec.new(x or 0, 0, 0) }
	function n:IsA(class) return class == "BasePart" end
	function n:FindFirstChild(key) return self[key] end
	return n
end
local world = node("workspace")
function world:GetServerTimeNow() return now end
local config = { vicious_min = 1, vicious_max = 12 }
local items = { Avoid = {} }
local state = { Root = node("Player", 100), Console = { Status = function() end } }
state.Humanoid = { Health = 100, FloorMaterial = "Grass" }
local run, event, refresh, enabled, moved
local modules = {
	["@s/services"] = {
		LocalPlayer = { UserId = 42 },
	},
	["@s/core/manager"] = {
		Add = function(_, fn) run = fn end,
		Cancel = function(_, value) enabled = value end,
	},
	["@s/core/config"] = { State = config, Subscribe = function(_, fn) refresh = fn end },
	["@s/state"] = state,
	["@s/movement/field"] = {
		Find = function(pos) return if pos.X < 0 then nil elseif pos.X < 50 then "A" else "B" end,
		Set = function(field) state.FieldName = field end,
	},
	["@s/listeners/state"] = { Items = items },
	["@s/movement"] = { FarmParticle = function(pos) moved = pos return true end },
	["@s/core/listeners"] = { Add = function() end },
	["@s/remotes"] = { Events = { ServerMonsterEvent = { OnClientEvent = {
		Connect = function(_, fn) event = fn end,
	} } } },
	["@s/types"] = {},
}
local delayed = {}
local function loadModule(path)
	return luau.load(fs.readFile(path), { environment = {
		require = function(key) return assert(modules[key], key) end,
		task = { delay = function(_, fn) table.insert(delayed, fn) end }, Vector3 = vec, workspace = world, Enum = { Material = { Air = "Air" } }, os = { clock = function() return now end },
		isfile = function() return saved ~= nil end,
		readfile = function() return saved end,
		writefile = function(_, text) saved = text end,
	} })()
end
local dailyPath = "src/features/vicious_daily.luau"
modules["@s/features/vicious_daily"] = loadModule(dailyPath)
modules["@s/features/bee_escape"] = loadModule("src/features/bee_escape.luau")
loadModule("src/tasks/main/12.vicious.luau")
assert(not enabled)
config.vicious = true
refresh()
assert(enabled and run({}) == true)
world.Particles = node("Particles")
world.Particles.WTs = node("WTs")
local thorn = node("WaitingThorn", 10)
world.Particles.WTs.WaitingThorn = thorn
assert(run({}) == "farm" and state.FieldName == "A")
state.Root.Position = thorn.Position
assert(run({}) == false and moved == thorn.Position)
now += 31
assert(run({}) == true)
items.Vicious = { Instance = node("Vicious Bee"), Root = node("root", 10), Lvl = 8, Gifted = false }
assert(run({}) == "farm")
config.vicious_min = 9
assert(run({}) == true)
config.vicious_min, config.vicious_gifted = 8, true
assert(run({}) == true)
items.Vicious.Gifted = true
assert(run({}) == "farm")
config.vicious_daily = true
event({ Action = "Kill", MonsterType = "Gifted Vicious Bee" })
local loot = {}
assert(run(loot) == "farm" and loot.Loot)
now += 7
assert(run({}) == true)
config.vicious_ignore = true
assert(run({}) == "farm")
assert(loadModule(dailyPath).Claimed())
now += 86400
assert(not loadModule(dailyPath).Claimed())
config.vicious_ignore = false
assert(run({}) == "farm")
config.vicious = false
refresh()
assert(not enabled)
local dodge
function state.Humanoid:Move(direction) dodge = direction end
local plane = node("Other obstacle", 22)
modules["@s/core/manager"].EnabledTasks = { avoidvicious = true }
local step, added, removed
modules["@s/services"].RunService = { PreSimulation = { Connect = function(_, fn) step = fn end } }
state.Active, config.autofarm, state.Context = true, true, {}
loadModule("src/tasks/farm/avoid/6.vicious.luau")
state.FieldName = "A"
state.Root.Position = vec.new(25,0,0)
local vicious = items.Vicious.Root
vicious.Position = vec.new(20,0,0)
dodge = nil
assert(not config.vicious and run({}) == false and dodge.X > 0)
vicious.Position = vec.new(45,0,0)
local warning = vec.new(28,0,0)
items.Avoid[warning] = 8
dodge = nil
assert(run({}) == false and dodge.X < 0)
items.Avoid[warning] = nil
local safe = { Avoid = { [plane] = 1 } }
assert(run(safe) == true and safe.Avoid[plane] and safe.Avoid[vicious] and not safe.Origin)
local disk = node("WarningDisk", 36)
disk.Size = vec.new(20, 0.4, 20)
world.Particles.GetChildren = function() return { disk } end
world.Particles.ChildAdded = { Connect = function(_, fn) added = fn end }
world.Particles.ChildRemoved = { Connect = function(_, fn) removed = fn end }
loadModule("src/listeners/events/particles.luau")
assert(items.Avoid[disk.Position] == 14)
state.Task2 = { Name = "token" }
dodge = nil
step()
assert(state.Context.Cancelled2 and dodge and dodge.X < 0)
state.Root.Position = vec.new(20, 0, 0)
dodge = nil
step()
assert(not dodge)
state.Root.Position = vec.new(25,0,0)
removed(disk)
added(disk)
delayed[1]()
assert(items.Avoid[disk.Position] == 14)
config.autofarm = false
step()
assert(not dodge)
config.autofarm = true
removed(disk)
delayed[2]()
assert(not items.Avoid[disk.Position])
vicious.Position = vec.new(90,0,0)
local other = {}
assert(run(other) == true and not other.Avoid)
items.Vicious = nil
assert(run({}) == true and not modules["@s/core/manager"].EnabledTasks.avoidvicious)
print("Vicious Bee task, avoidance and daily counter tests passed")
