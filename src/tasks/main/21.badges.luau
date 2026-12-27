const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const State = require("@s/state")
const Badges = require("@s/features/badges")
const Remotes = require("@s/remotes")

const claims: { [string]: number? } = {}
local next_refresh = 0

Manager.Add("badges", function(context)
	if not Config.State.badges_claim or os.clock() < next_refresh then
		return true
	end
	const data = Remotes.Cache()
	const sets = Remotes.Badges.GetOrderedSets()
	const list = Badges.Claimable(Config.State, sets, function(name)
		return Remotes.Badges.GetSetData(name, data)
	end)
	for _, name in list do
		const last = claims[name]
		if last and os.clock() - last < 15 then
			continue
		end
		claims[name] = os.clock()
		Remotes.Event.BadgeEvent("Collect", name)
		const console = State.Console
		if console then
			console.Log("Claiming badge:", name)
		end
	end
	next_refresh = os.clock() + 5
	return not context.Cancelled
end)

const function refresh()
	next_refresh = 0
	table.clear(claims)
	Manager.Cancel("badges", Config.State.badges_claim, State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("badges_claim", refresh)
return nil
