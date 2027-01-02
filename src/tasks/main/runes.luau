const Types = require("@s/types")
const Manager = require("@s/core/manager")

const State = require("@s/state")
const Context = State.Context

const Config = require("@s/core/config")
const StateConfig = Config.State

const Runes = require("@s/features/runes")
const RuneStatus = require("@s/features/runes/status")
const GetBagPercentage = require("@s/features/instant_convert").GetBagPercentage
const Guard = require("@s/utils/guard")
const WaitWhile = require("@s/services").WaitWhile

const Move = require("@s/movement").Move
const WalkTo = require("@s/movement/walk").WalkTo
const GetPath = require("@s/movement/pathfinding").GetPath
const Waypoints = require("@s/movement/pathfinding/mesh_data/waypoints")

const REACH = 12
const NODE_RANGE = 60
const MAX_PATHS = 5
const RETRY_COOLDOWN = 120
const ERROR_COOLDOWN = 3600
const EMPTY_BAG_COOLDOWN = 300

local empty_bag_at = 0

const function in_reach(pos: Vector3): boolean
	const diff = pos - State.Root.Position
	return math.abs(diff.Y) <= REACH and diff.X * diff.X + diff.Z * diff.Z <= REACH * REACH
end

const function get_spots(pos: Vector3): { Vector3 }
	const spots: { Vector3 } = {}

	for _, point in Waypoints do
		if (point - pos).Magnitude <= NODE_RANGE then
			table.insert(spots, point)
		end
	end

	table.sort(spots, function(a: Vector3, b: Vector3)
		return (a - pos).Magnitude < (b - pos).Magnitude
	end)

	return spots
end

const function walk_to_rune(pos: Vector3): boolean
	if in_reach(pos) then
		return true
	end

	const start = State.Root.Position
	const spots = get_spots(pos)

	for i = 1, math.min(MAX_PATHS, #spots) do
		const spot = spots[i]
		const path = GetPath(start, spot, StateConfig.cannon, StateConfig.jump_shortcuts)

		if path then
			if not Move(spot, "Rune", path) then
				return false
			end
			break
		end
	end

	if not in_reach(pos) and (State.Root.Position - pos).Magnitude <= NODE_RANGE then
		WalkTo(State.Humanoid, State.Root, pos, REACH - 1)
		State.Humanoid:Move(Vector3.zero, false)
	end

	return in_reach(pos)
end

const function should_empty_bag(rune: Types.Rune): boolean
	return StateConfig.convert_honey
		and os.clock() >= empty_bag_at
		and RuneStatus.ShouldEmptyBag(rune.View, GetBagPercentage(), workspace:GetServerTimeNow())
end

const function empty_bag(rune: Types.Rune)
	for _, entry in Manager.Fallback do
		if entry.Name == "convert" then
			entry.FN(Context, "the rune")
			break
		end
	end

	if not Context.Cancelled and should_empty_bag(rune) then
		empty_bag_at = os.clock() + EMPTY_BAG_COOLDOWN
	end
end

const function activate(rune: Types.Rune): boolean
	if not walk_to_rune(rune.Position) or Context.Cancelled or not Runes.Press(rune.ID) then
		return false
	end

	return WaitWhile(function()
		const current = Runes.Find(rune.ID)
		return current ~= nil and Runes.IsReady(current)
	end, 8)
end

const function run(): boolean
	const rune = Runes.Next()
	if not rune then
		Manager.EnabledTasks.runes = nil
		return true
	end

	if should_empty_bag(rune) then
		empty_bag(rune)
		return false
	end

	const console = assert(State.Console)
	console.Status(nil, `Activating the rune in {rune.Field}`)

	const ok, result = pcall(activate, rune)

	if not ok then
		Runes.Delay(rune.ID, ERROR_COOLDOWN)
		console.Error("The rune in", rune.Field, "caused an error:", result)
	elseif result then
		console.Log("Activated the rune in", rune.Field)
	elseif not Context.Cancelled then
		Runes.Delay(rune.ID, RETRY_COOLDOWN)
		console.Warn("Failed to activate the rune in", rune.Field)
	end

	return false
end

const function get_key(): unknown
	return "runes"
end

Manager.Add("runes", Guard("Auto Activate Runes", get_key, run))

Config.OnChange("runes", function(enabled)
	if not enabled then
		Manager.Cancel("runes", false, State.Task1, "Cancelled", true)
	end
end)
return nil
