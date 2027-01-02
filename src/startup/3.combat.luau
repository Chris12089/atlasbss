const Tasks = require("@s/core/tasks")
const Manager = require("@s/core/manager")

const State = require("@s/state")
const Items = require("@s/listeners/state").Items

const Config = require("@s/core/config")
const StateConfig = Config.State
const GetUpdateEvent = Config.GetUpdateEvent

const Remotes = require("@s/remotes")
const GetMobCooldown = Remotes.GetMobCooldown
const RuneBucket = Remotes.Runes

const Runes = require("@s/features/runes")
const FormatTime = require("@s/utils/format").FormatTime

const BOSSES = {
	{ Name = "Commando Chick", Spawner = "Commando Chick", Update = GetUpdateEvent("boss_timer_commando") },
	{ Name = "Coconut Crab", Spawner = "CoconutCrab", Update = GetUpdateEvent("boss_timer_crab") },
	{ Name = "Tunnel Bear", Spawner = "TunnelBear", Update = GetUpdateEvent("boss_timer_tunnel") },
	{ Name = "King Beetle", Spawner = "King Beetle Cave", Update = GetUpdateEvent("boss_timer_kb") },
	{ Name = "Stump Snail", Spawner = "StumpSnail", Update = GetUpdateEvent("boss_timer_snail") },
}

const RUNES = {
	{ Field = "Sunflower Field", Update = GetUpdateEvent("rune_sunflower") },
	{ Field = "Rose Field", Update = GetUpdateEvent("rune_rose") },
	{ Field = "Bamboo Field", Update = GetUpdateEvent("rune_bamboo") },
}

const function get_text(remaining: number?): string
	if not remaining then
		return "?"
	end

	return if remaining > 0 then FormatTime(remaining) else "✅"
end

const function update_boss_timers()
	for _, boss in BOSSES do
		const update = boss.Update
		if update then
			update(`{boss.Name}: {get_text(GetMobCooldown(boss.Spawner))}`)
		end
	end
end

const function get_rune_text(field: string): string
	local text = "no rune"
	for _, rune in RuneBucket do
		--natural runes can be next to the one that's always there
		if rune.Entry.Field == field and (text == "no rune" or Runes.GetStatus(rune) == "ready") then
			text = Runes.GetText(rune)
		end
	end

	return text
end

const alerted: { [number]: boolean? } = {}

const function alert_runes()
	for id in alerted do
		if not RuneBucket[id] then
			alerted[id] = nil
		end
	end

	for id, rune in RuneBucket do
		const status = Runes.GetStatus(rune)
		const waiting = status == "ready" or status == "no_match"

		if waiting and not alerted[id] then
			const notify = assert(State.Notify)
			notify(`Rune in {rune.Entry.Field or "?"}`, Runes.GetText(rune), { Type = "info", Duration = 15 })
		end

		--someone using it doesn't make it a new rune
		if status ~= "busy" then
			alerted[id] = waiting or nil
		end
	end
end

const function update_runes()
	for _, label in RUNES do
		const update = label.Update
		if update then
			update(`{label.Field}: {get_rune_text(label.Field)}`)
		end
	end

	if StateConfig.rune_alerts then
		alert_runes()
	else
		table.clear(alerted)
	end

	if StateConfig.runes and not Manager.EnabledTasks.runes and Runes.Find() then
		Manager.EnabledTasks.runes = true

		if not Items.SproutLooting and not Items.PuffshroomLooting then
			Manager.CancelTask1("runes")
		end
	end
end

Tasks.Add("combat_timers", function()
	while true do
		update_boss_timers()
		update_runes()
		task.wait(1)
	end
end)
return nil
