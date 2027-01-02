const Types = require("@s/types")
const Manager = require("@s/core/manager")
const Tasks = require("@s/core/tasks")

const Config = require("@s/core/config")
const StateConfig = Config.State

const State = require("@s/state")
const Context = State.Context

const Items = require("@s/listeners/state").Items
const GetBuffInfo = require("@s/remotes").GetBuffInfo

const Services = require("@s/services")
const RunService = Services.RunService
const WaitWhile = Services.WaitWhile

const Field = require("@s/movement/field")
const Loot = require("@s/features/loot")
const Farm = require("@s/tasks").Farm

const FIELD = "Mountain Top Field"
const SPAWN_INTERVAL = 3600 --1 hour
const TIMEOUT = 900 --15 mins

const MAX_DEATHS = 3
local deaths = 0

const function get_time(): number
	return workspace:GetServerTimeNow() % SPAWN_INTERVAL
end

const function is_ready(): boolean
	if not Field.FieldNames[FIELD] then
		return false
	end

	const elapsed = get_time()

	if Items.Mondo then
		return deaths < MAX_DEATHS
			and TIMEOUT - elapsed <= StateConfig.mondo_time * 60
			and not GetBuffInfo("Mondo Chick Blessing")
	end

	deaths = 0
	return StateConfig.mondo_prep and (elapsed < 2 or SPAWN_INTERVAL - elapsed <= StateConfig.mondo_prep_time)
end

const function kill_mondo(mondo: Model): boolean
	const console = assert(State.Console)
	console.Status(nil, "Killing Mondo Chick")

	Field.Set(FIELD, true)
	const emote = mondo:FindFirstChild("Emote")

	const options: Types.Context = {
		SkipMask = true,
		SkipMats = true,
		SkipConvert = true,
		SkipSprinklers = true,
		SkipAvoidMobs = true,
		SkipStatus = true,
	}

	while mondo.Parent and RunService.Heartbeat:Wait() do
		if State.Humanoid.Health <= 0 then
			deaths += 1
			console.Warn(`Died to Mondo Chick ({deaths}/{MAX_DEATHS})`)

			WaitWhile(function()
				return State.Humanoid.Health <= 0
			end, 30)

			task.wait(1)
			Context.Cancelled = nil

			if not StateConfig.mondo or mondo.Parent and deaths >= MAX_DEATHS then
				return false
			end

			continue
		end

		if Context.Cancelled then
			return false
		end

		options.NoWait = emote ~= nil and emote:IsA("StringValue") and emote.Value ~= "Hide"
		Farm(options)
	end

	if get_time() < TIMEOUT then
		console.Log("Killed Mondo Chick")

		if StateConfig.mondo_loot then
			console.Status(nil, "Collecting Mondo Chick loot")
			Loot(FIELD, 10, 60)
		end
	else
		console.Warn("Mondo Chick got away")
	end

	return false --the next tasks would still have the options
end

Manager.Add("mondo", function(context)
	if not is_ready() then
		return true
	end

	const mondo = Items.Mondo
	if mondo then
		return kill_mondo(mondo)
	end

	const console = assert(State.Console)
	console.Status(nil, "Preparing to kill Mondo Chick")
	Field.Set(FIELD, true)

	context.SkipMask = true
	context.SkipConvert = true
	return "farm"
end)

const function interrupt_tasks()
	while task.wait(1) do
		if not Items.SproutLooting and not Items.PuffshroomLooting and is_ready() then
			Manager.CancelTask1("mondo")
		end
	end
end

const function refresh()
	deaths = 0
	Manager.Cancel("mondo", StateConfig.mondo, State.Task1, "Cancelled", true)

	if StateConfig.mondo then
		Tasks.Add("mondo_timer", interrupt_tasks)
	else
		Tasks.Cancel("mondo_timer")
	end
end

refresh()
Config.OnChange("mondo", refresh)
return nil
