const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const State = require("@s/state")
const Services = require("@s/services")
const Player = Services.LocalPlayer
const Movement = require("@s/movement")
const Remotes = require("@s/remotes")
const Amulets = require("@s/features/amulets")

local next_roll = 0
local warned = false

Manager.Add("amulets", function(context)
	if not Config.State.star_amulet then
		return true
	end
	const now = os.clock()
	if Amulets.Pending(now) or now < next_roll then
		return true
	end
	if not Config.State.cannon then
		next_roll = now + 15
		return true
	end
	const data = Remotes.Cache()
	const rbc = if data.RoboChallenges then data.RoboChallenges.ActiveChallenge else nil
	if
		Config.State.rbc_enabled
		and rbc
		and rbc.RoundState
		and rbc.RoundState ~= "Complete"
		and rbc.RoundState ~= "Lost"
	then
		return true
	end
	const generators = Amulets.Generators(workspace.Toys)
	const gifted = Remotes.StatTools.GetDiscoveredGiftedTypesCount(data)
	const double = Config.State.star_amulet_double
	const generator = Amulets.ChooseGenerator(generators, gifted, Amulets.Honey(data, Player), double)
	if not generator or not generator.Instance then
		next_roll = now + 15
		return true
	end
	if not Amulets.Possible(generator) then
		if not warned and State.Notify then
			State.Notify(
				"Star Amulet",
				"The selected criteria cannot roll on this generator tier.",
				{ Type = "warning" }
			)
			warned = true
		end
		next_roll = now + 15
		return true
	end
	const old = if data.Amulets then data.Amulets.Star else nil
	const group = Amulets.Group(generator.Type)
	if old and group and not Amulets.HasCriteria(group) and Amulets.Tier(generator.Type) <= Amulets.Tier(old.Type) then
		next_roll = now + 15
		return true
	end
	const toy = generator.Instance
	const busy = toy:FindFirstChild("Busy")
	if busy and busy:IsA("BoolValue") and busy.Value then
		next_roll = now + 15
		return true
	end
	const cooldown = generator.Cooldown or 0
	const last = data.ToyTimes[generator.Name]
	if last and cooldown > 0 and math.floor(workspace:GetServerTimeNow()) - last < cooldown then
		next_roll = now + math.min(15, cooldown - (math.floor(workspace:GetServerTimeNow()) - last))
		return true
	end
	const platform = toy:FindFirstChild("Platform")
	if not platform or not platform:IsA("BasePart") then
		next_roll = now + 15
		return true
	end
	if not Movement.Move(platform.Position, generator.Name) then
		next_roll = now + 15
		return not context.Cancelled
	end
	if context.Cancelled then
		return false
	end
	const current = Remotes.Cache()
	if Amulets.Honey(current, Player) < Amulets.GeneratorCost(generator, double) then
		next_roll = now + 15
		return true
	end
	const text, color = Remotes.Button("Toys", true, Player, toy)
	if not text or color == "Red" then
		next_roll = now + 15
		return true
	end
	const console = State.Console
	if console then
		console.Status(true, "Rolling", generator.Type)
	end
	Amulets.MarkRoll(now)
	next_roll = now + 5
	Remotes.Button("Toys", false, Player, toy)
	return true
end, nil, { "Passive" })

const function refresh()
	next_roll = 0
	warned = false
	Manager.Cancel("amulets", Config.State.star_amulet, State.Task1, "Cancelled", true)
	if not Config.State.star_amulet then
		Amulets.ClearRoll()
	end
end

refresh()
if Config.State.star_amulet then
	Config.RunAction("star_amulet_refresh")
end
Config.OnChange("star_amulet", function()
	refresh()
	if Config.State.star_amulet then
		Config.RunAction("star_amulet_refresh")
	end
end)
Config.OnChange("star_amulet_double", refresh)
Config.OnChange("cannon", refresh)
for _, key in { "amulet_star_stats", "amulet_star_passives", "amulet_star_all", "amulet_star_min" } do
	Config.Subscribe(key, function()
		next_roll = 0
		warned = false
	end)
end

return nil
