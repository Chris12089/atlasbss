const Types = require("@s/types")
const Tasks = require("@s/core/tasks")
const Manager = require("@s/core/manager")

const State = require("@s/state")
const Items = require("@s/listeners/state").Items

const Config = require("@s/core/config")
const StateConfig = Config.State
const GetUpdateEvent = Config.GetUpdateEvent

const Runes = require("@s/features/runes")
const RuneStatus = require("@s/features/runes/status")

const GetMobCooldown = require("@s/remotes").GetMobCooldown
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

const function update_rune_labels(list: { Types.Rune }?, now: number)
	for field, id in RUNE_LABELS do
		local shown: Types.Rune?

		for _, rune in list or {} do
			if rune.Field == field and (not shown or RuneStatus.Better(rune.View, shown.View, now)) then
				shown = rune
			end
		end

		const update = GetUpdateEvent(id)
		if update then
			const text = if not list then "?" elseif shown then RuneStatus.Text(shown.View, now) else "no rune"
			update(`{field}: {text}`)
		end
	end
end

const alerted: { [number]: boolean? } = {}

const function alert_runes(list: { Types.Rune }, now: number)
	const active: { [number]: boolean? } = {}

	for _, rune in list do
		const status = RuneStatus.Get(rune.View, now)
		if status == "cooldown" or status == "expired" then
			continue
		end

		active[rune.ID] = true
		if status == "busy" or alerted[rune.ID] then
			continue
		end

		alerted[rune.ID] = true
		const notify = assert(State.Notify)
		notify(`Rune in {rune.Field}`, RuneStatus.Text(rune.View, now), { Type = "info", Duration = 15 })
	end

	for id in alerted do
		if not active[id] then
			alerted[id] = nil
		end
	end
end

const function check_runes()
	const list = Runes.List()
	const now = workspace:GetServerTimeNow()
	update_rune_labels(list, now)

	if not StateConfig.rune_alerts then
		table.clear(alerted)
	elseif list then
		alert_runes(list, now)
	end

	if StateConfig.runes and not Manager.EnabledTasks.runes and list and Runes.Next(list) then
		Manager.EnabledTasks.runes = true

		if not Items.SproutLooting and not Items.PuffshroomLooting then
			Manager.CancelTask1("runes")
		end
	end
end

Tasks.Add("runes", function()
	local reported = false

	while true do
		const ok, err = pcall(check_runes)

		if not ok then
			update_rune_labels(nil, 0)

			const console = State.Console
			if console and not reported then
				reported = true
				console.Error("Could not read the runes:", err)
			end
		end

		task.wait(if ok then 1 else 10)
	end
end)
return nil
