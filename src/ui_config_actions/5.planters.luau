const Config = require("@s/core/config")
const State = require("@s/state")
const Rewards = require("@s/features/planter_rewards")
const Store = require("@s/features/planter_rewards_store")

Config.OnChange("planters_rewards_print_timers", function()
	const timers = Store.Timers()
	const now = Store.Now()
	const console = State.Console
	for _, entry in Rewards.List do
		const line =
			`{Rewards.DisplayName(entry.Planter)} — {entry.Name}: {Rewards.Status(entry, timers[entry.ID], now)}`
		if console then
			console.Log(line)
		else
			print(line)
		end
	end
end)

return true
