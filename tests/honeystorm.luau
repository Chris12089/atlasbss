local luau = require("@lune/luau")
local fs = require("@lune/fs")
local V = require("@lune/roblox").Vector3

local field = {
	Sticker = { [1] = V.new(40, 0, 0) },
	HoneyToken = { [2] = V.new(20, 0, 0), [3] = V.new(10, 0, 0) },
	TokenLink = { [4] = V.new(5, 0, 0) },
	ItemToken = { [5] = V.new(6, 0, 0) },
}
field.TreatToken = table.clone(field.HoneyToken)
field.TreatToken[6] = V.new(1, 0, 0)
local items = { Field = { ["Clover Field"] = field }, TokensIdMap = {} }
local config = { honey_tokens = true }
local run, picked
local modules = {
	["@s/types"] = {},
	["@s/state"] = { FieldName = "Clover Field", Root = { Position = V.zero }, Humanoid = { WalkSpeed = 20 } },
	["@s/core/config"] = { State = config },
	["@s/core/manager"] = {
		EnabledTasks = {},
		Add = function(_, callback)
			run = callback
		end,
	},
	["@s/listeners/state"] = { Items = items },
	["@s/tasks/farm/overlap"] = {},
	["@s/tasks/farm/utils/hit"] = {},
	["@s/tasks/farm/utils/check_range"] = luau.load(fs.readFile("src/tasks/farm/utils/check_range.luau"))(),
	["@s/movement"] = {
		FarmParticle = function(_, _, bucket, id)
			picked = id
			bucket[id] = nil
			return true
		end,
	},
}
luau.load(fs.readFile("src/tasks/farm/tokens/token.luau"), {
	environment = {
		require = function(name)
			return assert(modules[name], name)
		end,
	},
})()

local storm = { NoFarm = true, LootOnly = true, LootHoney = true, IgnorePrio = true, IgnoreTokenLink = true }
local function expect(context, id)
	picked = nil
	run(context)
	assert(picked == id, `expected {id}, got {picked}`)
end

expect(storm, 1)
expect(storm, 3)
expect(storm, 2)
assert(not field.TreatToken[2] and not field.TreatToken[3])
config.honey_tokens = false
field.HoneyToken[7] = V.new(30, 0, 0)
field.HoneyToken[8] = V.new(0, 9, 0)
items.TokensIdMap[7] = { End = os.clock() + 0.1 }
expect(storm, 4)
field.HoneyToken[9] = V.new(15, 0, 0)
field.TreatToken[9] = field.HoneyToken[9]
expect(storm, 9)
expect(storm, 5)
expect(storm, nil)
field.HoneyToken[10] = V.new(2, 0, 0)
field.TreatToken[10] = field.HoneyToken[10]
local normal = { NoFarm = true, LootOnly = true }
expect(normal, nil)
config.honey_tokens = true
expect(normal, 6)
print("Honeystorm priority and fallback OK")
