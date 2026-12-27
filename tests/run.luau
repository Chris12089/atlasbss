--!nocheck
local fs = require("@lune/fs")
local luau = require("@lune/luau")
local roblox = require("@lune/roblox")
local serde = require("@lune/serde")
local process = require("@lune/process")

local Vector3 = roblox.Vector3
local failures = 0
local passed = 0

local function test(name, fn)
	local ok, err = xpcall(fn, debug.traceback)
	if ok then
		passed += 1
		print("PASS", name)
	else
		failures += 1
		warn(`FAIL {name}: {err}`)
	end
end

local function equal(actual, expected)
	if actual ~= expected then
		error(`expected {tostring(expected)}, got {tostring(actual)}`, 2)
	end
end

local function truthy(value)
	if not value then
		error(`expected truthy value, got {tostring(value)}`, 2)
	end
end

local function load(path, mocks, overrides)
	local env = {
		_G = { dev = false },
		Vector3 = Vector3,
		warn = function(...)
			warn(...)
		end,
		require = function(name)
			if name == "@s/types" then
				return {}
			end
			if mocks and mocks[name] ~= nil then
				return mocks[name]
			end
			error(`unmocked require: {name}`)
		end,
	}
	for key, value in overrides or {} do
		env[key] = value
	end
	return luau.load(luau.compile(fs.readFile(path)), {
		debugName = path,
		environment = env,
		injectGlobals = true,
	})()
end

local function manager()
	local state = { Context = {}, Task1 = nil, Task2 = nil }
	return load("src/core/manager.luau", { ["@s/state"] = state }), state
end

local function task_mock()
	local timers = {}
	return {
		spawn = function(t, ...)
			if type(t) == "thread" then
				local ok, err = coroutine.resume(t)
				if not ok then
					error(err)
				end
			else
				local fn = t
				local ok, err = coroutine.resume(coroutine.create(fn), ...)
				if not ok then
					error(err)
				end
			end
		end,
		cancel = function(t)
			timers[t] = nil
			if coroutine.status(t) ~= "dead" then
				coroutine.close(t)
			end
		end,
		delay = function(seconds, fn)
			local t = coroutine.create(fn)
			timers[t] = seconds
			return t
		end,
		wait = function() end,
	},
		timers
end

local function signal()
	local callbacks = {}
	return {
		Once = function(_, fn)
			table.insert(callbacks, fn)
		end,
		Fire = function()
			for _, fn in callbacks do
				fn()
			end
			table.clear(callbacks)
		end,
	}
end

local function config()
	local state = { ActiveConfig = "default", Notify = nil }
	local task, timers = task_mock()
	local http = {
		JSONEncode = function(_, value)
			return serde.encode("json", value)
		end,
		JSONDecode = function(_, value)
			return serde.decode("json", value)
		end,
	}
	local files = {}
	local overrides = {
		task = task,
		isfolder = function(path)
			return path == "atlas"
		end,
		makefolder = function() end,
		writefile = function(path, value)
			files[path] = value
		end,
	}
	return load("src/core/config.luau", {
		["@s/state"] = state,
		["@s/services"] = { HttpService = http },
	}, overrides),
		state,
		files,
		timers
end

test("manager: stable priority and replacement", function()
	local m = manager()
	local function fn()
		return true
	end
	m.Add("a", fn, false, nil, 8)
	m.Add("b", fn, false, nil, 2)
	m.Add("c", fn, false, nil, 8)
	m.Add("d", fn, false, nil, 4)
	m.Add("e", fn)
	equal(m.Queue[1].Name, "b")
	equal(m.Queue[2].Name, "d")
	equal(m.Queue[3].Name, "a")
	equal(m.Queue[4].Name, "c")
	equal(m.Queue[5].Priority, 10)
	local replacement = m.Add("a", fn, true, nil, 3)
	equal(#m.Queue, 4)
	equal(#m.Fallback, 1)
	equal(m.Fallback[1], replacement)
	equal(m.Priorities.a, 3)
	equal(m.Get("a"), replacement)
	equal(m.Remove("a", false), true)
	equal(m.Remove("a", false), false)
	equal(m.Get("a"), nil)
end)

test("manager: cancellation only targets registered priorities", function()
	local m, state = manager()
	local function fn()
		return true
	end
	local low = m.Add("low", fn, false, nil, 2)
	local high = m.Add("high", fn, false, nil, 8)
	state.Task1 = high
	m.CancelTask1("low")
	equal(state.Context.Cancelled, true)
	state.Context.Cancelled = nil
	state.Task1 = low
	m.CancelTask1("high")
	equal(state.Context.Cancelled, nil)
	state.Task2 = high
	state.Context.Avoid = true
	m.CancelTask2("low")
	equal(state.Context.Cancelled2, nil)
	state.Context.Avoid = nil
	m.CancelTask2("low")
	equal(state.Context.Cancelled2, true)
	state.Context.Cancelled2 = nil
	m.Cancel("missing", true, state.Task2, "Cancelled2", true)
	equal(state.Context.Cancelled2, nil)
	equal(m.EnabledTasks.missing, true)
end)

test("manager: rejects invalid registration and handles negative priorities", function()
	local m = manager()
	local fn = function()
		return true
	end
	local ok = pcall(m.Add, "", fn)
	equal(ok, false)
	ok = pcall(m.Add, "bad", nil)
	equal(ok, false)
	ok = pcall(m.Add, "bad", fn, false, nil, 0 / 0)
	equal(ok, false)
	ok = pcall(m.Add, "bad", fn, false, nil, math.huge)
	equal(ok, false)
	m.Add("negative", fn, false, nil, -2)
	m.Add("zero", fn, false, nil, 0)
	m.Add("auto", fn)
	equal(m.Queue[1].Name, "negative")
	equal(m.Queue[2].Name, "zero")
	equal(m.Queue[3].Priority, 2)
end)

test("listeners: replacement, idempotence and cleanup", function()
	local l = load("src/core/listeners.luau")
	local a = { calls = 0 }
	function a:Disconnect()
		self.calls += 1
	end
	local b = { calls = 0 }
	function b:Disconnect()
		self.calls += 1
	end
	l.Add("same", a)
	l.Add("same", a)
	equal(a.calls, 0)
	l.Add("same", b)
	equal(a.calls, 1)
	equal(l.Get("same"), b)
	equal(l.Disconnect("same"), true)
	equal(b.calls, 1)
	equal(l.Disconnect("same"), false)
	l.Add("a", a)
	l.Add("b", b)
	l.DisconnectAll()
	equal(a.calls, 2)
	equal(b.calls, 2)
end)

test("tasks: replacement, failure notification and cleanup", function()
	local state = { Notify = nil }
	local task = task_mock()
	local t = load("src/core/tasks.luau", { ["@s/state"] = state }, { task = task })
	local ran = 0
	local old = t.Add("same", function()
		ran += 1
		coroutine.yield()
	end)
	equal(ran, 1)
	equal(t.Get("same"), old)
	local replacement = t.Add("same", function()
		ran += 10
		coroutine.yield()
	end)
	equal(ran, 11)
	equal(t.Get("same"), replacement)
	equal(coroutine.status(old), "dead")
	equal(t.Cancel("same"), true)
	equal(t.Get("same"), nil)
	local received
	state.Notify = function(title, message)
		received = { title, message }
	end
	t.Add("failure", function()
		error("test failure")
	end)
	equal(received[1], "Task Failed")
	truthy(string.find(received[2], "test failure", 1, true))
	equal(t.Get("failure"), nil)
	t.Add("left", function()
		coroutine.yield()
	end)
	t.CancelAll()
	equal(t.Get("left"), nil)
end)

test("config: slider normalization and independent defaults", function()
	local c = config()
	equal(c.GetSliderValue(1.7, 0, 10), 1)
	equal(c.GetSliderValue(1.7, 0, 10, 0), 1)
	equal(c.GetSliderValue(1.7, 0, 10, -1), 1)
	equal(c.GetSliderValue(1.7, 0, 10, 0.5), 1.5)
	equal(c.GetSliderValue(99, 0, 10, 0.5), 10)
	local default = { Alpha = true }
	c.GenerateDefaults({
		{
			Kind = "tab",
			Children = {
				{
					Kind = "folder",
					Children = {
						{ Kind = "dropdown", ID = "choices", Default = default },
						{ Kind = "switch", ID = "flag", Default = false },
					},
				},
			},
		},
	})
	default.Alpha = nil
	equal(c.Defaults.choices.Alpha, true)
	equal(c.Values.choices.Alpha, true)
	local input = { Beta = true }
	equal(c.Set("choices", input, true), true)
	input.Beta = nil
	equal(c.Values.choices.Beta, true)
	equal(c.Defaults.choices.Alpha, true)
	equal(c.Set("choices", { Beta = true }, true), false)
end)

test("config: listeners can unsubscribe while dispatching", function()
	local c = config()
	local order = {}
	local unsubscribe
	unsubscribe = c.Subscribe("flag", function()
		table.insert(order, "a")
		unsubscribe()
	end)
	c.Subscribe("flag", function()
		table.insert(order, "b")
	end)
	c.Set("flag", true, true)
	equal(table.concat(order, ","), "a,b")
	c.Set("flag", false, true)
	equal(table.concat(order, ","), "a,b,b")
end)

test("config: destroyed old binding cannot clear replacement", function()
	local c = config()
	local old = { Destroying = signal() }
	local new = { Destroying = signal() }
	local first = function() end
	local second = function() end
	c.BindUpdate(old, "flag", first)
	c.BindUpdate(new, "flag", second)
	old.Destroying:Fire()
	equal(c.GetUpdateEvent("flag"), second)
	new.Destroying:Fire()
	equal(c.GetUpdateEvent("flag"), nil)
end)

test("config: save debounce and forced export", function()
	local c, state, files, timers = config()
	c.GenerateDefaults({
		{
			Kind = "tab",
			Children = { { Kind = "folder", Children = {
				{ Kind = "switch", ID = "flag", Default = false },
			} } },
		},
	})
	equal(c.SaveConfig(true), true)
	equal(files["atlas/default.json"], nil)
	c.Set("flag", true)
	truthy(next(timers))
	local ok, err = c.SaveConfig(true, true)
	equal(ok, true)
	equal(err, nil)
	equal(serde.decode("json", files["atlas/default.json"]).flag, true)
	equal(next(timers), nil)
end)

test("config files: invalid names never reach filesystem", function()
	local checked = 0
	local state = { ActiveConfig = "default", SelectedConfig = "default" }
	local c = {
		Values = {},
		Defaults = {},
		Sliders = {},
		WriteConfig = function()
			return true
		end,
		SaveConfig = function()
			return true
		end,
	}
	local utils = load("src/utils/config.luau", {
		["@s/state"] = state,
		["@s/core/config"] = c,
		["@s/utils/autoload"] = {},
		["@s/movement/field"] = { FieldNames = {} },
		["@s/services"] = { HttpService = {} },
	}, {
		isfile = function()
			checked += 1
			return false
		end,
	})
	local ok, err = utils.CreateConfig("../outside")
	equal(ok, false)
	truthy(err)
	equal(checked, 0)
	ok, err = utils.DeleteConfig("_private")
	equal(ok, false)
	truthy(err)
	ok, err = utils.LoadConfig("bad.json")
	equal(ok, false)
	truthy(err)
	ok, err = utils.SaveToConfig("bad\nname")
	equal(ok, false)
	truthy(err)
	equal(checked, 0)
end)

test("scheduler: nested fallback cannot clear main cancellation", function()
	local state = { Active = true, Humanoid = { Health = 100 }, Context = {}, Notify = nil }
	local manager_state = { Context = state.Context }
	local m = load("src/core/manager.luau", { ["@s/state"] = manager_state })
	local scheduler = load("src/tasks/init.luau", {
		["@s/core/config"] = { State = { autofarm = true } },
		["@s/state"] = state,
		["@s/core/manager"] = m,
		["@s/remotes"] = {
			IsPlayerFrozen = function()
				return false
			end,
		},
		["@s/core/tasks"] = {},
		["@s/features/rbc"] = { State = {} },
		["@s/services"] = { LocalPlayer = {}, RunService = {} },
	})
	local ran = 0
	m.Add("first", function(context)
		ran += 1
		context.Cancelled = true
		return true
	end, true, nil, 1)
	m.Add("second", function()
		ran += 10
		return true
	end, true, nil, 2)
	m.EnabledTasks.first = true
	m.EnabledTasks.second = true
	equal(scheduler.Farm(), false)
	equal(ran, 1)
	equal(state.Context.Cancelled, true)
	equal(scheduler.Farm(), false)
	equal(ran, 1)
end)

test("websocket: retries and stale close callbacks are isolated", function()
	local attempts = 0
	local connections = {}
	local state = {
		Active = true,
		Context = {},
		Console = { Log = function() end, Warn = function() end, Error = function() end },
	}
	local config = { enable_websocket = true, follow = "None", follow_fields_bl = {}, webhook_graph_url = "" }
	local follow = {}
	local running
	local tasks = {
		Cancel = function()
			if running and coroutine.status(running) ~= "dead" then
				coroutine.close(running)
			end
			running = nil
		end,
		Add = function(_, fn)
			running = coroutine.create(fn)
			local ok, err = coroutine.resume(running)
			if not ok then
				error(err)
			end
		end,
	}
	local function event()
		local callbacks = {}
		return {
			Connect = function(_, fn)
				table.insert(callbacks, fn)
			end,
			Fire = function(_, value)
				for _, fn in callbacks do
					fn(value)
				end
			end,
		}
	end
	local websocket = {
		connect = function()
			attempts += 1
			if attempts == 1 then
				error("offline")
			end
			local connection = { OnMessage = event(), OnClose = event(), sent = {} }
			function connection:Send(message)
				table.insert(self.sent, message)
			end
			function connection:Close()
				self.OnClose:Fire()
			end
			table.insert(connections, connection)
			return connection
		end,
	}
	local websocket_module = load("src/integrations/websocket.luau", {
		["@s/core/config"] = { State = config },
		["@s/features/follow"] = follow,
		["@s/integrations/webhook"] = { Disconnect = function() end },
		["@s/core/tasks"] = tasks,
		["@s/movement/field"] = { FieldNames = { Field = true } },
		["@s/integrations"] = {
			GetUrl = function()
				return "ws://mock"
			end,
			Req = function() end,
		},
		["@s/state"] = state,
		["@s/services"] = {
			Players = {
				FindFirstChild = function()
					return nil
				end,
			},
			LocalPlayer = { UserId = 1 },
			HttpService = {
				JSONEncode = function(_, value)
					return serde.encode("json", value)
				end,
				JSONDecode = function(_, value)
					return serde.decode("json", value)
				end,
			},
		},
	}, { WebSocket = websocket, task = {
		wait = function()
			coroutine.yield()
		end,
	} })
	local toggle = websocket_module.Connect
	toggle()
	equal(attempts, 1)
	local resumed, err = coroutine.resume(running)
	equal(resumed, true)
	if not resumed then
		error(err)
	end
	equal(attempts, 2)
	equal(#connections[1].sent, 1)
	connections[1].OnClose:Fire()
	toggle()
	equal(attempts, 3)
	connections[1].OnClose:Fire()
	connections[2].OnMessage:Fire('{"type":"farm_field","field":"Field","_id":"1"}')
	equal(follow.Field, "Field")
	equal(#connections[2].sent, 2)
	config.enable_websocket = false
	toggle()
	equal(follow.Field, nil)
end)

test("memory match: timeout and missing button connections fail cleanly", function()
	local errors = {}
	local state = {
		Context = {},
		Console = {
			Status = function() end,
			Error = function(message)
				table.insert(errors, message)
			end,
		},
	}
	local active
	local wait_ok = false
	local feature = load("src/features/memory_match.luau", {
		["@s/core/config"] = { Values = {} },
		["@s/state"] = state,
		["@s/services"] = {
			WaitWhile = function()
				return wait_ok
			end,
			ReplicatedStorage = { Gui = { MemoryMatchGui = { MemoryMatchGuiTile = {} } } },
		},
		["@s/remotes"] = { MemoryMatchManager = {} },
		["@s/remotes/secure_call"] = function() end,
	}, {
		debug = {
			getupvalue = function()
				return active
			end,
		},
		getconnections = function()
			return {}
		end,
		task = { wait = function() end },
	})
	equal(feature(), false)
	equal(errors[1], "No active memory match game found")
	local button = {
		IsA = function()
			return true
		end,
		Activated = {},
	}
	local slot = { Tile = { Button = button, Flipped = true } }
	active = {
		GameType = { Name = "Basic" },
		Chances = 1,
		NumTiles = 2,
		Grid = { InputActive = false, Alive = true, SlotArray = { slot, slot } },
		MatchedTiles = {},
		RevealedTiles = { [1] = "A", [2] = "A" },
	}
	equal(feature(), false)
	equal(errors[2], "Memory match input timed out")
	wait_ok = true
	active.Grid.InputActive = true
	equal(feature(), false)
	equal(errors[3], "No slot button connection found")
end)

test("time: seconds, minutes, hours and day strings", function()
	local t = load("src/utils/time.luau")
	equal(t.ParseTimeLeft("2:05"), 125)
	equal(t.ParseTimeLeft("1:02:03"), 3723)
	equal(t.ParseTimeLeft("45s"), 45)
	equal(t.ParseTimeLeft("8 seconds"), 8)
	equal(t.ParseTimeLeft("1h 2m 3s"), 3723)
	equal(t.ParseTimeLeft("2 days 4 hours"), 187200)
	equal(t.ParseTimeLeft("status 5"), 0)
	equal(t.ParseTimeLeft("ready"), 0)
end)

test("format: finite numbers and clamped durations", function()
	local f = load("src/utils/format.luau")
	equal(f.FormatNum(0), "0")
	equal(f.FormatNum(1234), "1.23k")
	equal(f.FormatNum(-1234), "-1.23k")
	equal(f.FormatNum(math.huge), "∞")
	equal(f.FormatNum(0 / 0), "NaN")
	equal(f.FormatTime(3723), "01:02:03")
	equal(f.FormatTime(-1), "00:00:00")
end)

test("pathfinding: shortest path, labels and blocked edges", function()
	local search = load("src/movement/pathfinding/search.luau", {
		["@s/state"] = {},
		["@s/movement/pathfinding/shortcut_cost"] = load("src/movement/pathfinding/shortcut_cost.luau"),
	})
	local points = {
		[1] = Vector3.new(0, 0, 0),
		[2] = Vector3.new(1, 0, 0),
		[3] = Vector3.new(2, 0, 0),
		[4] = Vector3.new(1, 1, 0),
	}
	local edges = {
		[1] = { [2] = "", [4] = "" },
		[2] = { [1] = "", [3] = "Jump" },
		[3] = { [2] = "" },
		[4] = { [1] = "", [3] = "" },
	}
	local route = search(points, edges, 1, 3, points[1], points[3])
	truthy(route)
	equal(#route, 3)
	equal(route[1].Position, points[2])
	equal(route[2].Label, "Jump")
	equal(route[3].Position, points[3])
	local blocked = search(points, edges, 1, 3, points[1], points[3], nil, { Edges = { [2] = { [3] = true } } })
	truthy(blocked)
	equal(blocked[1].Position, points[4])
	equal(search(points, edges, 1, 3, points[1], points[3], nil, { Nodes = { [2] = true, [4] = true } }), nil)
	equal(search(points, edges, 1, 99, points[1], points[3]), nil)
end)

test("pathfinding: nearest-node ties are deterministic and blocked nodes are skipped", function()
	local build = load("src/movement/pathfinding/nearest.luau")
	local origin = Vector3.new(0, 0, 0)
	local points = { [9] = Vector3.new(1, 0, 0), [2] = Vector3.new(-1, 0, 0), [5] = Vector3.new(0, 1, 0) }
	local nearest = build(points)
	equal(nearest(origin), 2)
	equal(nearest(origin, 1), nil)
	equal(nearest(origin, 1.1, nil, { [2] = true }), 5)
	local find = load("src/movement/pathfinding/find_nodes.luau", {
		["@s/movement/pathfinding/nearest"] = build,
		["@s/movement/pathfinding/mesh_data/waypoints"] = {},
	}, {
		workspace = {
			Map = {},
			Gates = {},
			Decorations = {
				GetDescendants = function()
					return {}
				end,
			},
			FindFirstChild = function() end,
			Raycast = function() end,
		},
		RaycastParams = {
			new = function()
				return {}
			end,
		},
		Enum = { RaycastFilterType = { Include = "Include" } },
	})
	local from, to = find.Find(origin, origin, points)
	equal(from, 2)
	equal(to, 2)
	from, to = find.Find(origin, origin, points, { [2] = true })
	equal(from, 5)
	equal(to, 5)
end)

test("pathfinding: optional links preserve base edges and cached combinations", function()
	local points = { [1] = Vector3.new(0, 0, 0), [2] = Vector3.new(1, 0, 0), [3] = Vector3.new(2, 0, 0) }
	local base = { [1] = { [2] = "Base" }, [2] = { [1] = "Base" }, [3] = {} }
	local captured
	local sentinel = {}
	local pathfinding = load("src/movement/pathfinding/init.luau", {
		["@s/state"] = {},
		["@s/core/config"] = { State = {} },
		["@s/movement/pathfinding/search"] = function(_, connections)
			captured = connections
			return sentinel
		end,
		["@s/movement/pathfinding/route_rules"] = function() end,
		["@s/movement/pathfinding/paths"] = function() end,
		["@s/movement/pathfinding/glider"] = load("src/movement/pathfinding/glider.luau"),
		["@s/movement/pathfinding/find_nodes"] = {
			Find = function()
				return 1, 3
			end,
			HasObstacle = function()
				return false
			end,
		},
		["@s/movement/walk"] = {},
		["@s/services"] = { LocalPlayer = {} },
		["@s/movement/pathfinding/mesh_data/waypoints"] = points,
		["@s/movement/pathfinding/mesh_data/connections"] = base,
		["@s/movement/pathfinding/mesh_data/edge_rules"] = {},
		["@s/movement/pathfinding/mesh_data/node_rules"] = {},
		["@s/movement/pathfinding/mesh_data/cannonlinks"] = { [1] = { [2] = "Cannon", [3] = "Cannon" } },
		["@s/movement/pathfinding/mesh_data/jumplinks"] = { [1] = { [2] = "Jump" }, [4] = { [3] = "Jump" } },
	})
	local function route(cannon, jump)
		equal(pathfinding.GetPath(points[1], points[3], cannon, jump), sentinel)
		return captured
	end
	local normal = route(false, false)
	equal(normal, base)
	local jump = route(false, true)
	truthy(jump ~= base)
	equal(jump[1][2], "Jump")
	equal(jump[4][3], "Jump")
	local cannon = route(true, false)
	equal(cannon[1][2], "Cannon")
	equal(cannon[1][3], "Cannon")
	equal(cannon[4], nil)
	local both = route(true, true)
	equal(both[1][2], "Cannon")
	equal(both[4][3], "Jump")
	equal(route(true, true), both)
	equal(route(false, true), jump)
	equal(route(false, false), base)
	equal(base[1][2], "Base")
	equal(base[1][3], nil)
	equal(base[4], nil)
	local custom = { [1] = { [3] = "Custom" } }
	equal(pathfinding.GetPath(points[1], points[3], true, true, points, custom), sentinel)
	equal(captured, custom)
end)

test("pathfinding: glider checks equipment, downhill range and clear airspace", function()
	local glider = load("src/movement/pathfinding/glider.luau")
	local high = Vector3.new(0, 150, 0)
	local low = Vector3.new(200, 20, 0)
	equal(glider.CanGlide(high, low), true)
	equal(glider.CanGlide(low, high), false)
	equal(glider.CanGlide(high, Vector3.new(20, 20, 0)), false)
	equal(glider.CanGlide(high, Vector3.new(600, 20, 0)), false)
	equal(glider.CanGlide(high, Vector3.new(200, 140, 0)), false)
	equal(glider.CanGlide(high, Vector3.new(200, -300, 0)), false)
	equal(glider.Available({}, { EquippedParachute = "Glider" }), true)
	equal(glider.Available({}, { EquippedParachute = "Parachute" }), false)
	equal(glider.Available({}, {}), false)
	equal(
		glider.Available({
			FindFirstChild = function()
				return {}
			end,
		}, {}),
		true
	)
	local offsets = {}
	equal(
		glider.Clear(high, low, function(a, b)
			table.insert(offsets, a.Y)
			table.insert(offsets, b.Y)
			return false
		end),
		true
	)
	equal(offsets[1], 155)
	equal(offsets[2], 25)
	equal(
		glider.Clear(high, low, function()
			return true
		end),
		false
	)
	truthy(glider.FlightTime(high, low) > 6)
end)

test("pathfinding: glider links are opt-in, avoid obstacles and never mutate base edges", function()
	local glider = load("src/movement/pathfinding/glider.luau")
	local search = load("src/movement/pathfinding/search.luau", {
		["@s/state"] = {},
		["@s/movement/pathfinding/shortcut_cost"] = load("src/movement/pathfinding/shortcut_cost.luau"),
	})
	local points = { [1] = Vector3.new(0, 150, 0), [2] = Vector3.new(100, 150, 0), [3] = Vector3.new(200, 20, 0) }
	local base = { [1] = { [2] = "" }, [2] = { [1] = "", [3] = "" }, [3] = { [2] = "" } }
	local equipped, obstacle = "Glider", false
	local pathfinding = load("src/movement/pathfinding/init.luau", {
		["@s/state"] = { Character = {} },
		["@s/core/config"] = { State = {} },
		["@s/remotes"] = {
			Cache = function()
				return { EquippedParachute = equipped }
			end,
		},
		["@s/movement/pathfinding/search"] = search,
		["@s/movement/pathfinding/glider"] = glider,
		["@s/movement/pathfinding/route_rules"] = function() end,
		["@s/movement/pathfinding/paths"] = function() end,
		["@s/movement/pathfinding/find_nodes"] = {
			Find = function()
				return 1, 3
			end,
			HasObstacle = function(a, b)
				return obstacle and a.Y > b.Y
			end,
		},
		["@s/movement/walk"] = {},
		["@s/services"] = { LocalPlayer = {} },
		["@s/movement/pathfinding/mesh_data/waypoints"] = points,
		["@s/movement/pathfinding/mesh_data/connections"] = base,
		["@s/movement/pathfinding/mesh_data/edge_rules"] = {},
		["@s/movement/pathfinding/mesh_data/node_rules"] = {},
		["@s/movement/pathfinding/mesh_data/cannonlinks"] = {},
		["@s/movement/pathfinding/mesh_data/jumplinks"] = {},
	})
	local function route(enabled)
		return pathfinding.GetPath(points[1], points[3], false, false, nil, nil, enabled)
	end
	local ground = route(false)
	equal(ground[1].Position, points[2])
	local flight = route(true)
	equal(flight[1].Position, points[1])
	equal(flight[2].Label, "Glider")
	equal(base[1][3], nil)
	obstacle = true
	equal(route(true)[1].Position, points[2])
	obstacle = false
	equipped = "Parachute"
	equal(route(true)[1].Position, points[2])
	equipped = "Glider"
	equal(route(true)[2].Label, "Glider")
	local custom = { [1] = { [2] = "" }, [2] = { [3] = "" } }
	equal(pathfinding.GetPath(points[1], points[3], false, false, points, custom, true)[1].Position, points[2])
	equal(custom[1][3], nil)
end)

test("pathfinding: failed glider execution retries the ground route once", function()
	local glider = load("src/movement/pathfinding/glider.luau")
	local origin = Vector3.new(0, 0, 0)
	local target = Vector3.new(100, 0, 0)
	local calls, walks = {}, 0
	local state = { Character = {}, Humanoid = { Health = 100, Move = function() end }, Root = { Position = origin } }
	local pathfinding = load("src/movement/pathfinding/init.luau", {
		["@s/state"] = state,
		["@s/core/config"] = { State = { glider = true } },
		["@s/movement/pathfinding/search"] = function()
			return { { Position = target, Label = "" } }
		end,
		["@s/movement/pathfinding/glider"] = glider,
		["@s/movement/pathfinding/route_rules"] = function() end,
		["@s/movement/pathfinding/paths"] = function(label)
			table.insert(calls, label)
			return false
		end,
		["@s/movement/pathfinding/find_nodes"] = {
			Find = function()
				return 1, 2
			end,
			HasObstacle = function()
				return false
			end,
		},
		["@s/movement/walk"] = {
			WaitUntilLanded = function()
				return true
			end,
			Stopped = function()
				return state.Humanoid.Health <= 0
			end,
			WalkRoute = function()
				walks += 1
				return true
			end,
		},
		["@s/services"] = { LocalPlayer = {} },
		["@s/movement/pathfinding/mesh_data/waypoints"] = { [1] = origin, [2] = target },
		["@s/movement/pathfinding/mesh_data/connections"] = { [1] = { [2] = "" } },
		["@s/movement/pathfinding/mesh_data/edge_rules"] = {},
		["@s/movement/pathfinding/mesh_data/node_rules"] = {},
		["@s/movement/pathfinding/mesh_data/cannonlinks"] = {},
		["@s/movement/pathfinding/mesh_data/jumplinks"] = {},
	})
	equal(pathfinding.Pathfind(target, "Target", { { Position = target, Label = "Glider" } }), true)
	equal(#calls, 1)
	equal(calls[1], "Glider")
	equal(walks, 1)
end)

test("pathfinding: glider opens, steers and closes even when cancelled", function()
	local glider = load("src/movement/pathfinding/glider.luau")
	local active, airborne, cancelled = false, false, false
	local clock, jumps, landed = 0, 0, 0
	local target = Vector3.new(100, 20, 0)
	local root = { Position = Vector3.new(0, 100, 0) }
	local humanoid = { Health = 100, Move = function() end }
	setmetatable(humanoid, {
		__newindex = function(self, key, value)
			if key == "Jump" and value then
				if airborne then
					active = not active
				end
				jumps += 1
			end
		end,
	})
	local character = {
		FindFirstChild = function()
			return if active then {} else nil
		end,
	}
	local handler = load("src/movement/pathfinding/paths/glider.luau", {
		["@s/state"] = { Character = character, Humanoid = humanoid, Root = root },
		["@s/services"] = {
			RunService = {
				Heartbeat = {
					Wait = function()
						clock += 0.1
					end,
				},
				PreRender = {
					Wait = function()
						clock += 0.1
						root.Position = target
						return 0.1
					end,
				},
			},
		},
		["@s/movement/walk"] = {
			Stopped = function()
				return cancelled or humanoid.Health <= 0
			end,
			InAir = function()
				return airborne
			end,
			Jump = function()
				airborne = true
			end,
			WaitUntilLanded = function()
				landed += 1
				return true
			end,
		},
		["@s/movement/pathfinding/glider"] = glider,
	}, { os = {
		clock = function()
			return clock
		end,
	} })
	equal(handler.Glide(target), true)
	equal(active, false)
	equal(jumps, 2)
	equal(landed, 1)
	root.Position = Vector3.new(0, 100, 0)
	cancelled = true
	active = true
	equal(handler.Stop(), true)
	equal(active, false)
	equal(handler.Glide(target), false)
end)

test("pathfinding: missing routes warn without a UI or spawn value", function()
	local warnings = {}
	local state = { Character = {}, Humanoid = { Health = 100 }, Root = { Position = Vector3.new(0, 0, 0) } }
	local pathfinding = load("src/movement/pathfinding/init.luau", {
		["@s/state"] = state,
		["@s/core/config"] = { State = {} },
		["@s/movement/pathfinding/search"] = function() end,
		["@s/movement/pathfinding/route_rules"] = function() end,
		["@s/movement/pathfinding/paths"] = function() end,
		["@s/movement/pathfinding/glider"] = load("src/movement/pathfinding/glider.luau"),
		["@s/movement/pathfinding/find_nodes"] = {
			Find = function() end,
			HasObstacle = function()
				return false
			end,
		},
		["@s/movement/walk"] = {
			WaitUntilLanded = function()
				return true
			end,
			Stopped = function()
				return false
			end,
			HorizontalDistanceSquared = function()
				return 0
			end,
		},
		["@s/services"] = { LocalPlayer = {} },
		["@s/movement/pathfinding/mesh_data/waypoints"] = {},
		["@s/movement/pathfinding/mesh_data/connections"] = {},
		["@s/movement/pathfinding/mesh_data/edge_rules"] = {},
		["@s/movement/pathfinding/mesh_data/node_rules"] = {},
		["@s/movement/pathfinding/mesh_data/cannonlinks"] = {},
		["@s/movement/pathfinding/mesh_data/jumplinks"] = {},
	}, {
		warn = function(message)
			table.insert(warnings, message)
		end,
		task = { wait = function() end },
	})
	equal(pathfinding.Pathfind(Vector3.new(1, 0, 0), "Target"), false)
	equal(warnings[1], "No path found: Target")
	equal(state.Humanoid.Health, 100)
end)

test("face: shift lock works when the mobile control is absent", function()
	local function node(children, visible)
		return {
			children = children or {},
			Visible = visible,
			FindFirstChild = function(self, name)
				return self.children[name]
			end,
			IsA = function(_, class)
				return class == "GuiButton"
			end,
		}
	end
	local fired = {}
	local desktop = node({}, true)
	local mobile = node({}, true)
	local gui = node({ ControlGui = node({ BottomLeftControl = node({ MouseLockLabel = desktop }) }) })
	local input = { MouseBehavior = "default" }
	local face = load("src/movement/face.luau", {
		["@s/state"] = { Humanoid = {} },
		["@s/movement/walk"] = {
			Stopped = function()
				return false
			end,
		},
		["@s/services"] = {
			UserInputService = input,
			RunService = { Heartbeat = {} },
			LocalPlayer = { PlayerGui = gui },
		},
	}, {
		Enum = { MouseBehavior = { LockCenter = "locked" } },
		firesignal = function(signal)
			table.insert(fired, signal)
		end,
	})
	desktop.MouseButton1Click = "desktop"
	mobile.MouseButton1Click = "mobile"
	equal(face.ShiftLock(true), true)
	equal(fired[1], "desktop")
	gui.children.ShiftLockButton = node({ MouseLockLabel = mobile })
	equal(face.ShiftLock(true), true)
	equal(fired[2], "mobile")
	input.MouseBehavior = "locked"
	equal(face.ShiftLock(true), true)
	equal(#fired, 2)
end)

test("walk: cancellation and jump cleanup survive failed connections", function()
	local state = { Context = {}, Humanoid = { Jump = false } }
	local enabled, disabled = 0, 0
	local connection = {
		Disable = function()
			disabled += 1
		end,
		Enable = function()
			enabled += 1
		end,
	}
	local bad = {
		Disable = function()
			error("unavailable")
		end,
		Enable = function()
			error("unexpected")
		end,
	}
	local walk = load("src/movement/walk.luau", {
		["@s/state"] = state,
		["@s/services"] = { UserInputService = { JumpRequest = {} }, RunService = { Heartbeat = {}, PreRender = {} } },
	}, {
		getconnections = function()
			return { connection, bad }
		end,
	})
	equal(walk.Stopped({ Health = -1 }), true)
	state.Context.Cancelled = true
	equal(walk.Stopped({ Health = 100 }), true)
	state.Context.Cancelled = nil
	walk.Jump()
	equal(state.Humanoid.Jump, true)
	equal(disabled, 1)
	equal(enabled, 1)
	state.Humanoid = setmetatable({}, {
		__newindex = function()
			error("jump failed")
		end,
	})
	local ok = pcall(walk.Jump)
	equal(ok, false)
	equal(disabled, 2)
	equal(enabled, 2)
end)

test("mesh: avoidance blocks crossing edges without removing valid routes", function()
	local mesh = load("src/movement/pathfinding/mesh.luau")
	local origin = Vector3.new(0, 0, 0)
	local size = Vector3.new(9, 0, 9)
	local function id(points, x, z)
		for serial, position in points do
			if position.X == x and position.Z == z then
				return serial
			end
		end
		error(`missing point {x}, {z}`)
	end
	local points, edges = mesh(origin, size, { [Vector3.new(1.5, 1, 1.5)] = 0.5 })
	local a = id(points, 0, 0)
	local b = id(points, 3, 3)
	local c = id(points, 0, 3)
	local d = id(points, 3, 0)
	equal(edges[a][b], nil)
	equal(edges[b][a], nil)
	equal(edges[c][d], nil)
	equal(edges[d][c], nil)
	equal(edges[a][d], "")
	local search = load("src/movement/pathfinding/search.luau", {
		["@s/state"] = {},
		["@s/movement/pathfinding/shortcut_cost"] = load("src/movement/pathfinding/shortcut_cost.luau"),
	})
	local route = search(points, edges, a, b, points[a], points[b])
	truthy(route)
	for _, point in route do
		local dx, dz = point.Position.X - 1.5, point.Position.Z - 1.5
		truthy(dx * dx + dz * dz > 0.25)
	end
	points, edges = mesh(origin, size, { [Vector3.new(-1.5, 1, -1.5)] = 0.5 })
	a = id(points, -3, 0)
	b = id(points, 0, -3)
	equal(edges[a][b], nil)
	equal(edges[b][a], nil)
end)

test("mesh cache: stable IDs and invalidation for moved targets and changed radii", function()
	local generate = load("src/movement/pathfinding/mesh.luau")
	local cache = load("src/movement/pathfinding/mesh_cache.luau", {
		["@s/movement/pathfinding/mesh"] = generate,
	})
	local origin = Vector3.new(0, 0, 0)
	local size = Vector3.new(9, 0, 9)
	local target = { Position = Vector3.new(0, 1, 0) }
	local avoid = { [target] = 1 }
	local first = cache(origin, size, avoid)
	equal(cache(origin, size, avoid), first)
	for i = 2, #first.PointIds do
		truthy(first.PointIds[i - 1] < first.PointIds[i])
	end
	target.Position = Vector3.new(3, 1, 3)
	local moved = cache(origin, size, avoid)
	truthy(moved ~= first)
	equal(cache(origin, size, avoid), moved)
	avoid[target] = 2
	local resized = cache(origin, size, avoid)
	truthy(resized ~= moved)
	avoid[target] = nil
	local cleared = cache(origin, size, avoid)
	truthy(cleared ~= resized)
	equal(cache(origin, size, nil), cleared)
	truthy(cache(origin, Vector3.new(12, 0, 12), nil) ~= cleared)
end)

test("field: reload removes fields that are no longer unlocked", function()
	local bees = 35
	local fields = {}
	local names = {
		"Blue Flower Field",
		"Clover Field",
		"Dandelion Field",
		"Sunflower Field",
		"Mushroom Field",
		"Bamboo Field",
		"Spider Field",
		"Strawberry Field",
		"Pineapple Patch",
		"Stump Field",
		"Pine Tree Forest",
		"Rose Field",
		"Cactus Field",
		"Pumpkin Patch",
		"Mountain Top Field",
		"Coconut Field",
		"Pepper Patch",
	}
	for i, name in names do
		fields[name] = {
			Position = Vector3.new(i * 100, 0, 0),
			Size = Vector3.new(10, 10, 10),
			FindFirstChild = function() end,
		}
	end
	local state = {}
	local field = load("src/movement/field.luau", {
		["@s/state"] = state,
		["@s/remotes"] = { StatTools = {
			CountBees = function()
				return bees
			end,
		} },
	}, { workspace = { FlowerZones = fields } })
	field.Load()
	equal(field.List()["Pepper Patch"], true)
	equal(field.Find(fields["Pepper Patch"].Position), "Pepper Patch")
	bees = 0
	field.Load()
	equal(state.Bees, 0)
	equal(field.List()["Pepper Patch"], nil)
	equal(field.Find(fields["Pepper Patch"].Position), nil)
	equal(field.List()["Blue Flower Field"], true)
	field.Load()
	equal(#field.FieldSearch, 5)
end)

test("search: rendered items include tab and folder names", function()
	local noop = function() end
	local hidden = false
	local target = { Visible = true }
	local folder = {
		Box = {},
		IsHidden = function()
			return hidden
		end,
		SetOpen = noop,
	}
	local tab = { Left = { Frame = {} }, AddNavGroup = noop }
	local render = load("src/library/render_schema.luau", {
		["@s/core/config"] = { Values = {}, Set = noop },
		["@s/library/utils"] = {},
		["@s/library/features/search/highlight"] = noop,
		["@s/library/elements/tab"] = function()
			return tab
		end,
		["@s/library/elements/folder"] = function()
			return folder
		end,
		["@s/library/elements/space"] = noop,
		["@s/library/elements/label"] = noop,
		["@s/library/elements/switch"] = function()
			return target
		end,
		["@s/library/elements/dropdown"] = noop,
		["@s/library/elements/slider"] = noop,
		["@s/library/elements/textbox"] = noop,
		["@s/library/elements/button"] = noop,
		["@s/library/elements/colorpicker"] = noop,
	})
	local items = render({}, {
		{
			Title = "Farming",
			Children = {
				{
					Title = "General",
					Children = {
						{ Kind = "switch", Title = "Auto Farm", ID = "autofarm", Default = false },
					},
				},
			},
		},
	})
	equal(#items, 1)
	equal(items[1].Path, "Farming / General")
	for _, text in { "auto farm", "autofarm", "farming", "general" } do
		truthy(items[1].SearchText:find(text, 1, true))
	end
	equal(items[1].IsAvailable(), true)
	hidden = true
	equal(items[1].IsAvailable(), false)
end)

test("modal: changelogs reopen after the close button destroys them", function()
	local instances = {}
	local toggle = load("src/ui_modals/changelogs.luau", {
		["@s/library/elements/modal"] = function()
			local instance = { Destroying = signal() }
			function instance:Destroy()
				self.Destroying:Fire()
			end
			table.insert(instances, instance)
			return { Instance = instance, Box = { TextBox = { Destroy = function() end } } }
		end,
		["@s/ui_modals/schema/changelogs"] = {},
	})
	local library = { Screen = {}, Main = {} }
	toggle(library)
	equal(#instances, 1)
	instances[1]:Destroy()
	toggle(library)
	equal(#instances, 2)
	toggle(library)
	equal(#instances, 2)
	toggle(library)
	equal(#instances, 3)
end)

test("modal: position stays inside both viewport edges", function()
	local box = {}
	local clone = { ScrollingFrame = box }
	local template = {
		Clone = function()
			return clone
		end,
	}
	local modal = load("src/library/elements/modal.luau", {
		["@s/services"] = {
			GuiService = {
				GetGuiInset = function()
					return roblox.Vector2.new(0, 36)
				end,
			},
		},
		["@s/library/utils"] = {
			AddCorner = function() end,
			AddPadding = function() end,
			AddListLayout = function()
				return {}
			end,
		},
		["@s/library/elements/window"] = function()
			return {
				Bar = {},
				GetExpandedSize = function()
					return roblox.Vector2.new(300, 200)
				end,
			}
		end,
		["@s/library/elements/button_bar"] = function()
			return { Activated = { Once = function() end } }
		end,
	}, {
		Instance = {
			new = function(class)
				if class == "Frame" then
					return template
				elseif class == "ScrollingFrame" then
					return box
				else
					return {}
				end
			end,
		},
		Enum = {
			AutomaticSize = { Y = "Y" },
			ScrollingDirection = { Y = "Y" },
			Font = { GothamBold = "Bold" },
			HorizontalAlignment = { Center = "Center" },
		},
		Vector2 = roblox.Vector2,
		UDim2 = roblox.UDim2,
		Color3 = roblox.Color3,
	})
	local parent = { AbsoluteSize = roblox.Vector2.new(400, 250) }
	local window = { AbsolutePosition = roblox.Vector2.new(300, 220), AbsoluteSize = roblox.Vector2.new(100, 200) }
	local result = modal(parent, window, "Test")
	equal(result.Instance, clone)
	equal(clone.Position.X.Offset, 92)
	equal(clone.Position.Y.Offset, 42)
end)

test("ui: title-bar dragging coalesces frame updates and applies the final position immediately", function()
	local function event()
		local callback
		return {
			Connect = function(_, fn)
				callback = fn
			end,
			Fire = function(_, ...)
				if callback then
					callback(...)
				end
			end,
		}
	end
	local drag = { DragStart = event(), DragContinue = event(), DragEnd = event() }
	local title = {}
	local indicator = { Activated = event() }
	local corner = {}
	local bar = { TextLabel = title, ImageButton = indicator, UICorner = corner }
	function bar:Clone()
		return self
	end
	local queued = {}
	local create = load("src/library/elements/bar.luau", {
		["@s/library/utils"] = {
			AddCorner = function()
				return corner
			end,
			BindMainColor = function() end,
		},
		["@s/services"] = {
			TweenService = {
				Create = function()
					return { Play = function() end }
				end,
			},
			RunService = { PreRender = {
				Once = function(_, fn)
					table.insert(queued, fn)
				end,
			} },
		},
	}, {
		Instance = {
			new = function(class)
				if class == "Frame" then
					return bar
				end
				if class == "TextLabel" then
					return title
				end
				if class == "ImageButton" then
					return indicator
				end
				if class == "UIDragDetector" then
					return drag
				end
				return {}
			end,
		},
		Enum = {
			Font = { GothamBold = "Bold" },
			TextXAlignment = { Left = "Left" },
			UIDragDetectorResponseStyle = { CustomOffset = "CustomOffset" },
		},
		UDim = roblox.UDim,
		UDim2 = roblox.UDim2,
		Vector2 = roblox.Vector2,
		Color3 = roblox.Color3,
	})
	local parent = { Position = roblox.UDim2.fromOffset(10, 20) }
	create(parent, "Atlas", function() end)
	drag.DragStart:Fire(roblox.Vector2.new(100, 100))
	drag.DragContinue:Fire(roblox.Vector2.new(110, 120))
	drag.DragContinue:Fire(roblox.Vector2.new(120, 140))
	equal(#queued, 1)
	queued[1]()
	equal(parent.Position.X.Offset, 30)
	equal(parent.Position.Y.Offset, 60)
	drag.DragContinue:Fire(roblox.Vector2.new(130, 150))
	drag.DragEnd:Fire(roblox.Vector2.new(140, 160))
	equal(parent.Position.X.Offset, 50)
	equal(parent.Position.Y.Offset, 80)
	queued[2]()
	equal(parent.Position.X.Offset, 50)
end)

test("console: opening clamps its position to the viewport", function()
	local noop = function() end
	local main = { Visible = false }
	local button = { Activated = { Connect = noop } }
	local console = load("src/library/features/console/init.luau", {
		["@s/library/elements/window"] = function()
			return {
				SetSize = function()
					return roblox.Vector2.new(300, 200)
				end,
				GetExpandedSize = function()
					return roblox.Vector2.new(300, 200)
				end,
			}
		end,
		["@s/library/features/console/prefabs"] = {
			CreateConsole = function()
				return { Main = main, Box = {}, Layout = {}, CopyButton = button, ClearButton = button }
			end,
		},
		["@s/library/features/console/output"] = function()
			return { Copy = noop, Clear = noop, Log = noop, Warn = noop, Error = noop, Table = noop, Status = noop }
		end,
		["@s/services"] = {
			GuiService = {
				GetGuiInset = function()
					return roblox.Vector2.new(0, 36)
				end,
			},
		},
	}, { Vector2 = roblox.Vector2, UDim2 = roblox.UDim2 })
	local parent = { AbsoluteSize = roblox.Vector2.new(400, 250) }
	local window = { AbsolutePosition = roblox.Vector2.new(300, 220), AbsoluteSize = roblox.Vector2.new(100, 200) }
	local output = console(parent, window)
	output.Toggle()
	equal(main.Visible, true)
	equal(main.Position.X.Offset, 92)
	equal(main.Position.Y.Offset, 42)
end)

test("console: copying works without notifications and strips serializer colors", function()
	local copied, warnings = {}, {}
	local box = {
		CanvasPosition = roblox.Vector2.new(),
		AbsoluteCanvasSize = roblox.Vector2.new(),
		AbsoluteWindowSize = roblox.Vector2.new(),
		GetPropertyChangedSignal = function()
			return { Connect = function() end }
		end,
	}
	local layout = { AbsoluteContentSize = roblox.Vector2.new() }
	local output = load("src/library/features/console/output.luau", {
		["@s/state"] = {},
		["@s/integrations/webhook"] = { Record = function() end },
		["@s/services"] = { RunService = { Heartbeat = {
			Once = function(_, fn)
				fn()
			end,
		} } },
		["@s/utils/leopard-syn"] = {
			Serialize = function()
				return '<font color="#00ff00">value</font>'
			end,
		},
		["@s/library/features/console/prefabs"] = {
			CloneLogLabel = function()
				return {}
			end,
		},
	}, {
		Color3 = roblox.Color3,
		Vector2 = roblox.Vector2,
		os = {
			date = function()
				return "12:00:00"
			end,
		},
		setclipboard = function(text)
			table.insert(copied, text)
		end,
		warn = function(message)
			table.insert(warnings, message)
		end,
	})(box, layout)
	output.Table({})
	output.Copy()
	equal(copied[1], "[12:00:00] [Table] value")
	equal(warnings[1], "Console output copied")
	output.Clear()
	output.Copy()
	equal(warnings[2], "There is nothing to copy")
end)

test("search: matches words in any order and ignores repeated whitespace", function()
	local function event()
		local callbacks = {}
		return {
			Connect = function(_, fn)
				table.insert(callbacks, fn)
			end,
			Fire = function(...)
				for _, fn in callbacks do
					fn(...)
				end
			end,
		}
	end
	local changed = event()
	local text_box = {
		Text = "",
		CursorPosition = -1,
		FocusLost = event(),
		GetPropertyChangedSignal = function()
			return changed
		end,
		ReleaseFocus = function() end,
		CaptureFocus = function() end,
		IsFocused = function()
			return true
		end,
	}
	local result_count = { Text = "" }
	local page = {
		Frame = {},
		CanvasPosition = roblox.Vector2.new(),
		AbsolutePosition = roblox.Vector2.new(),
		AbsoluteWindowSize = roblox.Vector2.new(100, 100),
		AbsoluteCanvasSize = roblox.Vector2.new(100, 100),
	}
	local buttons = {}
	local search = load("src/library/features/search/init.luau", {
		["@s/state"] = { SelectedTab = { Name = "Home", Index = 1 } },
		["@s/core/config"] = { Values = {} },
		["@s/services"] = {
			UserInputService = {
				InputBegan = event(),
				IsKeyDown = function()
					return false
				end,
			},
		},
		["@s/core/listeners"] = { Add = function() end },
		["@s/library/elements/tab"] = function()
			return { Button = { Destroy = function() end }, Left = page }
		end,
		["@s/library/elements/folder"] = function()
			return { Box = {} }
		end,
		["@s/library/utils"] = {
			MainColor = function()
				return "color"
			end,
		},
		["@s/library/features/search/prefabs"] = {
			CreateContents = function()
				return { TextLabel = result_count, TextBox = text_box }
			end,
			CloneResult = function()
				local button = {
					SelectionOutline = {},
					Path = {},
					Title = {},
					Value = {},
					Back = { Activated = event() },
					Activated = event(),
					MouseEnter = event(),
					MouseLeave = event(),
					AbsolutePosition = roblox.Vector2.new(),
					AbsoluteSize = roblox.Vector2.new(100, 20),
				}
				table.insert(buttons, button)
				return button
			end,
		},
	}, { Vector2 = roblox.Vector2 })
	local feature = search({ Tabs = {} })
	feature.SetItems({
		{
			Title = "Auto Farm",
			Path = "Farming / General",
			Kind = "Switch",
			SearchText = "auto farm farming general",
			IsAvailable = function()
				return true
			end,
			NavigateTo = function() end,
		},
	})
	text_box.Text = "  FARM   auto  "
	changed:Fire()
	equal(result_count.Text, "1 result(s) across the menu")
	equal(#buttons, 1)
	equal(buttons[1].Title.Text, "Auto Farm")
	text_box.Text = "missing farm"
	changed:Fire()
	equal(result_count.Text, "No matching pages or settings")
	equal(buttons[1].Visible, false)
end)

test("stickers: stacker filters non-stackable tiles and keeps deterministic order", function()
	local function event()
		local callbacks = {}
		return {
			Connect = function(_, fn)
				table.insert(callbacks, fn)
			end,
			Once = function(_, fn)
				table.insert(callbacks, fn)
			end,
			Fire = function()
				for _, fn in callbacks do
					fn()
				end
				table.clear(callbacks)
			end,
		}
	end
	local buttons, icons = {}, {}
	local function instance(class)
		local object = {
			MouseEnter = event(),
			MouseLeave = event(),
			Activated = event(),
			Destroying = event(),
			Destroy = function() end,
		}
		if class == "ImageButton" then
			table.insert(buttons, object)
		end
		if class == "ImageLabel" then
			table.insert(icons, object)
		end
		return object
	end
	local types = {
		Stackable = { CosmeticType = "Sticker", SortID = 20, StackBuffDesc = "+1", Image = "stack" },
		Decorative = { CosmeticType = "Sticker", SortID = 10, Image = "decorative" },
		["No Sort"] = { CosmeticType = "Sticker", StackBuffDesc = "+2", Image = "no-sort" },
		Hidden = {
			CosmeticType = "Sticker",
			SortID = 1,
			HiddenFromIndex = true,
			StackBuffDesc = "+3",
			Image = "hidden",
		},
		["Aries Star Sign"] = { CosmeticType = "Sticker", SortID = 2, StackBuffDesc = "+4", Image = "star" },
		Skin = { CosmeticType = "Cub Skin", SortID = 3, StackBuffDesc = "+5", Image = "skin" },
	}
	local modal = load("src/ui_modals/stickers.luau", {
		["@s/core/config"] = {
			Values = { stacker_stickers = {}, discard_stickers = {} },
			Subscribe = function()
				return function() end
			end,
			Set = function() end,
		},
		["@s/remotes"] = { StickerTypes = types },
		["@s/library/utils"] = { AddCorner = function() end, AddPadding = function() end },
		["@s/library/elements/modal"] = function()
			return {
				Instance = { Destroying = event() },
				Box = {
					TextBox = {
						Text = "",
						GetPropertyChangedSignal = function()
							return event()
						end,
					},
				},
			}
		end,
		["@s/library/elements/dropdown"] = function() end,
		["@s/services"] = { TextService = {}, TweenService = {}, GuiService = {} },
	}, {
		Instance = { new = instance },
		Enum = {
			AutomaticSize = { XY = "XY" },
			HorizontalAlignment = { Center = "Center" },
			SortOrder = { LayoutOrder = "LayoutOrder" },
			Font = { Highway = "Highway" },
		},
		Vector2 = roblox.Vector2,
		UDim2 = roblox.UDim2,
		Color3 = roblox.Color3,
	})
	modal({ Screen = {}, Main = {} }, "stacker")
	equal(#buttons, 2)
	equal(icons[1].Image, "stack")
	equal(icons[2].Image, "no-sort")
	equal(buttons[1].LayoutOrder, 1)
	equal(buttons[2].LayoutOrder, 2)
	table.clear(buttons)
	table.clear(icons)
	modal({ Screen = {}, Main = {} }, "discard")
	equal(#buttons, 3)
	equal(icons[1].Image, "decorative")
	equal(icons[2].Image, "stack")
	equal(icons[3].Image, "no-sort")
	equal(buttons[3].LayoutOrder, 3)
end)

test("memory match modal: updates stay scoped to each game and search includes item names", function()
	local function event()
		local callbacks = {}
		return {
			Connect = function(_, fn)
				table.insert(callbacks, fn)
			end,
			Once = function(_, fn)
				table.insert(callbacks, fn)
			end,
			Fire = function(...)
				for _, fn in callbacks do
					fn(...)
				end
			end,
		}
	end
	local changed = event()
	local search = {
		Text = "",
		GetPropertyChangedSignal = function()
			return changed
		end,
	}
	local subscriptions, updates, switches, visible = {}, {}, {}, {}
	local pool = { { Name = "Visible Label", Prize = { Category = "Other", Type = "InternalType" } } }
	local modal = load("src/ui_modals/memory_match.luau", {
		["@s/core/config"] = {
			Values = { memorymatch_bl_Basic = {}, memorymatch_bl_Night = {} },
			GetUpdateEvent = function(id)
				return function(value)
					updates[id] = value
				end
			end,
			Subscribe = function(id, fn)
				subscriptions[id] = fn
				return function() end
			end,
			Set = function() end,
		},
		["@s/services"] = { ReplicatedStorage = { EggTypes = { FindFirstChild = function() end } } },
		["@s/remotes"] = {
			MemoryMatchGameTypes = { Basic = { Pool = pool }, Night = { Pool = pool } },
			StickerTypes = {},
		},
		["@s/library/show_if"] = {
			SetVisible = function(switch, value)
				visible[switch] = value
			end,
		},
		["@s/library/utils"] = {},
		["@s/library/elements/modal"] = function()
			return { Instance = { Destroying = event() }, Box = { TextBox = search } }
		end,
		["@s/library/elements/folder"] = function()
			return { Box = {}, Instance = {} }
		end,
		["@s/library/elements/switch"] = function(_, _, id)
			local switch = { ID = id }
			switches[id] = switch
			return switch
		end,
	})
	modal({ Screen = {}, Main = {} })
	subscriptions.memorymatch_bl_Basic({ ["Visible Label"] = true })
	equal(updates["memorymatch_bl_Basic_Visible Label"], true)
	equal(updates["memorymatch_bl_Night_Visible Label"], nil)
	table.clear(updates)
	subscriptions.memorymatch_bl_Night({})
	equal(updates["memorymatch_bl_Night_Visible Label"], false)
	equal(updates["memorymatch_bl_Basic_Visible Label"], nil)
	search.Text = "visible label"
	changed:Fire()
	equal(visible[switches["memorymatch_bl_Basic_Visible Label"]], true)
	equal(visible[switches["memorymatch_bl_Night_Visible Label"]], true)
end)

test("quests: planter source lists are recognized and missing task entries are skipped", function()
	local tasks = {
		{
			Type = "Collect Items",
			Description = "Collect from planters",
			Item = "Pollen",
			Source = { "Other", "Planter" },
		},
	}
	local data = { Quests = { Active = { { Name = "Quest", StartValues = {} } } } }
	local quests = load("src/features/quests.luau", {
		["@s/core/config"] = { State = { quest_blackbear = true, quest_planters = true } },
		["@s/movement/field"] = { FieldNames = {} },
		["@s/listeners/state"] = { Items = {} },
		["@s/remotes/secure_call"] = function(fn, _, ...)
			return fn(...)
		end,
		["@s/services"] = { ReplicatedStorage = { Quests = {}, Gui = { QuestMenu = { QuestMenuData = {} } } } },
		["@s/remotes"] = {
			Cache = function()
				return data
			end,
			QuestData = { Quest = { Name = "Quest", NPC = "Black Bear", Repeatable = false, Tasks = tasks } },
			QuestProgress = function()
				return { { 0, 0, 1 }, { 0, 0, 1 } }
			end,
		},
	})
	quests.Refresh()
	equal(#quests.State.Planters, 1)
	equal(quests.State.Planters[1].Type, "Planter Items")
	equal(quests.State.Planters[1].Item, "Pollen")
end)

test("quests: field selection and claim eligibility use configured NPCs", function()
	local config = {
		quest_enabled = true,
		quest_blackbear = true,
		quest_pollen = true,
		quest_goo = true,
		quest_claim = { ["Black Bear"] = true },
		quest_best_blue_field = "Auto",
	}
	local active = { { Name = "Quest", StartValues = {} }, { Name = "Other", StartValues = {} } }
	local data = { Quests = { Active = active } }
	local tasks = {
		{ Type = "Collect Pollen", Description = "Pollen", Color = "Blue", Amount = 100 },
		{ Type = "Collect Goo", Description = "Goo", Zone = "A", Amount = 10 },
	}
	local quests = load("src/features/quests.luau", {
		["@s/core/config"] = { State = config },
		["@s/movement/field"] = { FieldNames = { A = true, ["Blue Flower Field"] = true } },
		["@s/listeners/state"] = { Items = {} },
		["@s/remotes/secure_call"] = function(fn, _, ...)
			return fn(...)
		end,
		["@s/services"] = { ReplicatedStorage = { Quests = {}, Gui = { QuestMenu = { QuestMenuData = {} } } } },
		["@s/remotes"] = {
			Cache = function()
				return data
			end,
			QuestData = {
				Quest = { Name = "Quest", NPC = "Black Bear", Repeatable = false, Tasks = tasks },
				Other = { Name = "Other", NPC = "Mother Bear", Repeatable = false, Tasks = {} },
			},
			QuestProgress = function(_, _, _, name)
				if name == "Quest" then
					return { { 0, 0, 100 }, { 0, 0, 10 } }
				end
				return { { 1, 1, 1 } }
			end,
		},
	})
	quests.Refresh()
	equal(quests.Field(), "Blue Flower Field")
	config.quest_best_blue_field = "A"
	equal(quests.Field(), "A")
	config.quest_enabled = false
	equal(quests.Field(), nil)
	config.quest_enabled = true
	data.Quests.Active = { active[1] }
	local claims = quests.Claimable(data)
	equal(#claims, 0)
	data.Quests.Active = { active[2] }
	equal(#quests.Claimable(data), 0)
	config.quest_claim["Mother Bear"] = true
	equal(quests.Claimable(data)[1].Name, "Other")
end)

test("quests: scheduler refreshes, claims completed quests and uses gumdrops in field", function()
	local config = { quest_enabled = true, quest_goo_method = "Gumdrops" }
	local manager = { EnabledTasks = {} }
	manager.Add = function(_, fn)
		manager.fn = fn
	end
	manager.Cancel = function(name, value, _, _, set)
		if set then
			manager.EnabledTasks[name] = value or nil
		end
	end
	local data = { Eggs = { Gumdrops = 2 }, PlayerActiveTimes = {} }
	local claims, items = {}, {}
	local quest = {
		State = { List = { { Type = "Goo", Field = "A" } }, Priority = {} },
		Field = function()
			return "A"
		end,
	}
	quest.Refresh = function()
		quest.refreshed = (quest.refreshed or 0) + 1
	end
	quest.Claimable = function()
		return { { Name = "Quest" }, { Name = "Pool Quest", Pool = "Pool" } }
	end
	quest.Acceptable = function()
		return {}
	end
	load("src/tasks/main/20.quests.luau", {
		["@s/core/manager"] = manager,
		["@s/core/config"] = { State = config, OnChange = function() end },
		["@s/state"] = { Root = { Position = Vector3.zero } },
		["@s/movement"] = {},
		["@s/services"] = {},
		["@s/movement/field"] = {
			Find = function()
				return "A"
			end,
		},
		["@s/features/quests"] = quest,
		["@s/features/toys"] = {},
		["@s/remotes"] = {
			Cache = function()
				return data
			end,
			Event = {
				CompleteQuest = function(name)
					table.insert(claims, name)
				end,
				CompleteQuestFromPool = function(name)
					table.insert(claims, name)
				end,
				PlayerActivesCommand = function(item)
					table.insert(items, item.Name)
				end,
			},
		},
	}, {
		os = {
			clock = function()
				return 0
			end,
		},
		workspace = {
			GetServerTimeNow = function()
				return 10
			end,
		},
	})
	equal(manager.EnabledTasks.quests, true)
	equal(manager.fn({}), true)
	equal(quest.refreshed, 1)
	equal(claims[1], "Quest")
	equal(claims[2], "Pool")
	equal(items[1], "Gumdrops")
	equal(manager.fn({}), true)
	equal(#claims, 2)
	equal(#items, 1)
end)

test("equipment: failed retries are isolated per item and console is optional", function()
	local now = 0
	local calls, warnings = {}, {}
	local state = { Context = {} }
	local equipment = load("src/features/equipment.luau", {
		["@s/core/config"] = { State = {} },
		["@s/state"] = state,
		["@s/remotes"] = {
			Cache = function()
				return { Accessories = { "Gummy Mask", "Bubble Mask" }, Collectors = {} }
			end,
			Event = {
				ItemPackageEvent = function(_, data)
					table.insert(calls, data.Type)
					return data.Type ~= "Gummy Mask"
				end,
			},
		},
		["@s/movement/shops"] = { GummyBearShop = Vector3.new(1, 0, 0), BlueHQ = Vector3.new(2, 0, 0) },
		["@s/movement"] = {
			Move = function()
				return true
			end,
		},
	}, {
		os = {
			clock = function()
				return now
			end,
		},
		task = { wait = function() end },
		warn = function(message)
			table.insert(warnings, message)
		end,
	})
	equal(equipment.Equip("Gummy Mask", true), true)
	equal(calls[1], "Gummy Mask")
	equal(equipment.Equip("Bubble Mask", true), true)
	equal(calls[2], "Bubble Mask")
	equal(equipment.Equip("Gummy Mask", true), true)
	equal(#calls, 2)
	now = 61
	equal(equipment.Equip("Gummy Mask", true), true)
	equal(#calls, 3)
	equal(warnings[1], "Failed to equip Gummy Mask")
end)

local function toy_fixture()
	local clock, activated, cancel_loot = 0, false, false
	local buffs, calls = {}, {}
	local config = { cannon = false, glider = false, autofarm = false, sprouts_enabled = false }
	local state = {
		Context = {},
		Bees = 35,
		Active = true,
		Character = {},
		Humanoid = { WalkSpeed = 16 },
		Root = { Position = Vector3.new(0, 0, 0) },
	}
	local data = { Eggs = {}, ToyTimes = {}, SystemTimes = {}, EquippedParachute = "None" }
	local glider = load("src/movement/pathfinding/glider.luau")
	local toys = load("src/features/toys.luau", {
		["@s/listeners/state"] = { Items = { Sprout = {} } },
		["@s/state"] = state,
		["@s/core/config"] = { State = config },
		["@s/remotes"] = {
			Cache = function()
				return data
			end,
			GetBuffTile = function(name)
				return buffs[name]
			end,
			Event = {
				NectarCondenser = function(name)
					table.insert(calls, name)
					data.Eggs[name .. "Vial"] = (data.Eggs[name .. "Vial"] or 0) + 1
				end,
			},
			Button = function(_, text)
				if text then
					return "Ready", "Green"
				end
			end,
			IsMobReady = function()
				return false
			end,
			IsGateOpen = function()
				return true
			end,
		},
		["@s/movement"] = {
			Move = function()
				return true
			end,
		},
		["@s/movement/field"] = { Set = function() end },
		["@s/movement/pathfinding/glider"] = glider,
		["@s/tasks"] = {
			Farm = function()
				if cancel_loot then
					state.Context.Cancelled = true
				end
			end,
		},
		["@s/services"] = {
			LocalPlayer = {},
			Lighting = { ClockTime = 12 },
			RunService = { Heartbeat = { Wait = function() end } },
			WaitWhile = function()
				return activated
			end,
		},
	}, {
		workspace = {
			GetServerTimeNow = function()
				return 1000
			end,
		},
		os = {
			clock = function()
				return clock
			end,
		},
	})
	local function toy(name)
		return {
			Name = name,
			FindFirstChild = function(_, child)
				if child == "Cooldown" then
					return {
						IsA = function(_, kind)
							return kind == "NumberValue"
						end,
						Value = 10,
					}
				end
			end,
		}
	end
	return toys,
		state,
		config,
		data,
		toy,
		{
			Buffs = buffs,
			Calls = calls,
			Advance = function(amount)
				clock += amount
			end,
			Activate = function(value)
				activated = value
			end,
			CancelLoot = function()
				cancel_loot = true
			end,
		}
end

test("farming: field rotation deduplicates, skips locked fields and resets on config changes", function()
	local rotation = load("src/features/field_rotation.luau")
	local available = { A = true, B = true, C = true }
	local config = { field = "A", field2 = "B", field3 = "C", multi_field = true, field_switch_interval = 2 }
	local timer = rotation.New()
	equal(timer.Get(config, available, 0), "A")
	equal(timer.Get(config, available, 119), "A")
	equal(timer.Get(config, available, 120), "B")
	equal(timer.Get(config, available, 240), "C")
	equal(timer.Get(config, available, 360), "A")
	config.field2 = "A"
	equal(#rotation.Fields(config, available), 2)
	equal(timer.Get(config, available, 361), "A")
	available.C = false
	equal(timer.Get(config, available, 362), "A")
	config.field = "Locked"
	equal(timer.Get(config, available, 363), "A")
	config.field2 = "None"
	config.field3 = "None"
	equal(timer.Get(config, available, 364), nil)
	config.field = "B"
	config.multi_field = false
	equal(timer.Get(config, available, 365), "B")
	equal(rotation.Interval({ field_switch_interval = 0 / 0 }), 10)
end)

test("farming: setfield rotates using the scheduler and tolerates missing console", function()
	local rotation = load("src/features/field_rotation.luau")
	local planters = load("src/features/planters.luau")
	local config = { field = "A", field2 = "B", field3 = "None", multi_field = true, field_switch_interval = 1 }
	local state = { FieldName = "A" }
	local manager = { EnabledTasks = {} }
	local changes, selected = {}, {}
	local now = 0
	manager.Add = function(_, fn)
		manager.fn = fn
	end
	load("src/tasks/main/39.setfield.luau", {
		["@s/core/manager"] = manager,
		["@s/core/config"] = {
			State = config,
			Values = config,
			OnChange = function(key, fn)
				changes[key] = fn
			end,
		},
		["@s/movement/field"] = {
			FieldNames = { A = true, B = true },
			Find = function()
				return nil
			end,
			Set = function(name, farming, follow)
				table.insert(selected, name)
				state.FieldName = name
				equal(farming, true)
				equal(follow, true)
			end,
		},
		["@s/features/field_rotation"] = rotation,
		["@s/features/planters"] = planters,
		["@s/features/badges"] = {},
		["@s/features/boosters"] = {},
		["@s/features/guiding"] = {},
		["@s/listeners/state"] = { Items = {} },
		["@s/features/rbc"] = load("src/features/rbc.luau"),
		["@s/features/quests"] = {
			Field = function()
				return nil
			end,
		},
		["@s/remotes"] = {
			GetPlanters = function()
				return {}
			end,
			Cache = function()
				return {}
			end,
		},
		["@s/state"] = state,
	}, { os = {
		clock = function()
			return now
		end,
	} })
	equal(manager.fn(), "farm")
	equal(#selected, 0)
	now = 60
	equal(manager.fn(), "farm")
	equal(selected[1], "B")
	now = 120
	equal(manager.fn(), "farm")
	equal(selected[2], "A")
	changes.autofarm(false)
	now = 180
	equal(manager.fn(), "farm")
	equal(state.FieldName, "A")
end)

test("toys: failed retries are isolated per toy and expire without a console", function()
	local toys, _, _, data, toy, control = toy_fixture()
	local wealth = toy("Wealth Clock")
	local honey = toy("Honeystorm")
	equal(toys.GetCooldown("Wealth Clock", wealth, data), 0)
	equal(toys.DoToy("Wealth Clock", { Instance = wealth, Position = Vector3.zero }), true)
	equal(toys.GetCooldown("Wealth Clock", wealth, data), 30)
	equal(toys.GetCooldown("Honeystorm", honey, data), 0)
	control.Advance(15)
	equal(toys.GetCooldown("Wealth Clock", wealth, data), 15)
	control.Advance(16)
	equal(toys.GetCooldown("Wealth Clock", wealth, data), 0)
end)

test("toys: glider access and loot cancellation preserve previous context", function()
	local toys, state, config, data, toy, control = toy_fixture()
	local royal = toy("Free Royal Jelly Dispenser")
	equal(toys.GetCooldown("Free Royal Jelly Dispenser", royal, data), 30)
	config.glider = true
	data.EquippedParachute = "Parachute"
	equal(toys.GetCooldown("Free Royal Jelly Dispenser", royal, data), 30)
	data.EquippedParachute = "Glider"
	equal(toys.GetCooldown("Free Royal Jelly Dispenser", royal, data), 0)
	config.glider = false
	config.cannon = true
	equal(toys.GetCooldown("Free Royal Jelly Dispenser", royal, data), 0)
	config.autofarm = true
	state.Context.Marker = "keep"
	control.Activate(true)
	control.CancelLoot()
	local honey = toy("Honeystorm")
	equal(toys.DoToy("Honeystorm", { Instance = honey, Position = Vector3.zero }), false)
	equal(state.Context.Marker, "keep")
	equal(state.Context.Cancelled, true)
end)

test("toys: nectar condenser requires selected buffs, twelve hours and vial capacity", function()
	local toys, _, config, data, toy, control = toy_fixture()
	local condenser = toy("Nectar Condenser")
	config.condenser_nectars = { Comforting = true, Motivating = true }
	control.Buffs["Comforting Nectar"] = { TimerStart = 1000, TimerDur = 43200 }
	control.Buffs["Motivating Nectar"] = { TimerStart = 1000, TimerDur = 50000 }
	data.Eggs.ComfortingVial = 10
	equal(toys.GetCooldown("Nectar Condenser", condenser, data), 0)
	control.Activate(true)
	equal(toys.DoToy("Nectar Condenser", { Instance = condenser, Position = Vector3.zero }), true)
	equal(control.Calls[1], "Motivating")
	equal(data.Eggs.MotivatingVial, 1)
	equal(toys.GetCooldown("Nectar Condenser", condenser, data), 5)
	control.Advance(5)
	control.Buffs["Motivating Nectar"] = { TimerStart = 1000, TimerDur = 43199 }
	equal(toys.GetCooldown("Nectar Condenser", condenser, data), 30)
	data.Eggs.ComfortingVial = 9
	equal(toys.GetCooldown("Nectar Condenser", condenser, data), 0)
	config.condenser_nectars.Comforting = false
	equal(toys.GetCooldown("Nectar Condenser", condenser, data), 30)
end)

test("integrations: HTTP handles 2xx, case-insensitive headers and unavailable UI", function()
	local warnings, errors = {}, {}
	local response = { Success = true, StatusCode = 201, Body = "ok" }
	local fail = false
	local state = {
		Active = true,
		Console = {
			Error = function(message, detail)
				table.insert(errors, { message, detail })
			end,
		},
	}
	local integration = load("src/integrations/init.luau", { ["@s/state"] = state }, {
		request = function()
			if fail then
				error("offline")
			end
			return response
		end,
		warn = function(...)
			table.insert(warnings, { ... })
		end,
	})
	local body, status = integration.Req({}, "request failed")
	equal(body, "ok")
	equal(status, 201)
	response = { Success = true, StatusCode = 204 }
	body, status = integration.Req({}, "request failed")
	equal(body, nil)
	equal(status, 204)
	response = {
		Success = false,
		StatusCode = 500,
		Headers = { ["content-type"] = "TEXT/HTML; charset=utf-8" },
		Body = "<html>",
	}
	body, status = integration.Req({}, "request failed")
	equal(body, nil)
	equal(status, nil)
	equal(errors[1][2], 500)
	equal(#warnings, 0)
	response = { Success = false, StatusCode = 503, Headers = { ["content-type"] = "application/json" }, Body = "{}" }
	integration.Req({}, "request failed")
	equal(warnings[1][1], "{}")
	state.Console = nil
	fail = true
	integration.Req({}, "request failed")
	local unavailable = load("src/integrations/init.luau", { ["@s/state"] = state }, {
		request = false,
		http_request = false,
		warn = function(...)
			table.insert(warnings, { ... })
		end,
	})
	unavailable.Req({}, "request failed")
	equal(warnings[#warnings][2], "HTTP request API is unavailable")
end)

test("autoload: profiles are sorted and fallback updates selected config", function()
	local files = {
		["atlas/default.json"] = "{}",
		["atlas/_autoload.json"] = serde.encode("json", {
			["1"] = { "missing", "Own" },
			["2"] = { "default", "Zulu" },
			["3"] = { "default", "Alpha" },
			alias = { "default", "Alpha" },
		}),
	}
	local state = { SelectedConfig = "old", SelectedProfile = { UserId = "1", Username = "Own", Autoload = "old" } }
	local warnings = {}
	local autoload = load("src/utils/autoload.luau", {
		["@s/state"] = state,
		["@s/core/config"] = {
			WriteConfig = function()
				return true
			end,
		},
		["@s/services"] = {
			LocalPlayer = { UserId = 1, Name = "Own" },
			HttpService = {
				JSONDecode = function(_, text)
					return serde.decode("json", text)
				end,
				JSONEncode = function(_, value)
					return serde.encode("json", value)
				end,
			},
		},
	}, {
		isfile = function(path)
			return files[path] ~= nil
		end,
		readfile = function(path)
			return files[path]
		end,
		writefile = function(path, value)
			files[path] = value
		end,
		warn = function(message)
			table.insert(warnings, message)
		end,
	})
	local names = autoload.GetMap()
	equal(#names, 3)
	equal(names[1], "Alpha")
	equal(names[2], "Own")
	equal(names[3], "Zulu")
	local calls = {}
	autoload.LoadPlayerConfig(function(name)
		table.insert(calls, name)
		return name == "default", if name == "default" then nil else "not found"
	end)
	equal(calls[1], "missing")
	equal(calls[2], "default")
	equal(state.SelectedConfig, "default")
	equal(state.SelectedProfile.Autoload, "default")
	equal(#warnings, 1)
end)

test("mob avoidance: classification, radii, targets and field relevance", function()
	local mob = load("src/features/mob_avoidance.luau")
	equal(mob.Kind("Ladybug (Lvl 1)"), "Ladybug")
	equal(mob.Kind("Rhino Beetle (Lvl 2)"), "Rhino Beetle")
	equal(mob.Kind("Spider (Lvl 4)"), "Spider")
	equal(mob.Kind("Mantis (Lvl 3)"), "Mantis")
	equal(mob.Kind("Scorpion (Lvl 5)"), "Scorpion")
	equal(mob.Kind("Werewolf (Lvl 7)"), "Werewolf")
	equal(mob.Kind("Vicious Bee (Lvl 8)"), nil)
	equal(mob.Kind("Aphid (Lvl 1)"), nil)
	equal(mob.Kind("Spiderling"), nil)
	equal(mob.Radius("Ladybug", nil), 20)
	equal(mob.Radius("Spider", 14), 24)
	equal(mob.Radius("Mantis", 0), 24)
	equal(mob.Radius("Werewolf", math.huge), 23)

	local character = { Name = "Player" }
	local player = { Name = "Player", Character = character }
	local part = { Parent = character }
	equal(mob.Targets(player, player, character), true)
	equal(mob.Targets(character, player, character), true)
	equal(mob.Targets(part, player, character), true)
	equal(mob.Targets({ Name = "Other" }, player, character), false)
	equal(mob.Targets(nil, player, character), false)
	equal(mob.Relevant(Vector3.new(100, 0, 0), "Field", "Field", Vector3.zero, 20), true)
	equal(mob.Relevant(Vector3.new(45, 0, 0), "Field", "Other", Vector3.zero, 20), true)
	equal(mob.Relevant(Vector3.new(60, 0, 0), "Field", "Other", Vector3.zero, 20), false)
	equal(mob.Relevant(Vector3.new(0, 30, 0), "Field", "Other", Vector3.zero, 20), false)
end)

test("mob avoidance: escape stays in field and avoids overlapping threats", function()
	local mob = load("src/features/mob_avoidance.luau")
	local field = Vector3.new(0, 0, 0)
	local size = Vector3.new(100, 0, 100)
	local start = Vector3.new(0, 0, 0)
	local zones = { { Position = Vector3.new(5, 0, 0), Radius = 20 } }
	local escape = mob.Escape(start, field, size, zones)
	truthy(escape)
	truthy((escape - zones[1].Position).Magnitude > 24)
	truthy(math.abs(escape.X) <= 47 and math.abs(escape.Z) <= 47)
	equal(mob.Escape(Vector3.new(40, 0, 0), field, size, zones), nil)
	local overlap = {
		{ Position = Vector3.new(0, 0, 0), Radius = 20 },
		{ Position = Vector3.new(-10, 0, 0), Radius = 20 },
	}
	local second = mob.Escape(start, field, size, overlap)
	truthy(second)
	truthy((second - overlap[1].Position).Magnitude > 24)
	truthy((second - overlap[2].Position).Magnitude > 24)
	equal(mob.Escape(start, field, Vector3.new(0, 0, 0), zones), nil)
end)

test("mob avoidance: task tracks targets, preserves context and escapes danger", function()
	local state = {
		FieldName = "Field",
		FieldPosition = Vector3.new(0, 0, 0),
		FieldSize = Vector3.new(100, 0, 100),
		Root = { Position = Vector3.new(0, 0, 0) },
		Character = { Name = "Player" },
	}
	local player = { Name = "Player", Character = state.Character }
	local config = { avoid_mobs = true }
	local items = { Mob = {} }
	local enabled, changes, moves = {}, {}, {}
	local callback
	local mob = load("src/features/mob_avoidance.luau")
	load("src/tasks/farm/avoid/8.mobs.luau", {
		["@s/core/manager"] = {
			Add = function(name, fn, fallback, skips)
				equal(name, "avoidmobs")
				equal(fallback, true)
				equal(skips[1], "IgnoreField")
				callback = fn
			end,
			Cancel = function(name, value, _, _, set)
				if set then
					enabled[name] = value or nil
				end
			end,
		},
		["@s/core/config"] = {
			State = config,
			OnChange = function(name, fn)
				changes[name] = fn
			end,
		},
		["@s/state"] = state,
		["@s/listeners/state"] = { Items = items },
		["@s/movement/field"] = {
			Find = function(pos)
				return if math.abs(pos.X) < 60 then "Field" else "Other"
			end,
		},
		["@s/services"] = { LocalPlayer = player },
		["@s/features/mob_avoidance"] = mob,
		["@s/movement"] = {
			FarmParticle = function(target, range)
				table.insert(moves, { target, range })
				return true
			end,
		},
	})

	local function instance(class, props)
		local value = props or {}
		value.ClassName = class
		value.IsA = function(_, name)
			return name == class
		end
		value.FindFirstChild = function(self, name)
			return self.Children and self.Children[name]
		end
		return value
	end

	local target = instance("ObjectValue", { Value = { Name = "Other" } })
	local root = instance("BasePart", { Position = Vector3.new(40, 0, 0) })
	local finished = instance("BoolValue", { Value = false })
	local humanoid = instance("Humanoid", { Health = 10 })
	local model = instance("Model", {
		Name = "Ladybug (Lvl 1)",
		Parent = {},
		Children = {
			Target = target,
			HumanoidRootPart = root,
			Finished = finished,
			Humanoid = humanoid,
			Config = instance(
				"Configuration",
				{ Children = { AttackRadius = instance("NumberValue", { Value = 10 }) } }
			),
		},
	})
	items.Mob[model] = true
	local context = {}
	equal(callback(context), true)
	equal(context.Avoid, nil)
	target.Value = player
	equal(callback(context), true)
	equal(context.Avoid[root], 20)
	equal(context.IgnoreConvert, nil)
	equal(#moves, 0)

	root.Position = Vector3.new(5, 0, 0)
	equal(callback({}), true)
	equal(#moves, 1)
	equal(moves[1][2], 3)
	truthy((moves[1][1] - root.Position).Magnitude > 24)

	finished.Value = true
	context = {}
	callback(context)
	equal(context.Avoid, nil)
	finished.Value = false
	humanoid.Health = 0
	callback(context)
	equal(context.Avoid, nil)
	humanoid.Health = 10
	root.Position = Vector3.new(80, 0, 0)
	callback(context)
	equal(context.Avoid, nil)

	config.avoid_mobs = false
	changes.avoid_mobs(false)
	equal(enabled.avoidmobs, nil)
	callback(context)
	equal(context.Avoid, nil)
end)

test("mob avoidance: listener reacts to retargeting and disconnects removed mobs", function()
	local character = { Name = "Player" }
	local player = { Name = "Player", Character = character }
	local config = { avoid_mobs = true }
	local state = { Active = true, Character = character, Context = {}, Task2 = { Name = "flower", Priority = 20 } }
	local items = { Mob = {}, Aphid = {}, StickBug = {}, Snowbear = {}, WindyMob = {}, Commando = {} }
	local cancel_count
	local function event()
		local callback
		return {
			Connect = function(_, fn)
				callback = fn
				return {
					Disconnect = function()
						callback = nil
					end,
				}
			end,
			Fire = function(...)
				if callback then
					callback(...)
				end
			end,
		}
	end
	local children = event()
	local departures = event()
	local target_event = event()
	local target = {
		Value = nil,
		IsA = function(_, name)
			return name == "ObjectValue"
		end,
		Changed = target_event,
	}
	local model = {
		Name = "Ladybug (Lvl 1)",
		Parent = {},
		IsA = function(_, name)
			return name == "Model"
		end,
		FindFirstChild = function(_, name)
			return if name == "Target" then target else nil
		end,
		WaitForChild = function(_, name)
			return if name == "Target" then target else nil
		end,
	}
	local mob = load("src/features/mob_avoidance.luau")
	load("src/listeners/events/monsters.luau", {
		["@s/core/config"] = { State = config },
		["@s/listeners/state"] = { Items = items },
		["@s/state"] = state,
		["@s/core/manager"] = {
			EnabledTasks = {},
			Cancel = function(name, value, current, key, set)
				equal(name, "avoidmobs")
				equal(value, true)
				equal(current.Name, "flower")
				equal(key, "Cancelled2")
				equal(set, true)
				cancel_count = (cancel_count or 0) + 1
			end,
		},
		["@s/services"] = { LocalPlayer = player },
		["@s/core/listeners"] = { Add = function() end },
		["@s/movement/field"] = { Find = function() end },
		["@s/features/mob_avoidance"] = mob,
	}, {
		workspace = {
			Monsters = {
				ChildAdded = children,
				ChildRemoved = departures,
				GetChildren = function()
					return {}
				end,
			},
		},
		task = {
			spawn = function(fn, ...)
				fn(...)
			end,
		},
	})
	children.Fire(model)
	equal(items.Mob[model], true)
	target.Value = player
	target_event.Fire()
	equal(cancel_count, 1)
	state.Task2 = { Name = "avoidmobs", Priority = 8 }
	target.Value = nil
	target_event.Fire()
	target.Value = player
	target_event.Fire()
	equal(cancel_count, 1)
	departures.Fire(model)
	equal(items.Mob[model], nil)
	target_event.Fire()
	equal(cancel_count, 1)
end)

test("stickers: stacker skips placed/duplicate types and discard only selected unplaced", function()
	local config = { stacker_stickers = { A = true }, stacker_tickets = true, discard_stickers = { B = true } }
	local data = { Eggs = { Ticket = 25 }, Stickers = { Book = {} } }
	local files = {}
	local function sticker(name, placed)
		return {
			GetTypeName = function()
				return name
			end,
			IsPlaced = function()
				return placed
			end,
		}
	end
	local placed = sticker("A", true)
	local unplaced = sticker("A", false)
	local discard = sticker("B", false)
	data.Stickers.Book = { placed, discard }
	local animating, cooldown = false, true
	local stickers = load("src/features/stickers.luau", {
		["@s/core/config"] = { State = config },
		["@s/remotes"] = {
			StickerTypes = {
				A = { CosmeticType = "Sticker", StackBuffDesc = "Buff" },
				B = { CosmeticType = "Sticker" },
			},
			StickerStack = {
				IsOffCooldown = function()
					return cooldown
				end,
				GetDonatableStickerFiles = function()
					return files
				end,
			},
			StickerStackMachine = {
				IsAnimating = function()
					return animating
				end,
			},
			StickerFile = {
				FromData = function(raw)
					return raw
				end,
			},
		},
	})
	files = { placed }
	equal(stickers.StackChoice(data), "Tickets")
	files = { placed, unplaced }
	equal(stickers.StackChoice(data), unplaced)
	cooldown = false
	equal(stickers.StackChoice(data), nil)
	cooldown = true
	animating = true
	equal(stickers.StackChoice(data), nil)
	animating = false
	config.stacker_tickets = false
	files = { placed }
	equal(stickers.StackChoice(data), nil)
	equal(stickers.DiscardChoice(data), discard)
	config.discard_stickers.B = false
	equal(stickers.DiscardChoice(data), nil)
end)

test("stickers: scheduler moves to stacker and sends selected discard without a UI", function()
	local config = { stacker = true, stacker_discard = true }
	local manager = { EnabledTasks = {} }
	manager.Add = function(_, fn)
		manager.fn = fn
	end
	manager.Cancel = function(name, value, _, _, set)
		if set then
			manager.EnabledTasks[name] = value or nil
		end
	end
	local calls = {}
	local choice = { name = "A" }
	local discard = { name = "B" }
	local toy = {
		FindFirstChild = function()
			return {
				IsA = function()
					return true
				end,
				Position = Vector3.zero,
			}
		end,
	}
	load("src/tasks/main/24.stickers.luau", {
		["@s/core/manager"] = manager,
		["@s/core/config"] = { State = config, OnChange = function() end },
		["@s/state"] = { Context = {} },
		["@s/movement"] = {
			Move = function(_, name)
				table.insert(calls, name)
				return true
			end,
		},
		["@s/features/stickers"] = {
			StackChoice = function()
				return choice
			end,
			DiscardChoice = function()
				return discard
			end,
		},
		["@s/remotes"] = {
			Cache = function()
				return {}
			end,
			StickerStackMachine = {
				InitListeners = function()
					table.insert(calls, "listeners")
				end,
			},
			Event = {
				StickerStackActivate = function(item)
					table.insert(calls, item)
				end,
				StickerDiscard = function(item, flag)
					table.insert(calls, item)
					equal(flag, false)
				end,
			},
		},
	}, {
		os = {
			clock = function()
				return 0
			end,
		},
		workspace = { Toys = {
			FindFirstChild = function()
				return toy
			end,
		} },
	})
	equal(manager.EnabledTasks.stickers, true)
	equal(manager.fn({}), true)
	equal(calls[1], "Sticker Stack")
	equal(calls[2], "listeners")
	equal(calls[3], choice)
	equal(calls[4], discard)
	equal(manager.fn({}), true)
	equal(#calls, 4)
end)

test("planters: definitions, field rotation, smoking and harvest thresholds", function()
	local planters = load("src/features/planters.luau")
	equal(planters.InventoryKey("Red Clay Planter"), "Red ClayPlanter")
	equal(planters.InventoryKey("Heat-Treated Planter"), "Heat-TreatedPlanter")
	equal(planters.InventoryKey("The Planter Of Plenty"), "PlentyPlanter")
	equal(planters.DisplayName("Plastic"), "Plastic Planter")
	equal(planters.Definition("Plastic Planter").Reusable, true)
	equal(planters.Definition("Paper Planter").Reusable, false)
	local config = {
		planters_manual_planter1_planter = "Plastic Planter",
		planters_manual_planter1_field1 = "A",
		planters_manual_planter1_field2 = "A",
		planters_manual_planter1_field3 = "Locked",
		planters_manual_planter1_field4 = "B",
		planters_manual_planter1_harvest = true,
		planters_manual_planter1_plant = true,
		planters_manual_planter1_harvest_at = 75,
		planters_manual_planter1_harvest_after_time = true,
		planters_manual_planter1_time_to_harvest = 2,
	}
	local slots = planters.Manual(config, { A = true, B = true })
	equal(#slots, 3)
	equal(slots[1].Fields[1], "A")
	equal(slots[1].Fields[2], "B")
	equal(#slots[1].Fields, 2)
	equal(planters.ChooseField(slots[1].Fields, {}, "A"), "B")
	equal(planters.ChooseField(slots[1].Fields, { A = true, B = true }, "A"), "B")
	local planter = { ActorID = 1, Active = true, Type = "Plastic", GrowthPercent = 0.74, Pos = Vector3.zero }
	equal(planters.Ready(planter, slots[1], 0), false)
	planter.GrowthPercent = 0.75
	equal(planters.Ready(planter, slots[1], 0), true)
	planter.GrowthPercent = 0.1
	equal(planters.Ready(planter, slots[1], 7200), true)
	planter.Puffshroom = true
	config.planters_manual_planter1_ignore_smoking = true
	local smoking_slot = planters.Manual(config, { A = true, B = true })[1]
	equal(planters.Ready(planter, smoking_slot, 7200), false)
	planter.Active = nil
	equal(planters.Active(planter), false)
end)

test("planters: cycles, nectar priorities and farm-field selection", function()
	local planters = load("src/features/planters.luau")
	local config = {
		planters_enabled = true,
		planters_method = "Nectar",
		planters_nectar_preset = "Custom",
		planters_nectar_comforting = true,
		planters_nectar_comforting_p = 2,
		planters_nectar_comforting_min = 16,
		planters_nectar_motivating = true,
		planters_nectar_motivating_p = 1,
		planters_nectar_motivating_min = 12,
		planters_nectar_allowed_planters = { ["Plastic Planter"] = true },
		planters_nectar_farm_field = true,
		planters_cycles_cycle2_planter1 = "Paper Planter",
		planters_cycles_cycle2_field1 = "A",
		planters_cycles_cycle3_planter1 = "Ticket Planter",
		planters_cycles_cycle3_field1 = "Locked",
	}
	local choices = planters.NectarChoices(config, { Comforting = 17 * 3600, Motivating = 5 * 3600 })
	equal(#choices, 1)
	equal(choices[1].Name, "Motivating")
	choices = planters.NectarChoices(config, {})
	equal(choices[1].Name, "Motivating")
	equal(choices[2].Name, "Comforting")
	config.planters_nectar_comforting = false
	config.planters_nectar_motivating = false
	config.planters_nectar_preset = "Red"
	choices = planters.NectarChoices(config, {})
	equal(choices[1].Name, "Invigorating")
	equal(choices[2].Name, "Satisfying")
	equal(planters.NectarFields("Motivating")[1], "Mushroom Field")
	equal(planters.Allowed(config, "Plastic"), true)
	equal(planters.Allowed(config, "Paper Planter"), false)
	local cycles = planters.Cycles(config, { A = true })
	equal(#cycles, 1)
	equal(cycles[1], 2)
	local active = { { ActorID = 1, Active = true, Type = "Plastic", Field = "A" } }
	equal(planters.FarmField(config, active, function() end, { A = true }), "A")
	config.planters_nectar_farm_field = false
	equal(planters.FarmField(config, active, function() end, { A = true }), nil)
end)

test("planters: manual task plants, harvests and rotates fields", function()
	local planters = load("src/features/planters.luau")
	local config = {
		planters_enabled = true,
		planters_method = "Manual",
		planters_manual_planter1_planter = "Plastic Planter",
		planters_manual_planter1_field1 = "A",
		planters_manual_planter1_field2 = "B",
		planters_manual_planter1_plant = true,
		planters_manual_planter1_harvest = true,
		planters_manual_planter1_harvest_at_percentage = true,
		planters_manual_planter1_harvest_at = 100,
	}
	local active = {}
	local calls, timers = {}, {}
	local state = { Root = { Position = Vector3.zero }, Context = {}, Task1 = nil }
	local manager = { EnabledTasks = {} }
	manager.Add = function(_, fn)
		manager.fn = fn
	end
	manager.Cancel = function(name, value, _, _, set)
		if set then
			manager.EnabledTasks[name] = value or nil
		end
	end
	local fields = {
		A = { Position = Vector3.new(0, 0, 0), Size = Vector3.new(100, 0, 100) },
		B = { Position = Vector3.new(100, 0, 0), Size = Vector3.new(100, 0, 100) },
	}
	for _, field in fields do
		field.IsA = function(_, name)
			return name == "BasePart"
		end
	end
	local remotes = {
		GetPlanters = function()
			return active
		end,
		Cache = function()
			return { Eggs = { PlasticPlanter = 1 } }
		end,
		PlanterTypes = {
			Get = function()
				return { Reusable = true }
			end,
		},
		StatTools = {
			CheckIfRoboBearChallengeRoundIsRunning = function()
				return false
			end,
		},
		Event = {
			PlayerActivesCommand = function(data)
				table.insert(calls, { "plant", data.Name })
				local field = if state.Root.Position.X < 50 then "A" else "B"
				table.insert(active, {
					ActorID = #active + 1,
					Active = true,
					Type = "Plastic",
					Field = field,
					Pos = state.Root.Position,
					GrowthPercent = 0,
				})
			end,
			PlanterModelCollect = function(id)
				table.insert(calls, { "harvest", id })
				for _, planter in active do
					if planter.ActorID == id then
						planter.Active = false
					end
				end
			end,
		},
	}
	load("src/tasks/main/25.planters.luau", {
		["@s/core/manager"] = manager,
		["@s/core/config"] = {
			State = config,
			Values = config,
			OnChange = function() end,
			GetUpdateEvent = function(key)
				return function(value)
					timers[key] = value
				end
			end,
		},
		["@s/state"] = state,
		["@s/movement/field"] = {
			FieldNames = { A = true, B = true },
			Find = function(pos)
				return if pos.X < 50 then "A" else "B"
			end,
		},
		["@s/movement"] = {
			Move = function(pos)
				state.Root.Position = pos
				return true
			end,
			FarmParticle = function(pos)
				state.Root.Position = pos
				return true
			end,
		},
		["@s/features/planters"] = planters,
		["@s/features/planter_rewards"] = load("src/features/planter_rewards.luau"),
		["@s/features/planter_rewards_store"] = { Observe = function() end, Finish = function() end },
		["@s/remotes"] = remotes,
		["@s/services"] = {
			WaitWhile = function(fn)
				return not fn()
			end,
		},
	}, {
		workspace = { FlowerZones = {
			FindFirstChild = function(_, name)
				return fields[name]
			end,
		} },
		os = {
			clock = function()
				return 0
			end,
		},
	})
	equal(manager.EnabledTasks.planters, true)
	equal(manager.fn(), true)
	equal(calls[1][1], "plant")
	equal(calls[1][2], "Plastic Planter")
	equal(active[1].Field, "A")
	truthy(timers.planter_timer1)
	active[1].GrowthPercent = 1
	active[1].Puffshroom = true
	config.planters_manual_planter1_ignore_smoking = true
	equal(manager.fn(), true)
	equal(#calls, 1)
	config.planters_manual_planter1_ignore_smoking = false
	equal(manager.fn(), true)
	equal(calls[2][1], "harvest")
	equal(calls[2][2], 1)
	equal(manager.fn(), true)
	equal(calls[3][1], "plant")
	equal(active[2].Field, "B")
end)

test("planter rewards: wax selection, estimates, chains and non-extending cooldowns", function()
	local rewards = load("src/features/planter_rewards.luau")
	local config = {
		planters_rewards_swirled = true,
		planters_rewards_swirled_p = { ["Tacky Planter"] = true },
		planters_rewards_caustic = true,
		planters_rewards_caustic_p = { ["Candy Planter"] = true, ["Pesticide Planter"] = true },
		planters_rewards_selected = { Stingers = true },
	}
	local state = rewards.New()
	local found = rewards.Candidates(config, state.Timers, 1000)
	equal(#found, 4)
	equal(rewards.Find("tacky_swirled").Cooldown, 30 * rewards.Day)
	equal(rewards.Find("candy_caustic").Cooldown, 36 * rewards.Day)
	equal(rewards.Find("pesticide_caustic").Chance, true)
	equal(rewards.DisplayName("Plenty"), "The Planter Of Plenty")
	equal(rewards.Matches("The Planter Of Plenty", "Plenty"), true)
	equal(rewards.Matches("Red Clay Planter", "Red Clay"), true)
	equal(rewards.Selected(config, rewards.Find("plastic_swirled")), false)
	equal(rewards.AvailableField(rewards.Find("pesticide_caustic"), { ["Bamboo Field"] = true }, {}), "Bamboo Field")
	equal(rewards.AvailableField(rewards.Find("pesticide_caustic"), {}, {}), nil)
	equal(rewards.Status(rewards.Find("tacky_swirled"), nil, 1000), "Ready / untracked")
	equal(rewards.Status(rewards.Find("pesticide_caustic"), nil, 1000), "Chance (no timer)")
	equal(state.Harvest("Tacky", "Pumpkin Patch", 0.99, 1000)[1], nil)
	equal(state.Harvest("Tacky", "Pumpkin Patch", 1, 1000)[1], "tacky_swirled")
	equal(state.Timers.tacky_swirled, 1000)
	equal(
		rewards.Remaining(rewards.Find("tacky_swirled"), state.Timers.tacky_swirled, 1000 + rewards.Day),
		29 * rewards.Day
	)
	equal(#state.Harvest("Tacky", "Pumpkin Patch", 1, 2000), 0)
	equal(state.Timers.tacky_swirled, 1000)
	equal(state.Mark("tacky_swirled", 2000), true)
	equal(state.Timers.tacky_swirled, 2000)
	equal(state.Reset("tacky_swirled"), true)
	equal(state.Timers.tacky_swirled, nil)
	local chain = rewards.Find("red_clay_stingers")
	equal(rewards.NextField(chain, {}), "Clover Field")
	state.Harvest("Red Clay", "Clover Field", 1, 1000)
	equal(rewards.NextField(chain, state.History("Red Clay")), "Spider Field")
	state.Harvest("Red Clay", "Spider Field", 1, 2000)
	equal(rewards.NextField(chain, state.History("Red Clay")), "Cactus Field")
	state.Harvest("Red Clay", "Cactus Field", 1, 3000)
	equal(state.Timers.red_clay_stingers, 3000)
	equal(rewards.NextField(chain, state.History("Red Clay")), "Clover Field")
	state.Harvest("Candy", "Stump Field", 1, 1000)
	state.Harvest("Candy", "Stump Field", 1, 2000)
	state.Harvest("Candy", "Stump Field", 1, 3000)
	equal(state.Timers.candy_glue, 3000)
	equal(rewards.Duration(2 * rewards.Day + 3600), "2d 1h")
	local copy = rewards.New()
	copy.Import({ Timers = { tacky_swirled = 123, invalid = 99 }, History = { tacky = { "Pumpkin Patch" } } })
	equal(copy.Timers.tacky_swirled, 123)
	equal(copy.Timers.invalid, nil)
	equal(copy.History("Tacky Planter")[1], "Pumpkin Patch")
end)

test("planter rewards: store persists by account and deduplicates events", function()
	local rewards = load("src/features/planter_rewards.luau")
	local files = {}
	local player = { UserId = 42 }
	local overrides = {
		isfolder = function()
			return true
		end,
		isfile = function(path)
			return files[path] ~= nil
		end,
		readfile = function(path)
			return files[path]
		end,
		writefile = function(path, value)
			files[path] = value
		end,
		workspace = {
			GetServerTimeNow = function()
				return 1000
			end,
		},
	}
	local function store()
		return load("src/features/planter_rewards_store.luau", {
			["@s/features/planter_rewards"] = rewards,
			["@s/services"] = {
				LocalPlayer = player,
				HttpService = {
					JSONEncode = function(_, value)
						return serde.encode("json", value)
					end,
					JSONDecode = function(_, value)
						return serde.decode("json", value)
					end,
				},
			},
		}, overrides)
	end
	local first = store()
	first.Observe(1, "Tacky", "Pumpkin Patch", 0.5)
	equal(first.Has(1), true)
	equal(#first.Finish(1, 999), 0)
	first.Observe(1, nil, nil, 1)
	equal(#first.Finish(1, 1000), 1)
	equal(#first.Finish(1, 1001), 0)
	equal(first.Timers().tacky_swirled, 1000)
	truthy(files["atlas/planter_rewards_42.json"])
	local second = store()
	equal(second.Timers().tacky_swirled, 1000)
	equal(second.History("Tacky")[1], "Pumpkin Patch")
	second.Reset("tacky_swirled")
	equal(second.Timers().tacky_swirled, nil)
	player.UserId = 43
	equal(second.Timers().tacky_swirled, nil)
	second.Mark("candy_caustic", 2000)
	truthy(files["atlas/planter_rewards_43.json"])
end)

test("planter rewards: listener tracks only own planters and survives missing cache data", function()
	local handlers = {}
	local calls = {}
	local player = {}
	local active = {}
	local known = {}
	local events = {}
	for _, name in { "PlanterModelLoad", "PlanterModelGrow", "PlanterModelCollectFinish", "PlanterModelUnload" } do
		events[name] =
			{ OnClientEvent = {
				Connect = function(_, fn)
					handlers[name] = fn
					return fn
				end,
			} }
	end
	load("src/listeners/events/planter_rewards.luau", {
		["@s/core/listeners"] = { Add = function() end },
		["@s/remotes"] = {
			Events = events,
			GetPlanters = function()
				return active
			end,
		},
		["@s/services"] = { LocalPlayer = player },
		["@s/movement/field"] = {
			Find = function()
				return "Pumpkin Patch"
			end,
		},
		["@s/features/planters"] = load("src/features/planters.luau"),
		["@s/features/planter_rewards_store"] = {
			Observe = function(id, kind, field, growth)
				if kind then
					known[id] = true
				end
				table.insert(calls, { "observe", id, kind, field, growth })
			end,
			Has = function(id)
				return known[id] == true
			end,
			Finish = function(id)
				table.insert(calls, { "finish", id })
			end,
			Unload = function(id)
				table.insert(calls, { "unload", id })
			end,
		},
	})
	handlers.PlanterModelLoad(1, {}, Vector3.zero, "Plastic", 1)
	handlers.PlanterModelGrow(2, 1)
	equal(#calls, 0)
	handlers.PlanterModelLoad(3, player, Vector3.zero, "Tacky", 0.5)
	handlers.PlanterModelGrow(3, 1)
	handlers.PlanterModelCollectFinish(3)
	handlers.PlanterModelUnload(3)
	equal(calls[1][3], "Tacky")
	equal(calls[1][4], "Pumpkin Patch")
	equal(calls[2][5], 1)
	equal(calls[3][1], "finish")
	equal(calls[4][1], "unload")
	active = { { ActorID = 4, Type = "Candy", Field = "Mountain Top Field", GrowthPercent = 1 } }
	handlers.PlanterModelCollectFinish(4)
	equal(calls[5][3], "Candy")
	equal(calls[6][1], "finish")
end)

test("planter rewards: scheduler plants and harvests independently of base auto planters", function()
	local rewards = load("src/features/planter_rewards.luau")
	local planters = load("src/features/planters.luau")
	local data = rewards.New()
	local config = {
		planters_enabled = false,
		planters_rewards_enabled = true,
		planters_rewards_swirled = true,
		planters_rewards_swirled_p = { ["Tacky Planter"] = true },
	}
	local active, calls, snapshots = {}, {}, {}
	local state = { Root = { Position = Vector3.zero }, Context = {}, Task1 = nil }
	local manager = { EnabledTasks = {} }
	manager.Add = function(_, fn)
		manager.fn = fn
	end
	manager.Cancel = function() end
	local fields = {
		["Pumpkin Patch"] = { Position = Vector3.zero, Size = Vector3.new(100, 0, 100) },
		["Bamboo Field"] = { Position = Vector3.new(100, 0, 0), Size = Vector3.new(100, 0, 100) },
	}
	for _, field in fields do
		field.IsA = function(_, name)
			return name == "BasePart"
		end
	end
	local remotes = {
		GetPlanters = function()
			return active
		end,
		Cache = function()
			return { Eggs = { TackyPlanter = 1 } }
		end,
		PlanterTypes = {
			Get = function()
				return { Reusable = true }
			end,
		},
		StatTools = {
			CheckIfRoboBearChallengeRoundIsRunning = function()
				return false
			end,
		},
		Event = {
			PlayerActivesCommand = function(value)
				local field = if state.Root.Position.X < 50 then "Pumpkin Patch" else "Bamboo Field"
				table.insert(calls, { "plant", value.Name, field })
				table.insert(active, {
					ActorID = #active + 1,
					Active = true,
					Type = "Tacky",
					Field = field,
					Pos = state.Root.Position,
					GrowthPercent = 0,
				})
			end,
			PlanterModelCollect = function(id)
				table.insert(calls, { "harvest", id })
				for _, planter in active do
					if planter.ActorID == id then
						planter.Active = false
					end
				end
			end,
		},
	}
	load("src/tasks/main/25.planters.luau", {
		["@s/core/manager"] = manager,
		["@s/core/config"] = {
			State = config,
			Values = config,
			OnChange = function() end,
			GetUpdateEvent = function() end,
		},
		["@s/state"] = state,
		["@s/movement/field"] = {
			FieldNames = { ["Pumpkin Patch"] = true, ["Bamboo Field"] = true },
			Find = function(pos)
				return if pos.X < 50 then "Pumpkin Patch" else "Bamboo Field"
			end,
		},
		["@s/movement"] = {
			Move = function(pos)
				state.Root.Position = pos
				return true
			end,
			FarmParticle = function(pos)
				state.Root.Position = pos
				return true
			end,
		},
		["@s/features/planters"] = planters,
		["@s/features/planter_rewards"] = rewards,
		["@s/features/planter_rewards_store"] = {
			Timers = function()
				return data.Timers
			end,
			History = function(name)
				return data.History(name)
			end,
			Now = function()
				return 1000
			end,
			Observe = function(id, kind, field, growth)
				snapshots[id] = { kind, field, growth }
			end,
			Finish = function(id)
				local entry = snapshots[id]
				if entry then
					data.Harvest(entry[1], entry[2], entry[3], 1000)
				end
			end,
		},
		["@s/remotes"] = remotes,
		["@s/services"] = {
			WaitWhile = function(fn)
				return not fn()
			end,
		},
	}, {
		workspace = { FlowerZones = {
			FindFirstChild = function(_, name)
				return fields[name]
			end,
		} },
		os = {
			clock = function()
				return 0
			end,
		},
	})
	equal(manager.fn(), true)
	equal(calls[1][3], "Pumpkin Patch")
	active[1].GrowthPercent = 0.5
	equal(manager.fn(), true)
	equal(#calls, 1)
	active[1].GrowthPercent = 1
	equal(manager.fn(), true)
	equal(calls[2][1], "harvest")
	equal(data.Timers.tacky_swirled, 1000)
	equal(manager.fn(), true)
	equal(#calls, 2)
	config.planters_rewards_caustic = true
	config.planters_rewards_caustic_p = { ["Tacky Planter"] = true }
	equal(manager.fn(), true)
	equal(calls[3][3], "Bamboo Field")
end)

test("planter rewards: print action uses console when available and falls back to output", function()
	local rewards = load("src/features/planter_rewards.luau")
	local actions, output = {}, {}
	local state = {}
	load("src/ui_config_actions/5.planters.luau", {
		["@s/core/config"] = {
			OnChange = function(id, fn)
				actions[id] = fn
			end,
		},
		["@s/state"] = state,
		["@s/features/planter_rewards"] = rewards,
		["@s/features/planter_rewards_store"] = {
			Timers = function()
				return { tacky_swirled = 1000 }
			end,
			Now = function()
				return 1000
			end,
		},
	}, {
		print = function(value)
			table.insert(output, value)
		end,
	})
	actions.planters_rewards_print_timers()
	equal(#output, #rewards.List)
	truthy(string.find(output[11], "Ready in 30d", 1, true))
	state.Console = {
		Log = function(value)
			table.insert(output, value)
		end,
	}
	actions.planters_rewards_print_timers()
	equal(#output, #rewards.List * 2)
end)

test("amulets: stats, passives, keep-old and tier upgrades", function()
	local config = { star_amulet = true, amulet_kb = true, amulet_ant = true, amulet_cog = true }
	local constants = load("src/utils/constants/amulets.luau")
	local amulets = load("src/features/amulets.luau", {
		["@s/core/config"] = { Values = config },
		["@s/utils/constants/amulets"] = constants,
	})
	local old = { Type = "Supreme Star Amulet", Mods = {} }
	local reward = {
		Type = "Supreme Star Amulet",
		Category = "Amulet",
		Mods = {
			{ Type = "PollenBonus", Op = "Add", Value = 0.2 },
			{ Type = "PollenBonus", Op = "Add", Value = 0.4, Params = { Color = "Blue" } },
			{ Type = "BaseProductionRate", Op = "Mul", Value = 1.25 },
			{ Type = "PlayerAbility", Op = "Add", Value = 1, Params = { Ability = "Pop Star" } },
			{ Type = "PlayerAbility", Op = "Add", Value = 1, Params = { Ability = "Star Saw" } },
		},
	}
	equal(amulets.StatValue(reward, "Pollen"), 20)
	equal(amulets.StatValue(reward, "Blue Pollen"), 40)
	equal(amulets.StatValue(reward, "Red Pollen"), nil)
	equal(amulets.StatValue(reward, "Convert Rate"), 25)
	equal(amulets.Passives(reward)["Pop Star"], true)
	equal(amulets.Decision(reward, old), false)
	config.amulet_star_stats = { ["Blue Pollen"] = true }
	config.amulet_star_min = 35
	equal(amulets.Decision(reward, old), true)
	config.amulet_star_min = 45
	equal(amulets.Decision(reward, old), false)
	equal(amulets.Decision(reward, nil), false)
	config.amulet_star_stats = {}
	config.amulet_star_passives = { ["Pop Star"] = true, ["Star Saw"] = true }
	config.amulet_star_all = true
	equal(amulets.Decision(reward, old), true)
	config.amulet_star_passives["Gummy Star"] = true
	equal(amulets.Decision(reward, old), false)
	config.amulet_star_all = false
	config.star_amulet_double = true
	equal(amulets.Decision(reward, old), true)
	local single = { Type = reward.Type, Mods = { reward.Mods[4] } }
	equal(amulets.Decision(single, old), false)
	config.star_amulet_double = false
	config.amulet_star_passives = {}
	equal(amulets.Decision(reward, { Type = "Diamond Star Amulet", Mods = {} }), true)
	config.star_amulet = false
	equal(amulets.Decision(reward, old), nil)
	config.amulet_kb_old = true
	local king = { Type = "King Beetle Amulet", Mods = {} }
	equal(amulets.Decision(king, king), false)
	config.amulet_kb_old = false
	equal(amulets.Decision(king, nil), true)
	config.amulet_ant_stats = { ["Bee Attack"] = true }
	config.amulet_ant_stat_bee_attack = 2
	local ant = { Type = "Gold Ant Amulet", Mods = { { Type = "BeeAttack", Op = "Add", Value = 2 } } }
	equal(amulets.Decision(ant, ant), true)
	config.amulet_ant_stat_bee_attack = 3
	equal(amulets.Decision(ant, ant), false)
	local group, offered, decision = amulets.Offer({ { Category = "Honey" }, reward }, { Star = old })
	equal(group.Key, "star")
	equal(offered, reward)
	equal(decision, nil)
end)

test("amulets: generator selection and double-passive cost", function()
	local constants = load("src/utils/constants/amulets.luau")
	local config = {}
	local amulets = load("src/features/amulets.luau", {
		["@s/core/config"] = { Values = config },
		["@s/utils/constants/amulets"] = constants,
	})
	local generators = {
		{ Name = "Bronze", Type = "Bronze Star Amulet", Gifted = 5, Cost = 10 },
		{ Name = "Diamond", Type = "Diamond Star Amulet", Gifted = 25, Cost = 100 },
		{ Name = "Supreme", Type = "Supreme Star Amulet", Gifted = 40, Cost = 1000 },
	}
	equal(amulets.ChooseGenerator(generators, 4, 1000, false), nil)
	equal(amulets.ChooseGenerator(generators, 25, 1000, false).Name, "Diamond")
	equal(amulets.ChooseGenerator(generators, 40, 999, false), nil)
	equal(amulets.ChooseGenerator(generators, 40, 1000, false).Name, "Supreme")
	equal(amulets.ChooseGenerator(generators, 25, 1000000000000, true), nil)
	equal(amulets.ChooseGenerator(generators, 40, 490000000999, true), nil)
	equal(amulets.ChooseGenerator(generators, 40, 490000001000, true).Name, "Supreme")
	equal(amulets.Rolls(generators[3], 980000002000, true), 2)
	config.amulet_star_passives = { ["Pop Star"] = true }
	equal(amulets.Possible(generators[2]), false)
	equal(amulets.Possible(generators[3]), true)
	config.amulet_star_passives = {}
	config.amulet_star_stats = { Pollen = true, ["White Pollen"] = true, ["Red Pollen"] = true }
	equal(amulets.Possible(generators[1]), false)
	equal(amulets.Possible(generators[2]), true)
	amulets.MarkRoll(10)
	equal(amulets.Pending(11), true)
	equal(amulets.Pending(30), false)
	amulets.ClearRoll()
	equal(amulets.Pending(11), false)
end)

test("amulets: star scheduler moves, rolls once and respects existing amulets", function()
	local config = { star_amulet = true, star_amulet_double = true, cannon = true }
	local constants = load("src/utils/constants/amulets.luau")
	local amulets = load("src/features/amulets.luau", {
		["@s/core/config"] = { Values = config },
		["@s/utils/constants/amulets"] = constants,
	})
	local data = { Honey = 1000000000000, ToyTimes = {}, Amulets = {} }
	local calls = {}
	local refreshes = 0
	local now = 0
	local manager = { EnabledTasks = {} }
	manager.Add = function(_, fn)
		manager.fn = fn
	end
	manager.Cancel = function(name, value, _, _, set)
		if set then
			manager.EnabledTasks[name] = value or nil
		end
	end
	local toy = { Name = "Supreme Star Amulet Generator" }
	local children = {
		CostAmount = {
			Value = 10000000000,
			IsA = function(_, kind)
				return kind == "IntValue"
			end,
		},
		GiftedReq = {
			Value = 40,
			IsA = function(_, kind)
				return kind == "IntValue"
			end,
		},
		Cooldown = {
			Value = 10,
			IsA = function(_, kind)
				return kind == "NumberValue"
			end,
		},
		Platform = {
			Position = Vector3.new(5, 0, 0),
			IsA = function(_, kind)
				return kind == "BasePart"
			end,
		},
	}
	toy.FindFirstChild = function(_, name)
		return children[name]
	end
	local actions = {}
	load("src/tasks/main/26.amulets.luau", {
		["@s/core/manager"] = manager,
		["@s/core/config"] = {
			State = config,
			OnChange = function(key, fn)
				actions[key] = fn
			end,
			Subscribe = function() end,
			RunAction = function(key)
				if key == "star_amulet_refresh" then
					refreshes += 1
				end
			end,
		},
		["@s/state"] = { Task1 = nil },
		["@s/services"] = { LocalPlayer = { CoreStats = { Honey = { Value = 0 } } } },
		["@s/movement"] = {
			Move = function(_, name)
				table.insert(calls, name)
				return true
			end,
		},
		["@s/remotes"] = {
			Cache = function()
				return data
			end,
			StatTools = {
				GetDiscoveredGiftedTypesCount = function()
					return 40
				end,
			},
			Button = function(_, text, _, instance)
				if text then
					return "Spend", nil
				end
				table.insert(calls, instance.Name)
				data.ToyTimes[instance.Name] = now
			end,
		},
		["@s/features/amulets"] = amulets,
	}, {
		workspace = {
			Toys = {
				FindFirstChild = function(_, name)
					return if name == toy.Name then toy else nil
				end,
			},
			GetServerTimeNow = function()
				return now
			end,
		},
		os = {
			clock = function()
				return now
			end,
		},
	})
	equal(manager.EnabledTasks.amulets, true)
	equal(refreshes, 1)
	equal(manager.fn({}), true)
	equal(calls[1], toy.Name)
	equal(calls[2], toy.Name)
	equal(amulets.Pending(now), true)
	equal(manager.fn({}), true)
	equal(#calls, 2)
	amulets.ClearRoll()
	now = 6
	equal(manager.fn({}), true)
	equal(#calls, 2)
	now = 11
	equal(manager.fn({}), true)
	equal(#calls, 4)
	amulets.ClearRoll()
	data.Amulets.Star = { Type = "Supreme Star Amulet", Mods = {} }
	config.star_amulet_double = false
	actions.star_amulet_double()
	now = 25
	equal(manager.fn({}), true)
	equal(#calls, 4)
	config.star_amulet = false
	actions.star_amulet()
	equal(manager.EnabledTasks.amulets, nil)
end)

test("amulets: reward listener sends decisions and answers only the star prompt", function()
	local config = { star_amulet = true, star_amulet_double = true, amulet_star_passives = { ["Pop Star"] = true } }
	local constants = load("src/utils/constants/amulets.luau")
	local amulets = load("src/features/amulets.luau", {
		["@s/core/config"] = { Values = config },
		["@s/utils/constants/amulets"] = constants,
	})
	local calls = {}
	local listeners = {}
	local offer_fn, prompt_fn
	local now = 0
	local question = {
		Visible = false,
		Box = { TextBox = { Text = "" }, YesButton = { MouseButton1Click = {} }, NoButton = { MouseButton1Click = {} } },
	}
	question.GetPropertyChangedSignal = function()
		return {
			Connect = function(_, fn)
				prompt_fn = fn
				return true
			end,
		}
	end
	local reward = {
		Category = "Amulet",
		Type = "Supreme Star Amulet",
		Description = "match",
		Mods = {
			{ Type = "PlayerAbility", Params = { Ability = "Pop Star" } },
			{ Type = "PlayerAbility", Params = { Ability = "Star Saw" } },
		},
	}
	local old = { Star = { Type = "Supreme Star Amulet", Mods = {} } }
	load("src/listeners/events/amulets.luau", {
		["@s/core/config"] = {
			State = config,
			Set = function(key, value)
				config[key] = value
				table.insert(calls, key)
			end,
			RunAction = function(key)
				table.insert(calls, key)
			end,
		},
		["@s/core/listeners"] = {
			Add = function(name, connection)
				listeners[name] = connection
			end,
		},
		["@s/remotes"] = {
			Cache = function()
				return { Amulets = old }
			end,
			Amulets = {
				ModsDescription = function(item)
					return item.Description
				end,
			},
			Event = {
				ClientAcceptAmulet = function(group, kind, description)
					table.insert(calls, { "accept", group, kind, description })
				end,
				ClientRejectAmulet = function(group, kind)
					table.insert(calls, { "reject", group, kind })
				end,
			},
			Events = {
				ServerOfferReward = {
					OnClientEvent = {
						Connect = function(_, fn)
							offer_fn = fn
							return true
						end,
					},
				},
			},
			RewardsPopUp = {
				Close = function()
					table.insert(calls, "close")
				end,
			},
			SecureCall = function(fn)
				fn()
			end,
		},
		["@s/features/amulets"] = amulets,
		["@s/services"] = {
			LocalPlayer = { PlayerGui = { ScreenGui = { QuestionBox = question } } },
			ReplicatedStorage = { Gui = { QuestionBox = {} } },
		},
	}, {
		os = {
			clock = function()
				return now
			end,
		},
		task = {
			delay = function(_, fn)
				fn()
			end,
		},
		getconnections = function(button)
			return {
				{
					Function = function()
						table.insert(calls, if button == question.Box.YesButton.MouseButton1Click then "yes" else "no")
					end,
				},
			}
		end,
	})
	truthy(offer_fn)
	truthy(prompt_fn)
	equal(listeners.amulets_offer, true)
	equal(listeners.amulets_prompt, true)
	offer_fn({ { Category = "Honey" } }, old)
	equal(#calls, 0)
	offer_fn({ reward }, old)
	equal(calls[1][1], "accept")
	equal(calls[1][2], "Star")
	equal(calls[1][4], "match")
	equal(calls[2], "star_amulet")
	equal(calls[3], "star_amulet_refresh")
	equal(calls[4], "close")
	config.star_amulet = true
	now = 3
	local reject = { Category = "Amulet", Type = reward.Type, Description = "reject", Mods = {} }
	offer_fn({ reject }, old)
	equal(calls[5][1], "reject")
	equal(calls[5][2], "Star")
	amulets.MarkRoll(now)
	question.Visible = true
	question.Box.TextBox.Text = "Spend 500 billion honey to guarantee 2 passive abilities?"
	prompt_fn()
	equal(calls[#calls], "yes")
	config.star_amulet_double = false
	prompt_fn()
	equal(calls[#calls], "no")
end)

test("rbc: drive bundle costs, requirements and purchase counts", function()
	local rbc = load("src/features/rbc.luau")
	local data = {
		Honey = 10000000,
		Eggs = { Cog = 100, RedDrive = 5, WhiteDrive = 5, BlueDrive = 5 },
		Totals = { Bundles = { RBWDrive = 2 } },
		RoboChallenges = { HighestRound = 15 },
	}
	equal(rbc.DriveBundle("Red"), "Robo Bear Red Drive")
	equal(rbc.DriveBundle("Unknown"), nil)
	local honey, cogs = rbc.DriveCost("White", 2)
	equal(honey, 2250000)
	equal(cogs, 50)
	honey, cogs = rbc.DriveCost("Glitched", 0)
	equal(honey, 1000000)
	equal(cogs, 100)
	equal(rbc.DriveCost("White", -1), nil)
	equal(rbc.DriveCost("White", 0 / 0), nil)
	equal(rbc.CanBuyDrive("White", data), false)
	data.Eggs.WhiteDrive = nil
	equal(rbc.CanBuyDrive("White", data), true)
	data.Honey = 2000000
	equal(rbc.CanBuyDrive("White", data), false)
	data.Honey = 10000000
	data.Eggs.Cog = 49
	equal(rbc.CanBuyDrive("White", data), false)
	data.Eggs.Cog = 100
	data.Eggs.WhiteDrive = 5
	equal(rbc.CanBuyDrive("Glitched", data), true)
	data.RoboChallenges.HighestRound = 14
	equal(rbc.CanBuyDrive("Glitched", data), false)
	data.RoboChallenges.HighestRound = 15
	data.Eggs.BlueDrive = 4
	equal(rbc.CanBuyDrive("Glitched", data), false)
	data.Eggs.BlueDrive = 5
	data.Eggs.GlitchedDrive = 1
	equal(rbc.CanBuyDrive("Glitched", data), false)
end)

test("rbc: scheduler buys between rounds, continues, finishes and closes the reward prompt", function()
	local rbc = load("src/features/rbc.luau")
	local config = {
		rbc_enabled = true,
		rbc_preset = "Red",
		rbc_buy_drives = { White = true },
		rbc_quit_at_round = false,
		rbc_disable_at_round_min = 3,
	}
	local challenge = { Round = 3, RoundState = "Complete", ActiveQuest = { Tasks = {} } }
	local data = {
		Honey = 1000000,
		Eggs = { Cog = 100 },
		Quests = { Completed = { "Robo1" } },
		RoboChallenges = { ActiveChallenge = challenge },
	}
	local calls, moved, changes = {}, {}, {}
	local manager = {}
	local player = {}
	local npc = {
		Name = "Robo Bear",
		Platform = {
			Position = Vector3.new(1, 2, 3),
			IsA = function()
				return true
			end,
		},
	}
	npc.FindFirstChild = function(_, name)
		return if name == "Platform" then npc.Platform else nil
	end
	local now = 0
	manager.Add = function(_, fn)
		manager.fn = fn
	end
	manager.Cancel = function() end
	load("src/tasks/main/27.rbc.luau", {
		["@s/core/manager"] = manager,
		["@s/core/config"] = {
			State = config,
			Values = config,
			OnChange = function(name, fn)
				changes[name] = fn
			end,
			Set = function(name, value)
				config[name] = value
			end,
		},
		["@s/state"] = {},
		["@s/services"] = { LocalPlayer = player },
		["@s/features/rbc"] = rbc,
		["@s/movement"] = {
			Move = function(pos, name)
				table.insert(moved, name)
				return true
			end,
		},
		["@s/movement/field"] = {},
		["@s/movement/shops"] = { DigitalBeeShop = Vector3.zero },
		["@s/remotes"] = {
			Cache = function()
				return data
			end,
			Button = function(kind, text, _, target)
				table.insert(calls, { kind, text, target })
			end,
			CloseRBCPrompt = function()
				table.insert(calls, "close")
			end,
			IsPlayerFrozen = function()
				return false
			end,
			QuestProgress = function()
				return { { 1 } }
			end,
			Event = {
				ItemPackageEvent = function(action, pack)
					table.insert(calls, { action, pack })
					return true
				end,
				RoboBearClaimRewards = function()
					table.insert(calls, "claim")
				end,
				RoboBearRoundEnd = function(quit)
					table.insert(calls, { "end", quit })
				end,
			},
		},
	}, {
		os = {
			clock = function()
				return now
			end,
		},
		workspace = {
			GetServerTimeNow = function()
				return now
			end,
			NPCs = {
				FindFirstChild = function()
					return npc
				end,
			},
		},
	})
	equal(manager.fn({ Cancelled = false }), false)
	equal(calls[1][1], "Purchase")
	equal(calls[1][2].Type, "Robo Bear White Drive")
	equal(moved[1], "Robo Bear White Drive")
	data.Eggs.WhiteDrive = 1
	now = 4
	equal(manager.fn({ Cancelled = false }), false)
	equal(rbc.State.Starting, true)
	equal(rbc.State.Continue, true)
	equal(calls[2][1], "NPCs")
	now = 20
	rbc.State.Phase = "end"
	equal(manager.fn({ Cancelled = false }), true)
	equal(calls[3], "claim")
	equal(calls[4], "close")
	equal(rbc.State.Ended, true)
	rbc.Reset()
	changes.rbc_enabled(true)
	challenge.RoundState = "Running"
	challenge.ActiveQuest.Tasks = { { Type = "Collect Pollen" } }
	config.rbc_quit_at_round = true
	now = 30
	equal(manager.fn({ Cancelled = false }), false)
	equal(calls[5][1], "end")
	equal(calls[5][2], false)
	challenge.RoundState = "Complete"
	now = 34
	equal(manager.fn({ Cancelled = false }), false)
	equal(calls[6][1], "end")
	equal(calls[6][2], true)
end)

test("rbc: listener tracks options, round lifecycle and reward claiming", function()
	local rbc = load("src/features/rbc.luau")
	local handlers, added, disconnected = {}, {}, {}
	local events = {}
	for _, name in
		{
			"RoboBearQuestSelect",
			"RoboBearBeeSelect",
			"RoboBearUpgradeSelect",
			"RoboBearRoundStart",
			"RoboBearRoundEnd",
			"RoboBearChallengeEnd",
		}
	do
		events[name] =
			{ OnClientEvent = {
				Connect = function(_, fn)
					handlers[name] = fn
					return fn
				end,
			} }
	end
	local data = { RoboChallenges = { ActiveChallenge = { Round = 2, QuestRerolls = 1 } } }
	local state = { Context = {} }
	local toggle = load("src/listeners/events/rbc.luau", {
		["@s/core/config"] = { State = { rbc_enabled = true }, OnChange = function() end },
		["@s/core/listeners"] = {
			Add = function(name)
				table.insert(added, name)
			end,
			Disconnect = function(name)
				table.insert(disconnected, name)
			end,
		},
		["@s/state"] = state,
		["@s/features/rbc"] = rbc,
		["@s/remotes"] = {
			Events = events,
			Cache = function()
				return data
			end,
		},
	})
	handlers.RoboBearQuestSelect({ { Tasks = {} } }, 3)
	equal(rbc.State.Phase, "quest")
	equal(rbc.State.Rerolls, 2)
	handlers.RoboBearBeeSelect({ { 1, 2 } })
	equal(rbc.State.Phase, "bee")
	handlers.RoboBearUpgradeSelect({ { "Homepage", 5 } })
	equal(rbc.State.Phase, "upgrade")
	equal(data.RoboChallenges.ActiveChallenge.ActiveUpgradeOptions[1][1], "Homepage")
	handlers.RoboBearRoundStart({ ActiveChallenge = { Round = 3 } })
	equal(rbc.State.Phase, nil)
	equal(rbc.State.Round, 3)
	equal(state.Context.Cancelled, true)
	handlers.RoboBearRoundEnd({ ActiveChallenge = { Round = 3, RoundState = "Complete" } })
	equal(rbc.State.Phase, nil)
	handlers.RoboBearChallengeEnd({ HighestRound = 3 })
	equal(rbc.State.Phase, "end")
	equal(rbc.State.Ended, true)
	toggle(false)
	equal(#added, 6)
	equal(#disconnected, 6)
	equal(rbc.State.Phase, nil)
end)

test("quests: auto-accept honors NPC settings and phase/override eligibility", function()
	local config = {
		quest_blackbear = true,
		quest_blackbear2 = false,
		quest_motherbear = true,
		quest_claim = { ["Panda Bear"] = true },
	}
	local black_phase = 1
	local data = { Quests = { Active = {} } }
	local quests = load("src/features/quests.luau", {
		["@s/core/config"] = { State = config },
		["@s/movement/field"] = { FieldNames = {} },
		["@s/listeners/state"] = { Items = {} },
		["@s/remotes/secure_call"] = function(fn, _, ...)
			return fn(...)
		end,
		["@s/services"] = { ReplicatedStorage = { Quests = {}, Gui = { QuestMenu = { QuestMenuData = {} } } } },
		["@s/remotes"] = {
			Cache = function()
				return data
			end,
			QuestData = {
				Black = { Repeatable = false },
				Other = { Repeatable = false },
				Override = { Repeatable = false },
				Hidden = { Hidden = true, Repeatable = false },
			},
			NPCData = {
				["Black Bear"] = {
					Events = {
						{ Type = "Single Quest", Quest = "Black" },
						{ Type = "Repeat Quest", QuestPool = "Black Bear 2" },
					},
				},
				["Mother Bear"] = { Events = { { Type = "Single Quest", Quest = "Hidden" } } },
				["Panda Bear"] = { Events = { { Type = "Single Quest", Quest = "Other" } } },
			},
			NPCPhase = function(name)
				if name == "Black Bear" then
					return black_phase, "Start"
				elseif name == "Panda Bear" then
					return 1, "Start"
				end
				return 1, "Ongoing"
			end,
			NPCOverride = function(name)
				if name == "Mother Bear" then
					return { Type = "Single Quest", Quest = "Override" }, "Start"
				end
			end,
		},
	})
	local acceptable = quests.Acceptable(data)
	equal(#acceptable, 2)
	local names = {}
	for _, quest in acceptable do
		names[quest.Name] = true
	end
	equal(names.Black, true)
	equal(names.Override, true)
	equal(names.Other, nil)
	black_phase = 2
	equal(#quests.Acceptable(data), 1)
	config.quest_blackbear2 = true
	acceptable = quests.Acceptable(data)
	equal(#acceptable, 2)
	for _, quest in acceptable do
		if quest.Name == "Black Bear 2" then
			equal(quest.Pool, "Black Bear 2")
		end
	end
end)

test("webhook: categories, dedupe, stats, tests and disconnect ping", function()
	local config = {
		webhook = true,
		webhook_url = "  https://example.com/hook  ",
		webhook_items = true,
		webhook_console = true,
		webhook_disconnect = true,
		webhook_disconnect_id = "12345678901234567",
		webhook_graph_url = "  https://example.com/graph  ",
	}
	local requests, notifications = {}, {}
	local status = 204
	local now = 0
	local webhook = load("src/integrations/webhook.luau", {
		["@s/core/config"] = { State = config, Values = config },
		["@s/integrations"] = {
			GetUrl = function(name)
				return "https://example.com/" .. name
			end,
			Req = function(data)
				table.insert(requests, data)
				return "", status
			end,
		},
		["@s/services"] = {
			HttpService = {
				JSONEncode = function(_, data)
					return serde.encode("json", data)
				end,
			},
		},
		["@s/state"] = {
			Active = true,
			FieldName = "A",
			Notify = function(_, message)
				table.insert(notifications, message)
			end,
		},
		["@s/core/tasks"] = { Cancel = function() end, Add = function() end },
	}, { os = {
		clock = function()
			return now
		end,
	} })
	equal(webhook.Url(), "https://example.com/hook")
	webhook.Record("items", "A")
	webhook.Record("items", "A")
	webhook.Record("console", "B")
	webhook.Stat("Bugs", 2)
	webhook.Stat("Bugs", 0)
	equal(#webhook.Payload(false).embeds[1].fields, 4)
	equal(#webhook.Payload(true).embeds[1].fields, 0)
	equal(webhook.Send(true), true)
	equal(#webhook.Payload(false).embeds[1].fields, 4)
	equal(webhook.Send(), true)
	equal(#webhook.Payload(false).embeds[1].fields, 2)
	webhook.Disconnect()
	local payload = serde.decode("json", requests[3].Body)
	equal(payload.content, "<@12345678901234567>")
	equal(payload.allowed_mentions.users[1], "12345678901234567")
	equal(webhook.GraphTest(), true)
	equal(requests[4].Url, "https://example.com/graph")
	status = 500
	equal(webhook.Send(true), false)
	equal(notifications[#notifications], "Webhook test failed.")
end)

test("balloon pollen: parses visible amounts and ignores ambiguous text", function()
	local balloon = load("src/features/balloon_pollen.luau")
	equal(balloon.Parse("1.2K / 10K"), 1200)
	equal(balloon.Parse("Pollen: 2.5M"), 2500000)
	equal(balloon.Parse("1,234 Pollen"), 1234)
	equal(balloon.Parse("0 / 100"), 0)
	equal(balloon.Parse("50%"), nil)
	equal(balloon.Parse("1 hour"), nil)
	equal(balloon.Hive(0, 100), 0)
	equal(balloon.Hive(nil, 100), 100)
	equal(balloon.Same(100, 100, 3, 0), true)
	equal(balloon.Same(100, 100, 4, 0), false)
end)

test("webhook: explicitly balloon-tagged pollen is recorded without counting ordinary pollen", function()
	local handlers, records, stats = {}, {}, {}
	local events = {}
	for _, name in
		{
			"ServerItemPackEvent",
			"ServerQuestEvent",
			"ServerBuffEvent",
			"PlanterModelCollectFinish",
			"PlanterModelLoad",
		}
	do
		events[name] =
			{ OnClientEvent = {
				Connect = function(_, fn)
					handlers[name] = fn
					return fn
				end,
			} }
	end
	load("src/listeners/events/webhook.luau", {
		["@s/core/config"] = { State = { webhook = true } },
		["@s/features/balloon_pollen"] = load("src/features/balloon_pollen.luau"),
		["@s/core/listeners"] = { Add = function() end },
		["@s/integrations/webhook"] = {
			Record = function(category, message)
				table.insert(records, { category, message })
			end,
			Stat = function(name, amount)
				stats[name] = (stats[name] or 0) + amount
			end,
		},
		["@s/remotes"] = {
			Events = events,
			GetPlanters = function()
				return {}
			end,
		},
		["@s/features/planters"] = {
			DisplayName = function(name)
				return name
			end,
		},
		["@s/movement/field"] = {
			Find = function()
				return nil
			end,
		},
		["@s/services"] = { LocalPlayer = {} },
	})
	handlers.ServerItemPackEvent("Give", { C = "Pollen", A = 125, S = "Field Balloon" })
	handlers.ServerItemPackEvent("Give", { C = "Pollen", A = 50, S = "Flower" })
	handlers.ServerItemPackEvent("Give", { Category = "Pollen", Amount = 25, Tags = { "Balloon" } })
	handlers.ServerItemPackEvent("Give", { C = "Honey", A = 100, S = "Balloon" })
	equal(#records, 2)
	equal(records[1][1], "balloon")
	equal(records[1][2], "+125 Pollen (from Field Balloon)")
	equal(records[2][2], "+25 Pollen (from Balloon)")
	equal(stats["Balloon Pollen"], 150)
end)

test("webhook: field and hive pollen deltas are inferred without double-counting", function()
	local function event()
		local callbacks = {}
		return {
			Connect = function(_, fn)
				local connection = {}
				connection.Disconnect = function()
					callbacks[connection] = nil
				end
				callbacks[connection] = fn
				return connection
			end,
			Fire = function(_, ...)
				for _, fn in callbacks do
					fn(...)
				end
			end,
		}
	end
	local function node(name, class)
		local instance = { Name = name, Children = {}, Properties = {}, DescendantAdded = event() }
		instance.IsA = function(_, kind)
			return kind == class
		end
		instance.FindFirstChild = function(_, child)
			return instance.Children[child]
		end
		instance.GetChildren = function()
			local list = {}
			for _, child in instance.Children do
				table.insert(list, child)
			end
			return list
		end
		instance.GetPropertyChangedSignal = function(_, key)
			instance.Properties[key] = instance.Properties[key] or event()
			return instance.Properties[key]
		end
		instance.Add = function(_, child)
			instance.Children[child.Name] = child
			child.Parent = instance
			local current = instance
			while current do
				if current.DescendantAdded then
					current.DescendantAdded:Fire(child)
				end
				current = current.Parent
			end
		end
		instance.Set = function(_, key, value)
			instance[key] = value
			local signal = instance.Properties[key]
			if signal then
				signal:Fire()
			end
		end
		return instance
	end
	local now = 0
	local field = node("FieldBalloons", "Folder")
	field.ChildAdded = event()
	field.ChildRemoved = event()
	local root = node("Balloons", "Folder")
	root:Add(field)
	local workspace = node("Workspace", "Workspace")
	workspace:Add(root)
	local heartbeat = event()
	local cache = { HiveBalloon = { Pollen = 100, PollenReached = 400 } }
	local records, stats = {}, {}
	local events = {}
	for _, name in
		{
			"ServerItemPackEvent",
			"ServerQuestEvent",
			"ServerBuffEvent",
			"PlanterModelCollectFinish",
			"PlanterModelLoad",
		}
	do
		events[name] = { OnClientEvent = event() }
	end
	load("src/listeners/events/webhook.luau", {
		["@s/core/config"] = { State = { webhook = true } },
		["@s/features/balloon_pollen"] = load("src/features/balloon_pollen.luau"),
		["@s/core/listeners"] = { Add = function() end },
		["@s/integrations/webhook"] = {
			Record = function(category, message)
				table.insert(records, { category, message })
			end,
			Stat = function(name, amount)
				stats[name] = (stats[name] or 0) + amount
			end,
		},
		["@s/remotes"] = {
			Events = events,
			Cache = function()
				return cache
			end,
			GetPlanters = function()
				return {}
			end,
		},
		["@s/features/planters"] = {
			DisplayName = function(name)
				return name
			end,
		},
		["@s/movement/field"] = {
			Find = function()
				return nil
			end,
		},
		["@s/services"] = { LocalPlayer = { Name = "Own" }, RunService = { Heartbeat = heartbeat } },
	}, { workspace = workspace, os = {
		clock = function()
			return now
		end,
	} })
	local instance = node("Balloon1", "Model")
	local owner = node("PlayerName", "StringValue")
	owner.Value = "Other"
	instance:Add(owner)
	field:Add(instance)
	field.ChildAdded:Fire(instance)
	owner:Set("Value", "Own")
	local body = node("BalloonBody", "Part")
	local attach = node("GuiAttach", "Attachment")
	local gui = node("Gui", "BillboardGui")
	local bar = node("Bar", "Frame")
	local label = node("TextLabel", "TextLabel")
	label.Text = "0 / 1000"
	bar:Add(label)
	gui:Add(bar)
	attach:Add(gui)
	body:Add(attach)
	instance:Add(body)
	label:Set("Text", "100 / 1000")
	label:Set("Text", "150 / 1000")
	equal(stats["Balloon Pollen"], 150)
	events.ServerItemPackEvent.OnClientEvent:Fire("Give", { C = "Pollen", A = 25, S = "Balloon" })
	label:Set("Text", "175 / 1000")
	equal(stats["Balloon Pollen"], 175)
	now = 4
	label:Set("Text", "200 / 1000")
	now = 5
	label:Set("Text", "225 / 1000")
	events.ServerItemPackEvent.OnClientEvent:Fire("Give", { C = "Pollen", A = 25, S = "Balloon" })
	equal(stats["Balloon Pollen"], 225)
	field.ChildRemoved:Fire(instance)
	now = 6
	cache.HiveBalloon.Pollen = 325
	heartbeat:Fire()
	equal(stats["Balloon Pollen"], 225)
	now = 9
	cache.HiveBalloon.Pollen = 350
	heartbeat:Fire()
	equal(stats["Balloon Pollen"], 250)
	now = 10
	cache.HiveBalloon.Pollen = 300
	heartbeat:Fire()
	now = 11
	cache.HiveBalloon.Pollen = 320
	heartbeat:Fire()
	equal(stats["Balloon Pollen"], 270)
	cache.HiveBalloon = nil
	now = 12
	heartbeat:Fire()
	equal(stats["Balloon Pollen"], 270)
end)

test("badges: field progression and collectible claims honor settings", function()
	local badges = load("src/features/badges.luau")
	local sets = {
		{ Name = "Sunflower", Task = { Type = "Collect Pollen", Zone = "Sunflower Field" } },
		{ Name = "Pine Tree", Task = { Type = "Collect Pollen", Zone = "Pine Tree Forest" } },
		{ Name = "Other", Task = { Type = "Collect Tokens" } },
	}
	local data = {
		Sunflower = { LastTier = 2, NextTier = 3, CurrentAmount = 80, GoalAmount = 100 },
		["Pine Tree"] = { LastTier = 1, NextTier = 2, CurrentAmount = 10, GoalAmount = 100 },
		Other = { Collectible = true },
	}
	local function get(name)
		return data[name]
	end
	local config = { badges = true, badges_claim = true, badges_prio = "Lowest Pollen Needed" }
	local fields = { ["Sunflower Field"] = true, ["Pine Tree Forest"] = true }
	equal(badges.Field(config, sets, get, fields), "Sunflower Field")
	config.badges_prio = "Lowest Level"
	equal(badges.Field(config, sets, get, fields), "Pine Tree Forest")
	config.badges_bl = { ["Sunflower Field"] = true }
	config.badges_prio = "Highest Level"
	equal(badges.Field(config, sets, get, fields), "Pine Tree Forest")
	equal(badges.Claimable(config, sets, get)[1], "Other")
	config.badges_claim = false
	equal(#badges.Claimable(config, sets, get), 0)
end)

test("boosters: stack selection, cooldowns and dice/glitter requirements", function()
	local boosters = load("src/features/boosters.luau")
	local config = {
		boosters_enabled = true,
		boosters_min = 2,
		boosters_wanted = 3,
		boosters_dice_time = 90,
		boosters_allowed = {
			["Field Booster"] = true,
			["Blue Field Booster"] = true,
			["Loaded Dice"] = true,
			Glitter = true,
		},
	}
	local tiles = {
		["Sunflower Field Boost"] = { TimerStart = 100, TimerDur = 900, Combo = 2 },
		["Blue Flower Field Boost"] = { TimerStart = 100, TimerDur = 900, Combo = 3 },
	}
	local function tile(name)
		return tiles[name]
	end
	local fields = { ["Sunflower Field"] = true, ["Blue Flower Field"] = true }
	equal(boosters.Field(config, fields, tile, 150, "Sunflower Field"), "Blue Flower Field")
	local stack, remaining = boosters.Stack(tiles["Sunflower Field Boost"], 150)
	equal(stack, 2)
	equal(remaining, 850)
	equal(boosters.Stack(tiles["Sunflower Field Boost"], 1100), 0)
	equal(boosters.Toy(config, "Sunflower Field", {}, 150), "Field Booster")
	equal(boosters.Toy(config, "Sunflower Field", { ["Field Booster"] = 150 }, 160), nil)
	equal(boosters.Dice(config, "Sunflower Field", tiles["Sunflower Field Boost"], { LoadedDice = 1 }, {}, 150), nil)
	equal(
		boosters.Dice(config, "Sunflower Field", tiles["Sunflower Field Boost"], { LoadedDice = 1 }, {}, 950),
		"Loaded Dice"
	)
	equal(boosters.Glitter(config, "Sunflower Field", tiles["Sunflower Field Boost"], { Glitter = 1 }, {}, 150), true)
	config.boosters_required = true
	equal(boosters.Required(config, "Sunflower Field", {}, tile, 150), false)
	equal(boosters.Required(config, "Sunflower Field", { ["Field Booster"] = 140 }, tile, 150), true)
end)

test("puffshrooms: rarity, levels, time and quest overrides", function()
	local puffs = load("src/features/puffshrooms.luau")
	equal(puffs.Rarity("PuffballMushroomModelRare"), "Rare")
	equal(puffs.Time("2:05"), 125)
	equal(puffs.Time("45s"), 45)
	equal(puffs.Level("Mythic (Lvl 17)"), 17)
	local config =
		{ puffs_enabled = true, puffs_min_lvl = 2, puffs_max_lvl = 10, puffs_min_time = 20, puffs_min_rarity = "Rare" }
	local common = { Field = "A", Position = Vector3.new(0, 0, 0), Rarity = "Common", Level = 3, Remaining = 60 }
	local rare = { Field = "B", Position = Vector3.new(20, 0, 0), Rarity = "Rare", Level = 8, Remaining = 60 }
	local high = { Field = "C", Position = Vector3.new(10, 0, 0), Rarity = "Epic", Level = 15, Remaining = 60 }
	equal(puffs.GlobalMatch(config, common), false)
	equal(puffs.GlobalMatch(config, rare), true)
	equal(puffs.Select(config, { common, rare, high }, nil, Vector3.zero), rare)
	config.puffs_high_lvl_priority = true
	equal(puffs.Select(config, { common, rare }, nil, Vector3.zero), rare)
	equal(
		puffs.Select(config, { common, rare, high }, { { Field = "C", Rarity = "Epic", Level = 15 } }, Vector3.zero),
		high
	)
	config.puffs_maintain = true
	equal(puffs.Select(config, { rare }, nil, Vector3.zero, 100), nil)
	equal(puffs.Select(config, { high }, { { Field = "C", Level = 15 } }, Vector3.zero, 100), high)
end)

test("guiding: current field, blacklist and nearest available star", function()
	local guiding = load("src/features/guiding.luau")
	local stars =
		{ { Field = "A", Position = Vector3.new(20, 0, 0) }, { Field = "B", Position = Vector3.new(5, 0, 0) } }
	local config = { guiding = true }
	local fields = { A = true, B = true }
	equal(guiding.Field(config, stars, fields, nil, Vector3.zero), "B")
	equal(guiding.Field(config, stars, fields, "A", Vector3.zero), "A")
	config.guidingfieldsbl = { B = true }
	equal(guiding.Field(config, stars, fields, nil, Vector3.zero), "A")
	config.guiding = false
	equal(guiding.Field(config, stars, fields, nil, Vector3.zero), nil)
end)

test("tokens: categories, auto/loot selections and honey recognition", function()
	local priority = load("src/features/token_priority.luau")
	equal(priority.Category("rbxassetid://1629649299"), "Focus")
	equal(priority.Category("http://www.roblox.com/asset/?id=253828517"), "Melody")
	equal(priority.Category("rbxassetid://1472135114"), "Honey")
	equal(priority.Honey("rbxassetid://2028574353"), true)
	equal(priority.Category("rbxassetid://123", true), "Rainbow Tokens")
	equal(priority.Category("rbxassetid://123"), "Other Tokens")
	local config = { priority = { Focus = true }, priority_loot = { Honey = true } }
	equal(priority.Selected(config, "Focus"), true)
	equal(priority.Selected(config, "Focus", true), false)
	equal(priority.Selected(config, "Honey", true), true)
end)

test("tokens: listener buckets prioritize independently and clean up", function()
	local config = { priority = { Focus = true }, priority_loot = { Honey = true } }
	local field =
		{ Token = {}, PriorityToken = {}, PriorityTokenLoot = {}, TreatToken = {}, TokenLink = {}, BuffToken = {} }
	local items = { Field = { A = field }, TokensIdMap = {} }
	local hooked, original_calls = nil, 0
	local original = function()
		original_calls += 1
	end
	local event = {}
	load("src/listeners/functions/tokens.luau", {
		["@s/core/config"] = { State = config },
		["@s/features/token_priority"] = load("src/features/token_priority.luau"),
		["@s/movement/field"] = {
			Find = function()
				return "A"
			end,
		},
		["@s/listeners/state"] = { Items = items, List = {} },
		["@s/remotes"] = { Events = { CollectibleEvent = { OnClientEvent = event } } },
	}, {
		getconnections = function()
			return { { Function = original } }
		end,
		hookfunction = function(_, fn)
			hooked = fn
			return original
		end,
		newcclosure = function(fn)
			return fn
		end,
		os = {
			clock = function()
				return 10
			end,
		},
	})
	local pos = Vector3.new(2, 0, 3)
	hooked("Spawn", { ID = 1, Pos = pos, Dur = 30, Icon = "rbxassetid://1629649299" })
	hooked("Spawn", { ID = 2, Pos = pos, Dur = 30, Icon = "rbxassetid://1472135114" })
	hooked("Spawn", { ID = 3, Pos = pos, Dur = 30, Icon = "rbxassetid://1629547638" })
	equal(field.PriorityToken[1], pos)
	equal(field.PriorityTokenLoot[1], nil)
	equal(field.TreatToken[2], pos)
	equal(field.PriorityTokenLoot[2], pos)
	equal(field.TokenLink[3], pos)
	equal(items.TokensIdMap[2].Honey, true)
	hooked("Collect", { ID = 2 })
	equal(field.TreatToken[2], nil)
	equal(field.PriorityTokenLoot[2], nil)
	equal(items.TokensIdMap[2], nil)
	equal(original_calls, 4)
end)

test("tokens: priority and fallback respect ignore honey during loot", function()
	local field = {
		Token = {},
		PriorityToken = { [1] = Vector3.zero },
		PriorityTokenLoot = { [2] = Vector3.zero },
		TreatToken = {},
		TokenLink = {},
		BuffToken = {},
	}
	local ids = { [1] = { Honey = true, End = 100 }, [2] = { Honey = true, End = 100 } }
	local config = { ignore_honey_tokens = true, honey_tokens = true }
	local state = { FieldName = "A", Root = { Position = Vector3.zero }, Humanoid = { WalkSpeed = 16 } }
	local calls = {}
	local manager = { EnabledTasks = {} }
	manager.Add = function(name, fn)
		manager[name] = fn
	end
	local mocks = {
		["@s/core/manager"] = manager,
		["@s/state"] = state,
		["@s/core/config"] = { State = config },
		["@s/features/token_priority"] = load("src/features/token_priority.luau"),
		["@s/listeners/state"] = { Items = { Field = { A = field }, TokensIdMap = ids } },
		["@s/tasks/farm/check_range"] = function()
			return true
		end,
		["@s/tasks/farm/avoid/32.overlap"] = function()
			return true
		end,
		["@s/utils/hit"] = function()
			return false
		end,
		["@s/movement"] = {
			FarmParticle = function(_, _, _, id)
				table.insert(calls, id)
				return true
			end,
		},
		["@s/remotes"] = { GetBuffTile = function() end },
	}
	local overrides = {
		os = {
			clock = function()
				return 0
			end,
		},
		workspace = {
			GetServerTimeNow = function()
				return 0
			end,
		},
	}
	load("src/tasks/farm/tokens/26.prioritytoken.luau", mocks, overrides)
	load("src/tasks/farm/tokens/33.token.luau", mocks, overrides)
	manager.prioritytoken({ Loot = true })
	manager.prioritytoken({})
	manager.token({ IgnorePrio = true })
	equal(#calls, 0)
	config.ignore_honey_tokens = false
	manager.prioritytoken({ Loot = true })
	equal(calls[1], 2)
	manager.token({ IgnorePrio = true })
	equal(calls[2], 1)
end)

test("tokens: fallback listener tracks unknown and rainbow tokens and clears every bucket", function()
	local field =
		{ Token = {}, PriorityToken = {}, PriorityTokenLoot = {}, TreatToken = {}, TokenLink = {}, BuffToken = {} }
	local items = { Field = { A = field }, TokensIdMap = {} }
	local hooked, registered
	local event = {
		Connect = function(_, fn)
			hooked = fn
			return {}
		end,
	}
	local priority = load("src/features/token_priority.luau")
	load("src/listeners/functions/tokens.luau", {
		["@s/core/config"] = { State = {} },
		["@s/features/token_priority"] = priority,
		["@s/core/listeners"] = {
			Add = function(name)
				registered = name
			end,
		},
		["@s/movement/field"] = {
			Find = function()
				return "A"
			end,
		},
		["@s/listeners/state"] = { Items = items, List = { [function() end] = true } },
		["@s/remotes"] = { Events = { CollectibleEvent = { OnClientEvent = event } } },
	}, {
		getconnections = function()
			return {}
		end,
		hookfunction = function()
			error("unsupported")
		end,
		newcclosure = function(fn)
			return fn
		end,
		os = {
			clock = function()
				return 10
			end,
		},
		workspace = {
			GetServerTimeNow = function()
				return 100
			end,
		},
	})
	equal(registered, "collectible_tokens")
	local pos = Vector3.new(2, 0, 3)
	hooked("Spawn", { ID = 4, Pos = pos, Dur = 10 })
	equal(field.Token[4], pos)
	equal(field.BuffToken[4], nil)
	hooked("Spawn", { ID = 5, Pos = pos, Dur = 10, Rainbow = true })
	equal(field.Token[5], pos)
	equal(field.PriorityToken[5], pos)
	equal(field.PriorityTokenLoot[5], pos)
	equal(field.BuffToken[5], nil)
	hooked("Spawn", { ID = 5, Pos = pos, Dur = 8, Rainbow = true, SpawnTime = 99 })
	equal(items.TokensIdMap[5].End, 17)
	hooked("Destroy", 5)
	equal(field.Token[5], nil)
	equal(field.PriorityToken[5], nil)
	equal(field.PriorityTokenLoot[5], nil)
	equal(items.TokensIdMap[5], nil)
	hooked("Spawn", { ID = 6, Pos = pos, Dur = 5, SpawnTime = 90 })
	equal(items.TokensIdMap[6], nil)
	hooked("Spawn", { ID = 7, Pos = "invalid", Dur = 10 })
	equal(items.TokensIdMap[7], nil)
	hooked("Collect", { ID = 4 })
	equal(field.Token[4], nil)
	equal(priority.Reachable(nil, 0, 16, 0), false)
	equal(priority.Reachable({ End = 10, RetryAfter = 5 }, 0, 16, 4), false)
	equal(priority.Reachable({ End = 10 }, 0, 0, 4), true)
end)

test("tokens: movement approaches past two studs and uses 3D distance for confirmation", function()
	local movement = load("src/movement/token.luau")
	local target = Vector3.new(10, 0, 0)
	local pos, now = Vector3.new(8, 0, 0), 0
	local token = { End = 30 }
	local moved = {}
	local function driver(blocked)
		return {
			Position = function()
				return pos
			end,
			Move = function(direction)
				table.insert(moved, direction)
				if not blocked then
					pos += direction
				end
			end,
			Wait = function()
				now += 0.1
				return 0.1
			end,
			Clock = function()
				return now
			end,
			Cancelled = function()
				return false
			end,
			Exists = function()
				return true
			end,
			Token = token,
		}
	end
	equal(movement.Farm(target, driver(true)), false)
	equal(token.Attempts, 1)
	truthy(token.RetryAfter > now)
	truthy(#moved >= 4)
	pos, now, token = Vector3.new(8, 0, 0), 0, { End = 30 }
	moved = {}
	equal(movement.Farm(target, driver(false)), true)
	equal(pos, target)
	equal(token.Attempts, 1)
	truthy(moved[#moved].Magnitude == 0)
	pos, now, token = Vector3.new(10, 0, 0), 0, { End = 30 }
	local jumped = 0
	local vertical = driver(true)
	vertical.Jump = function()
		jumped += 1
		pos = Vector3.new(10, 4, 0)
	end
	equal(movement.Farm(Vector3.new(10, 6, 0), vertical), true)
	equal(jumped, 1)
	equal(token.Attempts, 1)
end)

test("lobs: bomb visuals, fallback names, flight and bounce tracking", function()
	local lobs = load("src/features/lobs.luau", {
		["@s/utils/constants/lobs"] = load("src/utils/constants/lobs.luau"),
	})
	local icons = { Normal = "rbxassetid://100", Plus = "rbxassetid://200" }
	local red = { R = 0.94, G = 0.31, B = 0.31 }
	local blue = { R = 0.31, G = 0.31, B = 0.94 }
	local white = { R = 1, G = 1, B = 1 }
	equal(lobs.AssetID("http://www.roblox.com/asset/?id=123"), "123")
	equal(lobs.Key("Buzz Bomb+"), "buzz_bomb+")
	equal(lobs.Name("rbxassetid://100", red, icons), "Red Bomb")
	equal(lobs.Name("rbxassetid://200", blue, icons), "Blue Bomb+")
	equal(lobs.Name("rbxassetid://100", white, icons), "Buzz Bomb")
	equal(lobs.Name("rbxassetid://1442725244", nil, nil), "Buzz Bomb")
	equal(lobs.Name("rbxassetid://1629649299", nil, icons), "Focus")
	equal(lobs.Name("rbxassetid://999", nil, icons), "Other Lobs")
	local lob = lobs.Spawn({
		ID = 1,
		Start = Vector3.zero,
		Goal = Vector3.new(5, 0, 0),
		FlightTime = 2,
		StartTime = 99,
		Icon = "rbxassetid://100",
		IconColor = red,
	}, 100, 10, icons)
	truthy(lob)
	equal(lob.Name, "Red Bomb")
	equal(lob.End, 11)
	local bucket = { [1] = lob }
	lob.Field = "Old"
	equal(
		lobs.Bounce(bucket, {
			Bounce = 1,
			Pos = Vector3.new(0, 3, 0),
			Velocity = Vector3.new(4, 10, 0),
			Gravity = 20,
			FloorY = 0,
			StartTime = 100,
		}, 100, 10),
		true
	)
	equal(lob.Field, nil)
	truthy(lob.Pos.X > 4 and lob.Pos.X < 6)
	truthy(lob.End > 11 and lob.End < 12)
	equal(lobs.Caught(bucket, 1), true)
	equal(bucket[1], nil)
end)

test("lobs: task honors per-type switches and higher priorities and skips unreachable targets", function()
	local feature =
		load("src/features/lobs.luau", { ["@s/utils/constants/lobs"] = load("src/utils/constants/lobs.luau") })
	local bucket = {
		[1] = { Name = "Inspire", Pos = Vector3.new(2, 0, 0), End = 5 },
		[2] = { Name = "Red Bomb+", Pos = Vector3.new(4, 0, 0), End = 5 },
		[3] = { Name = "Other Lobs", Pos = Vector3.new(1, 0, 0), End = 5 },
		[4] = { Name = "Red Bomb+", Pos = Vector3.new(100, 0, 0), End = 0.1 },
	}
	local config = {
		lobs = true,
		lobs_inspire = true,
		lobs_inspire_prio = 1,
		["lobs_red_bomb+"] = true,
		["lobs_red_bomb+_prio"] = 2,
		lobs_other_lobs = false,
	}
	local manager = { EnabledTasks = { lobs = true } }
	manager.Add = function(name, fn)
		manager[name] = fn
	end
	local calls = {}
	load("src/tasks/farm/particles/24.lobs.luau", {
		["@s/core/manager"] = manager,
		["@s/state"] = { FieldName = "A", Root = { Position = Vector3.zero }, Humanoid = { WalkSpeed = 16 } },
		["@s/listeners/state"] = { Items = { Lob = bucket } },
		["@s/features/lobs"] = feature,
		["@s/core/config"] = { Values = config },
		["@s/services"] = {
			WaitWhile = function()
				return true
			end,
		},
		["@s/movement"] = {
			FarmParticle = function(_, _, _, id)
				table.insert(calls, id)
				return true
			end,
		},
		["@s/tasks/farm/get_field"] = function()
			return "A"
		end,
		["@s/tasks/farm/check_range"] = function()
			return true
		end,
		["@s/utils/hit"] = function()
			return false
		end,
	}, { os = {
		clock = function()
			return 0
		end,
	} })
	equal(manager.lobs({}), true)
	equal(calls[1], 2)
	config.lobs = false
	equal(manager.lobs({}), true)
	equal(next(bucket), nil)
	equal(manager.EnabledTasks.lobs, nil)
end)

test("lobs: particle listener wires spawn, bounce and caught without suppressing effects", function()
	local feature =
		load("src/features/lobs.luau", { ["@s/utils/constants/lobs"] = load("src/utils/constants/lobs.luau") })
	local hooked, original_calls, cancellations = nil, 0, 0
	local original = function()
		original_calls += 1
	end
	local bucket = {}
	local manager = {
		EnabledTasks = {},
		CancelTask1 = function() end,
		CancelTask2 = function()
			cancellations += 1
		end,
	}
	load("src/listeners/functions/particles.luau", {
		["@s/core/manager"] = manager,
		["@s/core/config"] = { State = { lobs = true } },
		["@s/services"] = { LocalPlayer = {}, ReplicatedStorage = {} },
		["@s/features/lobs"] = {
			BombIcons = function()
				return {}
			end,
			Spawn = feature.Spawn,
			Bounce = feature.Bounce,
			Caught = feature.Caught,
		},
		["@s/state"] = { Context = {} },
		["@s/movement/field"] = { FieldNames = {}, Find = function() end },
		["@s/listeners/state"] = { Items = { Lob = bucket }, List = {} },
		["@s/remotes"] = { Events = { LocalFX = { OnClientEvent = {} } } },
	}, {
		getconnections = function()
			return { { Function = original } }
		end,
		hookfunction = function(_, fn)
			hooked = fn
			return original
		end,
		newcclosure = function(fn)
			return fn
		end,
		os = {
			clock = function()
				return 10
			end,
		},
		workspace = {
			ServerTime = 100,
			GetServerTimeNow = function()
				return 100
			end,
		},
	})
	hooked("Lob", { ID = 1, Start = Vector3.zero, Goal = Vector3.new(3, 0, 0), Icon = "rbxassetid://1629649299" })
	equal(bucket[1].Name, "Focus")
	equal(manager.EnabledTasks.lobs, true)
	hooked(
		"Lob",
		{ Bounce = 1, Pos = Vector3.new(0, 3, 0), Velocity = Vector3.new(4, 10, 0), Gravity = 20, FloorY = 0 }
	)
	truthy(bucket[1].Pos.X > 4)
	hooked("Lob", { Caught = 1 })
	equal(bucket[1], nil)
	equal(cancellations, 2)
	equal(original_calls, 3)
end)

test("particles: bubbles default to Spawn, turn gold and expire on Pop", function()
	local hooked, original_calls, cancellations = nil, 0, 0
	local original = function()
		original_calls += 1
	end
	local bubbles = {}
	local manager = {
		EnabledTasks = {},
		CancelTask1 = function() end,
		CancelTask2 = function()
			cancellations += 1
		end,
	}
	load("src/listeners/functions/particles.luau", {
		["@s/core/manager"] = manager,
		["@s/core/config"] = { State = { bubbles = true } },
		["@s/services"] = { LocalPlayer = {}, ReplicatedStorage = {} },
		["@s/features/lobs"] = {
			BombIcons = function()
				return {}
			end,
		},
		["@s/state"] = { Context = {} },
		["@s/movement/field"] = { FieldNames = {}, Find = function() end },
		["@s/listeners/state"] = { Items = { Lob = {}, Bubble = bubbles }, List = {} },
		["@s/remotes"] = { Events = { LocalFX = { OnClientEvent = {} } } },
	}, {
		getconnections = function()
			return { { Function = original } }
		end,
		hookfunction = function(_, fn)
			hooked = fn
			return original
		end,
		newcclosure = function(fn)
			return fn
		end,
		os = {
			clock = function()
				return 10
			end,
		},
		workspace = {
			ServerTime = 100,
			GetServerTimeNow = function()
				return 100
			end,
		},
	})
	local pos = Vector3.new(2, 3, 4)
	hooked("Bubble", { ID = 7, Pos = pos, Dur = 3 })
	equal(bubbles[7].Position, pos)
	equal(bubbles[7].End, 13)
	equal(manager.EnabledTasks.bubbles, true)
	hooked("Bubble", { Action = "TurnGold", ID = 7 })
	equal(bubbles[7].Gold, true)
	hooked("Bubble", { Action = "Pop", ID = 7 })
	equal(bubbles[7], nil)
	equal(cancellations, 1)
	equal(original_calls, 3)
end)

test("quests: bear priority sorting and names normalize for settings", function()
	local config = { quest_bear_priority = true, quest_xmas_prio = true }
	local values = { quest_priority_bee_bear = 4, quest_priority_black_bear = 3, quest_priority_panda_bear = 1 }
	local quests = load("src/features/quests.luau", {
		["@s/core/config"] = { State = config, Values = values },
		["@s/movement/field"] = { FieldNames = {} },
		["@s/listeners/state"] = { Items = {} },
		["@s/remotes/secure_call"] = function() end,
		["@s/services"] = { ReplicatedStorage = {} },
		["@s/remotes"] = {},
	})
	equal(quests.BearKey("Bee Bear 2026"), "quest_priority_bee_bear")
	equal(quests.BearKey("Gummy Bear 2025"), "quest_priority_gummy_bear")
	local list = { { NPC = "Black Bear" }, { NPC = "Panda Bear" }, { NPC = "Bee Bear 2026", Theme = "Xmas" } }
	quests.Sort(list)
	equal(list[1].NPC, "Bee Bear 2026")
	equal(list[2].NPC, "Panda Bear")
	config.quest_xmas_prio = false
	quests.Sort(list)
	equal(list[1].NPC, "Panda Bear")
end)

test("quests: toy actions use exact quest toy and respect paid costs", function()
	local config = { quest_enabled = true, quest_toys = true }
	local manager = { EnabledTasks = {} }
	manager.Add = function(_, fn)
		manager.fn = fn
	end
	manager.Cancel = function() end
	local data = { Eggs = { Ticket = 0 } }
	local quests = {
		State = { List = {}, Priority = { { Type = "Toy", Toy = "Royal Jelly Dispenser" } } },
		Refresh = function() end,
		Claimable = function()
			return {}
		end,
		Acceptable = function()
			return {}
		end,
	}
	local calls = {}
	local platform = {
		Position = Vector3.zero,
		IsA = function(_, kind)
			return kind == "BasePart"
		end,
	}
	local toy = {
		FindFirstChild = function(_, name)
			if name == "Platform" then
				return platform
			end
			if name == "CostAmount" then
				return {
					Value = 1,
					IsA = function(_, kind)
						return kind == "IntValue"
					end,
				}
			end
		end,
	}
	load("src/tasks/main/20.quests.luau", {
		["@s/core/manager"] = manager,
		["@s/core/config"] = { State = config, OnChange = function() end },
		["@s/state"] = {},
		["@s/movement"] = {},
		["@s/services"] = {},
		["@s/movement/field"] = {},
		["@s/features/quests"] = quests,
		["@s/features/toys"] = {
			GetCooldown = function()
				return 0
			end,
			DoToy = function(name)
				table.insert(calls, name)
				return true
			end,
		},
		["@s/remotes"] = {
			Cache = function()
				return data
			end,
		},
	}, {
		os = {
			clock = function()
				return 100
			end,
		},
		workspace = {
			Toys = {
				FindFirstChild = function(_, name)
					if name == "Royal Jelly Dispenser" then
						return toy
					end
				end,
			},
		},
	})
	equal(manager.fn({}), true)
	equal(#calls, 0)
	data.Eggs.Ticket = 2
	equal(manager.fn({}), false)
	equal(calls[1], "Royal Jelly Dispenser")
end)

test("quests: remaining, safe treat selection, bee targets and blender recipes", function()
	local quests = load("src/features/quests.luau", {
		["@s/core/config"] = { State = {}, Values = {} },
		["@s/movement/field"] = { FieldNames = {} },
		["@s/listeners/state"] = { Items = {} },
		["@s/remotes/secure_call"] = function() end,
		["@s/services"] = { ReplicatedStorage = {} },
		["@s/remotes"] = {},
	})
	equal(quests.Remaining({ Progress = { 0.3, 3, 10 } }), 7)
	equal(quests.Remaining({ Amount = 4 }), 4)
	equal(quests.Treat("Blueberry"), true)
	equal(quests.Treat("RoyalJelly"), false)
	equal(quests.FeedItem(nil, { StarTreat = 5, Treat = 2 }), "Treat")
	equal(quests.FeedItem("MoonCharm", { Treat = 2 }), nil)
	local hive = {
		x1 = { y1 = { Type = "Basic", Lvl = 1, Traits = { "Gifted" } }, y2 = { Type = "Basic", Lvl = 3 } },
		x2 = { y1 = { Type = "Bomber", Lvl = 2 }, y2 = { Type = "Photon", Lvl = 1 } },
	}
	local x, y = quests.BeeTarget(hive, nil, nil, { BomberBee = true }, true)
	equal(x, 1)
	equal(y, 2)
	x, y = quests.BeeTarget(hive, 4, nil, nil, false)
	equal(x, 1)
	equal(y, 1)
	x, y = quests.BeeTarget(hive, 3, "Basic", nil, false)
	equal(x, 1)
	equal(y, 1)
	local recipes = {
		Gumdrops = { Ingredients = { { Category = "Eggs", Type = "Blueberry", Amount = 3 } } },
		MoonCharm = { Ingredients = { { Category = "Eggs", Type = "Pineapple", Amount = 5 } } },
	}
	local name, amount = quests.Recipe(
		function(key)
			return recipes[key]
		end,
		{ Blueberry = 6, Pineapple = 25 },
		10,
		function(key)
			return key ~= "Gumdrops"
		end
	)
	equal(name, "MoonCharm")
	equal(amount, 5)
	equal(quests.TreatCost(0, 2), 300)
	equal(quests.TreatCost(99, 2), 20000)
end)

test("quests: feeding, leveling and royal jelly respect inventory and auto-jelly", function()
	local feature = load("src/features/quests.luau", {
		["@s/core/config"] = { State = {}, Values = {} },
		["@s/movement/field"] = { FieldNames = {} },
		["@s/listeners/state"] = { Items = {} },
		["@s/remotes/secure_call"] = function() end,
		["@s/services"] = { ReplicatedStorage = {} },
		["@s/remotes"] = {},
	})
	feature.Refresh = function() end
	feature.Claimable = function()
		return {}
	end
	feature.Acceptable = function()
		return {}
	end
	local config = { quest_enabled = true, quest_feed_bees = true, quest_level_bees = true, quest_rj = true }
	local manager = {}
	manager.Add = function(_, fn)
		manager.fn = fn
	end
	manager.Cancel = function() end
	local data = {
		Eggs = { Treat = 20, RoyalJelly = 1 },
		PlayerActiveTimes = {},
		Settings = {},
		Totals = { EggUses = {} },
		Honeycomb = { x1 = { y1 = { Type = "Basic", Lvl = 1 } } },
	}
	local calls = {}
	local now = 100
	local favorite = false
	load("src/tasks/main/20.quests.luau", {
		["@s/core/manager"] = manager,
		["@s/core/config"] = { State = config, OnChange = function() end },
		["@s/state"] = {},
		["@s/movement"] = {},
		["@s/services"] = { LocalPlayer = { Honeycomb = { Value = {} } } },
		["@s/movement/field"] = {},
		["@s/features/quests"] = feature,
		["@s/features/toys"] = {},
		["@s/remotes"] = {
			Cache = function()
				return data
			end,
			HiveNear = function()
				return true
			end,
			GetEggType = function(item)
				if item == "Treat" then
					return { TreatValue = 10 }
				end
				if item == "StarTreat" then
					return { TreatValue = 1000, AlwaysUse1 = true }
				end
				return { DisplayName = "Royal Jelly" }
			end,
			BeeTypes = {
				Get = function()
					return { Tastes = { Treats = { Likes = if favorite then { "Treat" } else {} } } }
				end,
			},
			Event = {
				GetBondToLevel = function()
					return 25, 1
				end,
				ConstructHiveCellFromEgg = function(x, y, item, amount)
					table.insert(calls, { x, y, item, amount })
					data.Eggs[item] -= amount
					return data.Eggs[item], true
				end,
			},
		},
	}, { os = {
		clock = function()
			return now
		end,
	} })
	feature.State.Priority = { { Type = "Feed", Item = "Treat", Progress = { 0.4, 2, 5 } } }
	equal(manager.fn({}), false)
	equal(calls[1][3], "Treat")
	equal(calls[1][4], 3)
	now += 3
	feature.State.Priority = { { Type = "Level", Level = 4, Progress = { 0, 0, 2 } } }
	equal(manager.fn({}), false)
	equal(calls[2][4], 3)
	now += 3
	data.Eggs.RoyalJelly = 2
	data.Settings.RollToGifted = true
	feature.State.Priority = { { Type = "RJ", Item = "RoyalJelly" } }
	equal(manager.fn({}), true)
	equal(#calls, 2)
	data.Settings.RollToGifted = false
	data.Settings.RollToMutationType = "Attack"
	data.Settings.RollToRarity = "Any"
	data.Eggs.RoyalJelly = 1
	equal(manager.fn({}), false)
	equal(calls[3][3], "RoyalJelly")
	equal(calls[3][4], 1)
	now += 3
	favorite = true
	feature.State.Priority = { { Type = "Level", Level = 4 } }
	equal(manager.fn({}), false)
	equal(calls[4][4], 2)
	now += 3
	data.Eggs.StarTreat = 3
	feature.State.Priority = { { Type = "Feed", Item = "StarTreat", Progress = { 0, 0, 3 } } }
	equal(manager.fn({}), false)
	equal(calls[5][3], "StarTreat")
	equal(calls[5][4], 1)
end)

test("quests: treat purchases and generic item use respect honey and inventory", function()
	local feature = load("src/features/quests.luau", {
		["@s/core/config"] = { State = {}, Values = {} },
		["@s/movement/field"] = { FieldNames = {} },
		["@s/listeners/state"] = { Items = {} },
		["@s/remotes/secure_call"] = function() end,
		["@s/services"] = { ReplicatedStorage = {} },
		["@s/remotes"] = {},
	})
	feature.Refresh = function() end
	feature.Claimable = function()
		return {}
	end
	feature.Acceptable = function()
		return {}
	end
	local config = { quest_enabled = true, quest_level_bees = true, quest_treats = true, quest_items = true }
	local manager = {}
	manager.Add = function(_, fn)
		manager.fn = fn
	end
	manager.Cancel = function() end
	local data = {
		Honey = 5499,
		Eggs = { Coconut = 1 },
		PlayerActiveTimes = {},
		Totals = { Purchases = { Eggs = {} } },
		Honeycomb = { x1 = { y1 = { Type = "Basic", Lvl = 1 } } },
	}
	local calls = {}
	load("src/tasks/main/20.quests.luau", {
		["@s/core/manager"] = manager,
		["@s/core/config"] = { State = config, OnChange = function() end },
		["@s/state"] = { Root = { Position = Vector3.zero } },
		["@s/movement"] = {},
		["@s/services"] = {},
		["@s/movement/field"] = {
			Find = function()
				return "A"
			end,
		},
		["@s/features/quests"] = feature,
		["@s/features/toys"] = {},
		["@s/remotes"] = {
			Cache = function()
				return data
			end,
			GetEggType = function(item)
				if item == "Coconut" then
					return { DisplayName = "Coconut", Usable = true, UseCooldown = 10 }
				end
			end,
			Event = {
				ItemPackageEvent = function(action, value)
					table.insert(calls, { action, value.Category, value.Type, value.Amount })
					return true
				end,
				PlayerActivesCommand = function(value)
					table.insert(calls, { value.Name })
				end,
			},
		},
	}, {
		os = {
			clock = function()
				return 100
			end,
		},
		workspace = {
			GetServerTimeNow = function()
				return 1000
			end,
		},
	})
	feature.State.Priority = { { Type = "Level", Level = 4 } }
	equal(manager.fn({}), true)
	equal(#calls, 0)
	data.Honey = 5500
	equal(manager.fn({}), false)
	equal(calls[1][1], "Purchase")
	equal(calls[1][2], "Eggs")
	equal(calls[1][3], "Treat")
	equal(calls[1][4], 10)
	equal(data.Eggs.Treat, 10)
	equal(data.Totals.Purchases.Eggs.Treat, 10)
	feature.State.Priority = { { Type = "Items", Item = "Coconut" } }
	equal(manager.fn({}), false)
	equal(calls[2][1], "Coconut")
	equal(manager.fn({}), true)
end)

test("quests: crafting, donations and sharing respect availability and cooldowns", function()
	local feature = load("src/features/quests.luau", {
		["@s/core/config"] = { State = {}, Values = {} },
		["@s/movement/field"] = { FieldNames = {} },
		["@s/listeners/state"] = { Items = {} },
		["@s/remotes/secure_call"] = function() end,
		["@s/services"] = { ReplicatedStorage = {} },
		["@s/remotes"] = {},
	})
	feature.Refresh = function() end
	feature.Claimable = function()
		return {}
	end
	feature.Acceptable = function()
		return {}
	end
	local config = { quest_enabled = true, quest_craft = true, quest_windshrine = true, quest_share_beans = true }
	local manager = {}
	manager.Add = function(_, fn)
		manager.fn = fn
	end
	manager.Cancel = function() end
	local data = {
		Eggs = { Blueberry = 6, Strawberry = 6, Pineapple = 6, SunflowerSeed = 10, JellyBeans = 1 },
		PlayerActiveTimes = {},
		SystemTimes = {},
	}
	local now, playtime = 100, 1000
	local calls = {}
	local self = {}
	local others = {}
	local spot = {
		Position = Vector3.zero,
		IsA = function(_, kind)
			return kind == "BasePart"
		end,
	}
	local folder = {
		FindFirstChild = function()
			return {
				FindFirstChild = function()
					return spot
				end,
			}
		end,
	}
	load("src/tasks/main/20.quests.luau", {
		["@s/core/manager"] = manager,
		["@s/core/config"] = { State = config, OnChange = function() end },
		["@s/state"] = { Root = { Position = Vector3.zero } },
		["@s/movement"] = {
			Move = function()
				return true
			end,
		},
		["@s/services"] = {
			LocalPlayer = self,
			Players = {
				GetPlayers = function()
					return others
				end,
			},
			ReplicatedStorage = {
				FindFirstChild = function()
					return {
						Value = 3600,
						IsA = function()
							return true
						end,
					}
				end,
			},
		},
		["@s/movement/field"] = {
			Find = function()
				return "A"
			end,
		},
		["@s/features/quests"] = feature,
		["@s/features/toys"] = {},
		["@s/remotes"] = {
			Cache = function()
				return data
			end,
			BlenderRecipe = function(key)
				if key == "Gumdrops" then
					return {
						Time = 300,
						Requirements = {},
						Ingredients = {
							{ Category = "Eggs", Type = "Blueberry", Amount = 3 },
							{ Category = "Eggs", Type = "Strawberry", Amount = 3 },
							{ Category = "Eggs", Type = "Pineapple", Amount = 3 },
						},
					}
				end
			end,
			StatTools = {
				CheckReqs = function()
					return true
				end,
				GetTotalPlaytime = function()
					return playtime
				end,
			},
			GetEggType = function(key)
				if key == "SunflowerSeed" then
					return { DonatableToWindShrine = true }
				end
				if key == "JellyBeans" then
					return { DisplayName = "Jelly Beans", Usable = true, UseCooldown = 30 }
				end
			end,
			Event = {
				BlenderCommand = function(action, value)
					table.insert(calls, { action, if value then value.Count else nil })
					if action == "PlaceOrder" then
						return { Recipe = value.Recipe, Count = value.Count, StartTime = 1000 }
					end
				end,
				WindShrineDonation = function(item, amount)
					table.insert(calls, { item, amount })
					return { "Thanks" }
				end,
				WindShrineTrigger = function()
					table.insert(calls, { "WindShrineTrigger" })
				end,
				PlayerActivesCommand = function(item)
					table.insert(calls, { item.Name })
				end,
			},
		},
	}, {
		os = {
			clock = function()
				return now
			end,
		},
		workspace = {
			FindFirstChild = function()
				return folder
			end,
			GetServerTimeNow = function()
				return 1000
			end,
		},
	})
	feature.State.Priority = { { Type = "Craft", Progress = { 0, 0, 2 } } }
	equal(manager.fn({}), false)
	equal(calls[1][1], "PlaceOrder")
	equal(calls[1][2], 2)
	equal(manager.fn({}), true)
	playtime = 1600
	now += 16
	equal(manager.fn({}), false)
	equal(calls[2][1], "StopOrder")
	feature.State.Priority = { { Type = "Donate", Item = "SunflowerSeed", Progress = { 0, 0, 5 } } }
	equal(manager.fn({}), false)
	equal(calls[3][1], "SunflowerSeed")
	equal(calls[3][2], 5)
	equal(calls[4][1], "WindShrineTrigger")
	equal(manager.fn({}), true)
	feature.State.Priority = { { Type = "Share" } }
	others = { self }
	equal(manager.fn({}), true)
	equal(#calls, 4)
	others = { { Character = { PrimaryPart = { Position = Vector3.zero } } } }
	equal(manager.fn({}), false)
	equal(calls[5][1], "Jelly Beans")
	equal(manager.fn({}), true)
end)

test("combat: mob matching and Vicious filters", function()
	local combat = load("src/features/combat.luau")
	equal(combat.MobConfig("Rhino Beetle (Lvl 3)"), "beetle")
	equal(combat.QuestMob("Gifted Vicious Bee", { { Type = "Mob", MonsterType = "Vicious Bee" } }), true)
	equal(combat.QuestAnt({ { Type = "Ant" } }), true)
	local config = {
		vicious = true,
		vicious_min = 5,
		vicious_max = 10,
		vicious_daily = true,
		vicious_gifted = true,
		vicious_ignore = true,
	}
	equal(combat.Vicious(config, 4, true, nil, 100000), false)
	equal(combat.Vicious(config, 6, false, nil, 100000), false)
	equal(combat.Vicious(config, 6, true, 99999, 100000), true)
	config.vicious_ignore = false
	equal(combat.Vicious(config, 6, true, 99999, 100000), false)
	equal(combat.Vicious({}, 6, false, 99999, 100000, true), true)
end)

test("combat: quest mobs are farmed without global combat switches", function()
	local config = { quest_enabled = true, quest_mobs = true }
	local manager = { EnabledTasks = {} }
	manager.Add = function(_, fn)
		manager.fn = fn
	end
	manager.Cancel = function(name, value)
		manager.EnabledTasks[name] = value
	end
	local root = {
		Position = Vector3.zero,
		IsA = function(_, kind)
			return kind == "BasePart"
		end,
	}
	local model = {
		Parent = {},
		Name = "Spider (Lvl 1)",
		IsA = function(_, kind)
			return kind == "Model"
		end,
		FindFirstChild = function(_, name)
			if name == "HumanoidRootPart" then
				return root
			end
		end,
	}
	local items = { Mob = { [model] = true }, Aphid = {}, KillTime = {} }
	local calls = {}
	load("src/tasks/main/16.combat.luau", {
		["@s/core/manager"] = manager,
		["@s/core/config"] = { State = config, Values = config, OnChange = function() end },
		["@s/state"] = { Root = root, Humanoid = { WalkSpeed = 16 }, FieldName = "A" },
		["@s/listeners/state"] = { Items = items },
		["@s/movement/field"] = {
			Find = function()
				return "A"
			end,
			Set = function() end,
		},
		["@s/movement"] = {
			Move = function()
				return true
			end,
		},
		["@s/tasks"] = {
			Farm = function(context)
				table.insert(calls, context)
			end,
		},
		["@s/services"] = {},
		["@s/features/combat"] = load("src/features/combat.luau"),
		["@s/features/quests"] = { State = { Priority = { { Type = "Mob", MonsterType = "Spider" } } } },
		["@s/features/materials"] = {},
		["@s/remotes"] = {
			Cache = function()
				return {}
			end,
		},
	})
	equal(manager.EnabledTasks.combat, true)
	equal(manager.fn({}), false)
	equal(#calls, 1)
	equal(calls[1].IgnoreAvoidMobs, true)
end)

test("hit: start escape and segment intersection", function()
	local hit = load("src/utils/hit.luau")
	local origin = Vector3.new(0, 0, 0)
	local end_pos = Vector3.new(10, 0, 0)
	local obstacle = { [Vector3.new(5, 0, 0)] = 2 }
	equal(hit(obstacle, origin, end_pos), true)
	equal(hit({ [Vector3.new(0, 0, 0)] = 2 }, origin, end_pos), false)
	equal(hit({ [Vector3.new(10, 0, 0)] = 2 }, origin, end_pos), true)
end)

print(`{passed} passed, {failures} failed`)
if failures > 0 then
	process.exit(1)
end
