const Tasks = require("@s/core/tasks")
const GetUpdateEvent = require("@s/core/config").GetUpdateEvent

const GetMobCooldown = require("@s/remotes").GetMobCooldown
const FormatTime = require("@s/utils/format").FormatTime

const BOSSES = {
	{ Name = "Commando Chick", Spawner = "Commando Chick", Update = GetUpdateEvent("boss_timer_commando") },
	{ Name = "Coconut Crab", Spawner = "CoconutCrab", Update = GetUpdateEvent("boss_timer_crab") },
	{ Name = "Tunnel Bear", Spawner = "TunnelBear", Update = GetUpdateEvent("boss_timer_tunnel") },
	{ Name = "King Beetle", Spawner = "King Beetle Cave", Update = GetUpdateEvent("boss_timer_kb") },
	{ Name = "Stump Snail", Spawner = "StumpSnail", Update = GetUpdateEvent("boss_timer_snail") },
}

const function get_text(remaining: number?): string
	if not remaining then
		return "?"
	end

	return if remaining > 0 then FormatTime(remaining) else "✅"
end

Tasks.Add("boss_timers", function()
	while true do
		for _, boss in BOSSES do
			const update = boss.Update
			if update then
				update(`{boss.Name}: {get_text(GetMobCooldown(boss.Spawner))}`)
			end
		end

		task.wait(1)
	end
end)
return nil
