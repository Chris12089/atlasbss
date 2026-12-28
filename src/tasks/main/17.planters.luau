const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const StateConfig = Config.State

const State = require("@s/state")
const Context = State.Context

const Services = require("@s/services")
const WaitWhile = Services.WaitWhile

const Remotes = require("@s/remotes")

const Field = require("@s/movement/field")
const Reach = require("@s/features/reach")
const Loot = require("@s/features/loot")

const Core = require("@s/features/planters_core")
const Planters = require("@s/features/planters")

const CHECK_SECONDS = 2
const RETRY_SECONDS = 120
const LOOT_MAX_SECONDS = 20
const PLACE_COOLDOWN = 3.5

const memory: any = { LastField = {} }
const blocked_until: { [string]: number? } = {}
local next_check, last_placed = 0, 0

const function get_blocked(): { [string]: boolean? }
	const now = os.clock()
	const blocked = {}
	for key, stamp in blocked_until do
		if stamp and stamp > now then
			blocked[key] = true
		else
			blocked_until[key] = nil
		end
	end
	return blocked
end

const function harvest(action: any): boolean
	const planter = Planters.Read(action.ID)
	if not planter then
		return true
	end

	const console = assert(State.Console)
	const name = Core.DisplayName(action.Type)
	const percent = string.format("%.1f%%", planter.GrowthPercent * 100)
	console.Status(nil, "Harvesting", name, "in", action.Field or "?")

	if not Reach(planter.Pos, action.Field) then
		return false
	end

	--same order as the game's own prompt
	planter.Collected = true
	const sent, message = pcall(function()
		Remotes.Event.PlanterModelCollect(action.ID)
	end)
	if not sent then
		planter.Collected = nil
		console.Error("Could not harvest", name, tostring(message))
		return false
	end

	WaitWhile(function()
		return Planters.Read(action.ID) ~= nil
	end, 8)

	const left = Planters.Read(action.ID)
	if left then
		left.Collected = nil
		console.Error("Could not harvest", name)
		return false
	end

	console.Log("Harvested", name, "at", percent, "in", action.Field or "?")
	--the harvest worked, whatever happens while picking up the tokens
	if action.Field then
		Loot(action.Field, LOOT_MAX_SECONDS, 3)
	end
	return true
end

const function plant(action: any): boolean
	const console = assert(State.Console)
	const name = Core.DisplayName(action.Type)
	const field = action.Field
	console.Status(nil, "Planting", name, "in", field)

	Field.Set(field)
	if Field.Find(State.Root.Position) ~= field then
		local target = assert(State.FieldPosition)
		if field == "Coconut Field" then
			target += Vector3.new(0, 0, -10)
		end

		if not Reach(target, field) or Field.Find(State.Root.Position) ~= field then
			return false
		end
	end

	const wait_left = PLACE_COOLDOWN - (os.clock() - last_placed)
	if wait_left > 0 then
		WaitWhile(function()
			return not Context.Cancelled
		end, wait_left)
	end
	if Context.Cancelled then
		return false
	end

	last_placed = os.clock()
	Remotes.Event.PlayerActivesCommand({ Name = name })

	const function missing(): boolean
		for _, planted in Planters.World({}).Planted do
			if planted.Type == action.Type then
				return false
			end
		end
		return true
	end

	WaitWhile(function()
		return missing()
	end, 6)

	if missing() then
		console.Error("Could not plant", name, "in", field)
		return false
	end

	console.Log("Planted", name, "in", field)
	if action.Slot then
		memory.LastField[action.Slot] = field
	end
	return true
end

Manager.Add("planters", function(context)
	if os.clock() < next_check then
		return true
	end
	next_check = os.clock() + CHECK_SECONDS

	const world = Planters.World(get_blocked())
	Planters.UpdateLabels(world)

	const action: any = Core.Next(StateConfig :: any, world, memory)
	if not action then
		return true
	end

	const done = if action.Kind == "harvest" then harvest(action) else plant(action)
	if not done and not context.Cancelled then
		blocked_until[`{action.Type}|{action.Field}`] = os.clock() + RETRY_SECONDS
	end

	--go straight on to the next planter instead of walking back to the main field first
	next_check = 0
	return false
end, nil, { "Passive" })

const function refresh()
	next_check = 0
	table.clear(blocked_until)
	if not StateConfig.planters_enabled then
		Planters.ClearLabels()
	end
	Manager.Cancel("planters", StateConfig.planters_enabled, State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("planters_enabled", refresh)
Config.OnChange("planters_method", refresh)

return nil
