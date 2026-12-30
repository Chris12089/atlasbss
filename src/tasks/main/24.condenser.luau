const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const StateConfig = Config.State

const State = require("@s/state")
const Context = State.Context
const WaitWhile = require("@s/services").WaitWhile

const Remotes = require("@s/remotes")
const Reach = require("@s/features/reach")
const GetNectarHours = require("@s/features/planters").GetNectarHours
const Nectars = require("@s/utils/constants/planters/nectars")
const Core = require("@s/features/condenser_core")

const NAME = "Nectar Condenser"
const CHECK_SECONDS = 60
const RETRY_SECONDS = 600
const WAIT_SECONDS = 6

const function vials_of(name: string): number
	return Remotes.Cache().Eggs[name .. "Vial"] or 0
end

const function pick(): string?
	const hours: { [string]: number? }, vials: { [string]: number? } = {}, {}
	for _, name in Nectars do
		hours[name] = GetNectarHours(name)
		vials[name] = vials_of(name)
	end
	return Core.Pick(StateConfig.condenser_nectars :: any, hours, vials, StateConfig.condenser_keep)
end

local next_check = 0
Manager.Add("condenser", function()
	if os.clock() < next_check then
		return true
	end
	next_check = os.clock() + CHECK_SECONDS

	const wanted = pick()
	const toy = workspace.Toys:FindFirstChild(NAME)
	const platform = if toy then toy:FindFirstChild("Platform") else nil
	if not wanted or not platform or not platform:IsA("BasePart") then
		return true
	end

	const console = assert(State.Console)
	console.Status(true, "Making a", wanted, "Vial")
	if not Reach(platform.Position + Vector3.new(0, 3, 0), NAME) then
		next_check = os.clock() + if Context.Cancelled then CHECK_SECONDS else RETRY_SECONDS
		return false
	end

	--the nectar can have run below the limit on the way
	if pick() ~= wanted then
		return false
	end

	const before = vials_of(wanted)
	Remotes.Event.NectarCondenser(wanted)
	WaitWhile(function()
		return not Context.Cancelled and vials_of(wanted) <= before
	end, WAIT_SECONDS)

	if vials_of(wanted) > before then
		console.Log("Made a", wanted, "Vial")
	elseif not Context.Cancelled then
		console.Warn("Could not make a", wanted, "Vial, next try in 10 minutes")
		next_check = os.clock() + RETRY_SECONDS
	end
	return false
end, nil, { "Passive" })

const function refresh()
	next_check = 0
	Manager.Cancel("condenser", StateConfig.condenser, State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("condenser", refresh)
Config.OnChange("condenser_nectars", refresh)
Config.OnChange("condenser_keep", refresh)

return nil
