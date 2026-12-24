const Types = require("@s/types")
const StateConfig = require("@s/core/config").State

const StateHooks = require("@s/listeners/state")
const Hooks = StateHooks.List
const KillTimes = StateHooks.Items.KillTime

const Events = require("@s/remotes").Events
const func = getconnections(Events.ServerMonsterEvent.OnClientEvent)[1].Function
local original: (Types.MonsterEventData, ...unknown) -> ...unknown

const function on_event(data: Types.MonsterEventData, ...: unknown): ...unknown
	const action = data.Action

	if action == "Kill" then
		--[[ if webhook then
			const mob_type = data.MonsterType
			const amount = data.Amount or 1

			if whilelist[mobtype] then
				webhook.stats["Total Bug Kills"] += amount
			elseif bosswhitelist[mobtype] then
				webhook.stats["Total Boss Kills"] += amount
			elseif mobtype == "Windy Bee" then
				webhook.stats["Total Windy Kills"] += amount
			elseif string.find(mobtype, "Vicious Bee", 1, true) then
				webhook.stats["Total Vicious Kills"] += amount
			end
		end ]]

		const spawner = data.Spawner
		const kill_time = data.KillTime

		if spawner and kill_time then
			KillTimes[spawner] = kill_time
		end
	elseif action == "Damage" and StateConfig.hide_main then
		return
	end

	return original(data, ...)
end

if func then
	original = hookfunction(func, newcclosure(on_event))
	Hooks[func] = true
end

return true
