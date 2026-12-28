local fs = require("@lune/fs")
local luau = require("@lune/luau")
local function node()
	return { FindFirstChild = function(self, name) return self[name] end }
end
local world, spawners = node(), node()
world.MonsterSpawners = spawners
local labels, output = {}, {}
for _, name in { "Commando Chick", "CoconutCrab", "TunnelBear", "King Beetle Cave", "StumpSnail" } do
	local spawner, attachment, gui = node(), node(), node()
	spawners[name] = spawner
	spawner[if name == "King Beetle Cave" then "Attachment" else "TimerAttachment"] = attachment
	attachment.TimerGui = gui
	labels[name] = { IsA = function(_, class) return class == "TextLabel" end, Visible = true, Text = "01:23:45" }
	gui.TimerLabel = labels[name]
end
labels.CoconutCrab.Text = "Coconut Crab: 03:45"
labels.TunnelBear.Visible = false
local loop
local modules = {
	["@s/core/tasks"] = { Add = function(_, callback) loop = coroutine.create(callback) end },
	["@s/core/config"] = { GetUpdateEvent = function(id) return function(text) output[id] = text end end },
}
luau.load(fs.readFile("src/tasks/tabs/3.combat.luau"), { environment = {
	workspace = world, require = function(key) return modules[key] end, task = { wait = coroutine.yield },
} })()
assert(coroutine.resume(loop))
assert(output.timer_tunnel == "Tunnel Bear: Ready")
assert(output.timer_crab == "Coconut Crab: 03:45")
assert(output.timer_beetle == "King Beetle: 01:23:45")
assert(output.timer_commando == "Commando Chick: 01:23:45")
assert(output.timer_snail == "Stump Snail: 01:23:45")
labels.CoconutCrab.Visible = false
labels.TunnelBear.Visible = true
spawners.StumpSnail = nil
assert(coroutine.resume(loop))
assert(output.timer_crab == "Coconut Crab: Ready")
assert(output.timer_tunnel == "Tunnel Bear: 01:23:45")
assert(output.timer_snail == "Stump Snail: Unavailable")
print("Boss timer tests passed")
