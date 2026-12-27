const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const State = require("@s/state")
const Field = require("@s/movement/field")
const Boosters = require("@s/features/boosters")
const Remotes = require("@s/remotes")
const Toys = require("@s/features/toys")

local next_wake = 0
const attempts: { [string]: number? } = {}

const function field(): string?
	const current = Field.Find(State.Root.Position)
	if current and Boosters.FieldAllowed(Config.State, current) then
		return current
	end
	return if Config.State.field
			and Field.FieldNames[Config.State.field]
			and Boosters.FieldAllowed(Config.State, Config.State.field)
		then Config.State.field
		else nil
end

const function tile(name: string): Boosters.Tile?
	return Remotes.GetBuffTile(name)
end

Manager.Add("boosters", function(context)
	if not Config.State.boosters_enabled or os.clock() < next_wake then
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
	const now = workspace:GetServerTimeNow()
	const target = field()
	if not target then
		next_wake = os.clock() + 15
		return true
	end
	const current_tile = tile(target .. " Boost")
	const current_stack = Boosters.Stack(current_tile, now)
	const wanted = Config.State.boosters_wanted
	if current_stack < (if type(wanted) == "number" then wanted else 1) then
		const toy_name = Boosters.Toy(Config.State, target, data.ToyTimes, now)
		if toy_name then
			const toy = workspace.Toys:FindFirstChild(toy_name)
			const platform = if toy then toy:FindFirstChild("Platform") else nil
			if toy and platform and platform:IsA("BasePart") and Toys.GetCooldown(toy_name, toy, data) <= 0 then
				const last = attempts[toy_name]
				if not last or os.clock() - last >= 30 then
					attempts[toy_name] = os.clock()
					if not Toys.DoToy(toy_name, { Instance = toy, Position = platform.Position }) then
						return false
					end
				end
			end
		end
	end
	const recent = data.PlayerActiveTimes
	if
		Field.Find(State.Root.Position) == target and Boosters.Required(Config.State, target, data.ToyTimes, tile, now)
	then
		const name = if Boosters.Glitter(Config.State, target, current_tile, data.Eggs, recent, now)
			then "Glitter"
			else Boosters.Dice(Config.State, target, current_tile, data.Eggs, recent, now)
		if name then
			const last = attempts[name]
			if not last or os.clock() - last >= 5 then
				attempts[name] = os.clock()
				Remotes.Event.PlayerActivesCommand({ Name = name :: any })
				const console = State.Console
				if console then
					console.Log("Using booster:", name)
				end
			end
		end
	end
	next_wake = os.clock() + 5
	return not context.Cancelled
end, nil, { "Passive" })

const function refresh()
	next_wake = 0
	table.clear(attempts)
	Manager.Cancel("boosters", Config.State.boosters_enabled, State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("boosters_enabled", refresh)
Config.OnChange("boosters_allowed", refresh)
Config.OnChange("boosters_fields_bl", refresh)
Config.OnChange("boosters_wanted", refresh)
return nil
