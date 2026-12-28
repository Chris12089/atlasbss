local Fields = require("../src/features/quest_fields")
local allowed = { A = true, B = true, C = true }
local tasks = { { Type = "Farm", Field = "A" }, { Type = "Goo", Field = "B", Theme = "Xmas" }, { Type = "Farm", Color = "Blue" } }
local function pick(list, current, preferred, boost, seasonal)
	return Fields.Select(list, allowed, { Blue = { "A", "C" } }, { Blue = preferred }, current, function(name)
		return if name == "B" then boost or 0 else 0
	end, seasonal)
end
assert(pick({}, "C") == nil)
assert(pick(tasks, "B") == "A")
assert(pick(tasks, "A", "Auto", 2) == "B")
assert(pick(tasks, "A", "Auto", 0, true) == "B")
assert(pick({ tasks[3] }, "A", "C") == "C")
assert(pick({ tasks[3] }, "C", "Auto") == "C")
assert(pick({ tasks[3] }, "B", "B") == "A")
assert(pick({ { Type = "Farm", Field = "Locked", Color = "Blue" }, { Type = "Mob", Field = "B" } }, "B") == nil)
local tile = { TimerStart = 10, TimerDur = 20, Combo = 3 }
assert(Fields.ActiveBoost(tile, 29) == 3)
assert(Fields.ActiveBoost(tile, 30) == 0)
assert(Fields.ActiveBoost(nil, 10) == 0)
print("Quest field tests passed")
