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

const RUNE_LABELS: { read [string]: string } = {
	["Sunflower Field"] = "rune_sunflower",
	["Rose Field"] = "rune_rose",
	["Bamboo Field"] = "rune_bamboo",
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

const function update_rune_label(field: string, id: string)
	const update = GetUpdateEvent(id)
	if not update then
		return
	end

	local text = "no rune"
	for _, rune in RuneBucket do
		--natural runes can be next to the one that's always there
		if rune.Entry.Field == field and (text == "no rune" or Runes.GetStatus(rune) == "ready") then
			text = Runes.GetText(rune)
		end
	end

	update(`{field}: {text}`)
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

Tasks.Add("runes", function()
	while true do
		for field, id in RUNE_LABELS do
			update_rune_label(field, id)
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

		task.wait(1)
	end
end)
return nil
