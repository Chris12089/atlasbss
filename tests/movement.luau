-- Simulate frame updates, flight visibility and raycasts outside Roblox.
local luau = require("@lune/luau")
local fs = require("@lune/fs")
local V = require("@lune/roblox").Vector3
local function read(n)
	return (fs.readFile("src/movement/" .. n .. ".luau"):gsub("\r", ""))
end
local root = { Position = V.zero }
local frames = 0
local moving = false
local signal = {
	Wait = function()
		frames += 1
		assert(frames < 400)
		root.Position = if moving then V.new(frames * 0.2, 0, 0) else V.new(0, 0, frames % 2)
		return 1 / 30
	end,
}
local walk = luau.load(read("walk"), {
	environment = {
		Vector3 = V,
		require = function()
			return { Context = {}, RunService = { PreRender = signal } }
		end,
	},
})()
local function run()
	frames = 0
	root.Position = V.zero
	return walk.WalkRoute({ Health = 100, Move = function() end }, root, V.new(40, 0, 0), nil, 0)
end
assert(not run() and frames < 65)
moving = true
assert(run() and frames > 150)
print("Oscillation and continuous progress OK")
local code = read("pathfinding/glide"):match("const MAX_CANDIDATES.-return flights\nend")
local seen = {}
local f = luau.load(code .. "\nreturn find_fastest_flights", {
	environment = {
		GLIDE_SPEED = 1000,
		MIN_OPEN_TIME = 0,
		HOVER_TIME = 0,
		horizontal_distance = function(a, b)
			return b.X - a.X
		end,
		calculate_flight = function(_, d)
			return { Time = d / 100 }
		end,
		is_flight_clear = function(a, b)
			if a.X == 1 then
				table.insert(seen, b.X)
			end
			return false
		end,
	},
})()
local p = {}
for i = 1, 35 do
	p[i] = { Position = V.new(i, 0, 0), WalkTime = 1, Usable = true }
end
f(p, { WalkSpeed = 1 })
assert(#seen == 12)
for i, x in seen do
	assert(x == 36 - i)
end
print("Best 12 flights in order OK")
local points = { V.new(1, 0, 0), V.new(-2, 0, 0), V.new(-3, 0, 0) }
local env = {
	workspace = {
		FindFirstChild = function() end,
		Decorations = {
			QueryDescendants = function()
				return {}
			end,
		},
		Raycast = function(_, p, d)
			return if d.X > 0 then {} else nil
		end,
	},
	Vector3 = V,
	RaycastParams = {
		new = function()
			return {}
		end,
	},
}
env.require = function(n)
	if n:find("nearest") then
		return luau.load(read("pathfinding/nearest"), { environment = env })()
	end
	return points
end
local find = luau.load(read("pathfinding/find_nodes"), { environment = env })()
assert(find.FindGoal(V.zero) == 2)
assert(find.FindGoal(V.zero, { [2] = true }) == 3)
assert(find.FindGoal(V.zero, { [2] = true, [3] = true }) == nil)
print("Blocked final segment OK")
