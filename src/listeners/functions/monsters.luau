const Types = require("@s/types")
const StateConfig = require("@s/core/config").State

const StateHooks = require("@s/listeners/state")
const Hooks = StateHooks.List
const KillTimes = StateHooks.Items.KillTime

const Events = require("@s/remotes").Events
const Webhook = require("@s/integrations/webhook")
const func = getconnections(Events.ServerMonsterEvent.OnClientEvent)[1].Function
local original: (Types.MonsterEventData, ...unknown) -> ...unknown

const bugs: { [string]: boolean? } = {
	Ladybug = true,
	["Rhino Beetle"] = true,
	Spider = true,
	Mantis = true,
	Scorpion = true,
	Werewolf = true,
	Aphid = true,
	["Armored Aphid"] = true,
	["Diamond Aphid"] = true,
	["Rage Aphid"] = true,
}
const bosses: { [string]: boolean? } = {
	["Coconut Crab"] = true,
	["King Beetle"] = true,
	["Stump Snail"] = true,
	["Tunnel Bear"] = true,
	["Giant Tunnel Bear"] = true,
	["Mondo Chick"] = true,
	["Commando Chick"] = true,
	["Stick Bug"] = true,
	Snowbear = true,
}

const function on_event(data: Types.MonsterEventData, ...: unknown): ...unknown
	const action = data.Action

	if action == "Kill" then
		const mob_type = data.MonsterType
		const amount = data.Amount or 1
		if bugs[mob_type] then
			Webhook.Stat("Total Bug Kills", amount)
		elseif bosses[mob_type] then
			Webhook.Stat("Total Boss Kills", amount)
		elseif mob_type == "Windy Bee" then
			Webhook.Stat("Total Windy Kills", amount)
		elseif string.find(mob_type, "Vicious Bee", 1, true) then
			Webhook.Stat("Total Vicious Kills", amount)
		end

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
