const Types = require("@s/types")
const Manager = require("@s/core/manager")
const State = require("@s/state")
const Context = State.Context

const Config = require("@s/core/config")
const StateConfig = Config.State

const Remotes = require("@s/remotes")
const Move = require("@s/movement").Move
const Nectars = require("@s/utils/constants/planters/nectars")

const Services = require("@s/services")
const WaitWhile = Services.WaitWhile

const ReplicatedStorage = game:GetService("ReplicatedStorage")
const LocalNectarCondenser = require(ReplicatedStorage:WaitForChild("LocalNectarCondenser"))
const ClientStatTools = require(ReplicatedStorage:WaitForChild("ClientStatTools"))

const NECTAR_COST: number = LocalNectarCondenser.NECTAR_COST
const USE_COOLDOWN: number = LocalNectarCondenser.USE_COOLDOWN

const NECTAR_VIAL_CAP = 10
const BEES_REQUIRED = 35

const CHECK_INTERVAL = 60
const RETRY_COOLDOWN = 120

local next_check = 0
local next_use = 0

-- Returns true/false from ClientStatTools.CheckCooldown, or nil if unavailable.
const function server_ready(): boolean?
	const ok, ready = pcall(function()
		return Remotes.SecureCall(
			ClientStatTools.CheckCooldown,
			ReplicatedStorage.ClientStatTools,
			"NectarCondenser",
			USE_COOLDOWN
		)
	end)

	if ok and type(ready) == "boolean" then
		return ready
	end

	return nil
end

const function is_cooldown_ready(): boolean
	if os.clock() < next_use then
		return false
	end

	return server_ready() ~= false
end

const function get_ready_nectars(data: Types.ClientStatCache): { string }
	const ready: { string } = {}
	const whitelist = StateConfig.condenser_nectars or {}

	if not next(whitelist) then
		return ready
	end

	const now = workspace:GetServerTimeNow()
	for _, nectar in Nectars do
		if whitelist[nectar] ~= true then
			continue
		end

		-- Game UI blocks converting a type when 10+ vials of it are owned
		if (data.Eggs[(nectar .. "Vial") :: Types.EggTypeName] or 0) >= NECTAR_VIAL_CAP then
			continue
		end

		const tile = Remotes.GetBuffTile(nectar .. " Nectar")
		const remaining = if tile then tile.TimerDur - (now - tile.TimerStart) else 0
		if remaining >= NECTAR_COST then
			table.insert(ready, nectar)
		end
	end

	return ready
end

const function contains(list: { string }, value: string): boolean
	for _, item in list do
		if item == value then
			return true
		end
	end

	return false
end

Manager.Add("nectar_condenser", function(context)
	const now = os.clock()
	if now < next_check or now < next_use or not StateConfig.condenser then
		return true
	end

	next_check = now + CHECK_INTERVAL

	if State.Bees < BEES_REQUIRED or not is_cooldown_ready() then
		return true
	end

	if #get_ready_nectars(Remotes.Cache()) == 0 then
		return true
	end

	const toy = workspace.Toys:FindFirstChild("Nectar Condenser")
	const platform = if toy then toy:FindFirstChild("Platform") else nil
	if not platform or not platform:IsA("BasePart") then
		return true
	end

	const console = assert(State.Console)
	console.Status(nil, "Doing Nectar Condenser")

	if not Move(platform.Position, "Nectar Condenser") then
		if not context.Cancelled then
			next_check = os.clock() + RETRY_COOLDOWN
			console.Warn("Failed to reach the Nectar Condenser")
		end

		return false
	end

	for _, nectar in get_ready_nectars(Remotes.Cache()) do
		if Context.Cancelled or not StateConfig.condenser then
			break
		end

		-- Re-check after moving / after previous conversions in this pass
		if not contains(get_ready_nectars(Remotes.Cache()), nectar) or not is_cooldown_ready() then
			continue
		end

		Remotes.Event.NectarCondenser(nectar)
		next_use = os.clock() + USE_COOLDOWN + 0.5

		local started = true
		if server_ready() ~= nil then
			-- Server cooldown becomes active once the conversion is accepted
			started = WaitWhile(function()
				return not Context.Cancelled and server_ready() ~= false
			end, 5)
		else
			task.wait(0.5)
		end

		if Context.Cancelled then
			return false
		end

		if started then
			console.Status(nil, "Converted", nectar .. " Nectar")
		else
			console.Warn("Nectar Condenser did not start, stopping pass")
			break
		end
	end

	return not Context.Cancelled
end, { "Passive" })

const function refresh()
	next_check = 0
	next_use = 0
	Manager.Cancel("nectar_condenser", StateConfig.condenser, State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("condenser", refresh)
Config.OnChange("condenser_nectars", refresh)
return nil
