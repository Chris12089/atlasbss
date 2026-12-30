const Config = require("@s/core/config")
const Manager = require("@s/core/manager")

const State = require("@s/state")
const Badges = require("@s/features/badges")
const Remotes = require("@s/remotes")
const WaitWhile = require("@s/services").WaitWhile

const CHECK_INTERVAL = 1
const CLAIM_TIMEOUT = 3
const RETRY_COOLDOWN = 60

local next_check = 0
const retry_at: { [string]: number? } = {}

Manager.Add("badges", function(context)
	if os.clock() < next_check then
		return true
	end

	const console = assert(State.Console)

	for name in Remotes.BadgeSets do
		const data = Remotes.GetBadgeData(name, Remotes.Cache())
		if not data or not data.Collectible or os.clock() < (retry_at[name] or 0) then
			continue
		end

		const tier = data.LastTier
		console.Status(nil, "Claiming", name, "badge")
		Remotes.Event.BadgeEvent("Collect", name)

		WaitWhile(function()
			const badges = Remotes.Cache().Badges
			return not context.Cancelled and (badges and badges[name]) == tier
		end, CLAIM_TIMEOUT)

		if context.Cancelled then
			return false
		end

		const badges = Remotes.Cache().Badges
		if (badges and badges[name]) == tier then
			console.Error("Failed to claim", name, "badge")
			retry_at[name] = os.clock() + RETRY_COOLDOWN
		end

		Badges.Reset()
	end

	next_check = os.clock() + CHECK_INTERVAL
	return true
end)

const function refresh()
	next_check = 0
	table.clear(retry_at)
	Manager.Cancel("badges", Config.State.badges_claim, State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("badges_claim", refresh)

return nil
