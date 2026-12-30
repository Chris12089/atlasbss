const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const StateConfig = Config.State

const State = require("@s/state")
const Items = require("@s/listeners/state").Items
const WaitWhile = require("@s/services").WaitWhile

const BossFight = require("@s/features/boss_fight")
const BeesmasToy = require("@s/features/beesmas_toy")

const NAME = "Snowbear"
const SPAWN_TIMEOUT = 10
const MELT_TIME = 58

local snowbear: Instance?
local spawned_at = 0
local last_pos: Vector3?

const function get_targets(): { BasePart }
	const root = if snowbear and snowbear.Parent then snowbear:FindFirstChild("HumanoidRootPart") else nil
	if root and root:IsA("BasePart") then
		last_pos = root.Position
		return { root }
	end
	return {}
end

const function summon(): boolean?
	const before = table.clone(Items.Snowbear)
	const used = BeesmasToy.Use(NAME)
	if not used then
		return used
	end

	WaitWhile(function()
		for instance in Items.Snowbear do
			if not before[instance] and instance:FindFirstChild("HumanoidRootPart") then
				snowbear = instance
				spawned_at = os.clock()
				last_pos = nil
				return false
			end
		end
		return not State.Context.Cancelled
	end, SPAWN_TIMEOUT)

	if not snowbear and not State.Context.Cancelled then
		assert(State.Console).Error("The Snowbear didn't show up")
	end

	return snowbear ~= nil
end

Manager.Add("snowbear", function(): boolean
	if not snowbear then
		const summoned = summon()
		if summoned == nil then
			return true
		elseif not summoned then
			return false
		end
	end

	const console = assert(State.Console)
	console.Status(true, "Fighting", NAME)

	const finished = BossFight.Fight({
		Name = NAME,
		Radius = 22,
		Range = 28,
		GetTargets = get_targets,
	})

	if snowbear and snowbear.Parent then
		return false
	end

	snowbear = nil

	if os.clock() - spawned_at >= MELT_TIME then
		console.Log("The Snowbear melted")
	elseif finished and last_pos then
		console.Log("Defeated the Snowbear")
		BossFight.Loot(last_pos)
	end

	return false
end, nil, { "Passive" })

const function refresh()
	BeesmasToy.Reset(NAME)
	Manager.Cancel("snowbear", StateConfig.snowbear, State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("snowbear", refresh)

return nil
