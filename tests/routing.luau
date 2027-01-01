-- Run from the repository root with lune run tests/routing.luau.
local fs = require("@lune/fs")
local luau = require("@lune/luau")
local Vector3 = require("@lune/roblox").Vector3

local function read(name)
	return fs.readFile("src/movement/pathfinding/" .. name .. ".luau"):gsub("\r", "")
end
local function mesh(name)
	return luau.load(read("mesh_data/" .. name), { environment = { Vector3 = Vector3 } })()
end

local points, edges = mesh("waypoints"), mesh("connections")
local cannons = mesh("cannonlinks")
local state = { Humanoid = { WalkSpeed = 40 } }
local function loadSearch(reference)
	local stats = { count = 0 }
	local source = read("search"):gsub("^.-type SearchNode =", "type SearchNode =")
	source = source:gsub("const current = take_next", "stats.count += 1; const current = take_next")
	if reference then
		local changed
		source, changed = source:gsub("const heuristic =%s*if goal then.-else 0", "const heuristic = 0")
		assert(changed == 1)
	end
	local cost = read("shortcut_cost")
	return luau.load(source, { environment = { stats = stats, State = state, ShortcutCost = luau.load(cost)() } })(),
		stats
end
local search, actual = loadSearch(false)
local reference, baseline = loadSearch(true)
local function add(links)
	for i, row in links do
		for j, label in row do
			edges[i][j] = label
		end
	end
end
local function check(a, b)
	assert(a == b or math.abs(a - b) < 0.001, `cost mismatch {a} versus {b}`)
end
local function compare(speed, shortcuts, blocked)
	state.Humanoid.WalkSpeed = speed
	actual.count, baseline.count = 0, 0
	local tested = 0
	for k = 1, 100 do
		local i, j = 1 + k * 23, 1 + (k * 137) % 2600
		if not points[i] or not points[j] then
			continue
		end
		local goals = { [j] = points[j] }
		local path, cost = search(points, edges, i, goals, points[i], shortcuts, blocked)
		local expected, optimal = reference(points, edges, i, goals, points[i], shortcuts, blocked)
		assert((path == nil) == (expected == nil))
		check(cost, optimal)
		tested += 1
	end
	assert(tested == 81 and actual.count <= baseline.count)
	print(speed, tested, actual.count, baseline.count)
end
compare(40, nil)
add(cannons)
compare(40, cannons)
add(mesh("jumplinks"))
compare(16, cannons, { Nodes = { [3263] = true }, Edges = { [382] = { [2725] = true } } })
compare(70, cannons)
for i = 1, 10 do
	local goals = {}
	local best = math.huge
	for j = 1, 10 do
		local id = j * 219
		if not points[id] then
			continue
		end
		local target = points[id] + Vector3.new(j, 0, 1)
		goals[id] = target
		local _, cost = reference(points, edges, i, { [id] = target }, points[i], cannons)
		best = math.min(cost, best)
	end
	local path, cost, id = search(points, edges, i, goals, points[i], cannons)
	assert(path and path[#path].Position == goals[id])
	check(cost, best)
end
print("Batch routing OK")
