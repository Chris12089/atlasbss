const Config = require("@s/core/config")
const Tasks = require("@s/core/tasks")
const GetMobCooldown = require("@s/remotes").GetMobCooldown

const BOSSES = {
	{ Label = "Commando Chick", ID = "boss_timer_commando", Spawner = "Commando Chick" },
	{ Label = "Coconut Crab", ID = "boss_timer_crab", Spawner = "CoconutCrab" },
	{ Label = "Tunnel Bear", ID = "boss_timer_tunnel", Spawner = "TunnelBear" },
	{ Label = "King Beetle", ID = "boss_timer_kb", Spawner = "King Beetle Cave", AltSpawner = "KingBeetle" },
	{ Label = "Stump Snail", ID = "boss_timer_snail", Spawner = "StumpSnail" },
}

const function format_time(seconds: number): string
	if seconds <= 0 then
		return "Ready"
	end

	const total = math.floor(seconds)
	const hours = math.floor(total / 3600)
	const minutes = math.floor((total % 3600) / 60)
	const secs = total % 60

	if hours > 0 then
		return string.format("%dh %dm %ds", hours, minutes, secs)
	elseif minutes > 0 then
		return string.format("%dm %ds", minutes, secs)
	end

	return string.format("%ds", secs)
end

Tasks.Add("boss_timers", function()
	while true do
		for _, boss in BOSSES do
			const update = Config.GetUpdateEvent(boss.ID)
			if update then
				local remaining = GetMobCooldown(boss.Spawner)
				if remaining == nil and boss.AltSpawner then
					remaining = GetMobCooldown(boss.AltSpawner)
				end
				const text = if remaining ~= nil then format_time(remaining) else "?"
				update(`{boss.Label}: {text}`)
			end
		end

		task.wait(1)
	end
end)

return true
