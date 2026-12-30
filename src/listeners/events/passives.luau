const Types = require("@s/types")
const Remotes = require("@s/remotes")
const Events = Remotes.Events
const GetBuffInfo = Remotes.GetBuffInfo
const Listeners = require("@s/core/listeners")

const StateConfig = require("@s/core/config").State
const Items = require("@s/listeners/state").Items

const Manager = require("@s/core/manager")
const CancelTask2 = Manager.CancelTask2

local lineup_ready, lineup_tight = false, false

const function cancel_lineup()
	if not StateConfig.xflame then
		lineup_ready, lineup_tight = false, false
		return
	end

	const xflame = Items.XFlame
	const scorching = Items.Scorching
	const ready = xflame ~= nil
		and xflame >= 18
		and (GetBuffInfo("Scorching Star Aura") ~= nil or scorching ~= nil and scorching >= StateConfig.xflame_tokens)
	const tight = ready and xflame ~= nil and xflame >= 22

	if ready and (not lineup_ready or tight and not lineup_tight) then
		CancelTask2("xflamelineup")
	end

	lineup_ready = ready
	lineup_tight = tight
end

const function on_event(passives: { [string]: Types.PassiveData? })
	for passive, data in passives do
		if passive == "X-Flame" then
			const action = data.Action

			if action == "Use" then
				Items.XFlame = nil
				Items.XFlameActive = os.clock() + 12
				lineup_ready, lineup_tight = false, false
				CancelTask2("xflame")
			elseif action == "Update" then
				Items.XFlame = data.Values[1]
				cancel_lineup()
			elseif action == "Remove" then
				Items.XFlame = nil
				lineup_ready, lineup_tight = false, false
			end
		elseif passive == "Scorching Star" then
			const action = data.Action

			if action == "Update" then
				Items.Scorching = data.Values[1]
				cancel_lineup()
			elseif action == "Remove" or action == "Use" then
				Items.Scorching = nil
				cancel_lineup()
			end
		end
	end
end

return function()
	const enabled = StateConfig.scorching or StateConfig.xflame

	Manager.EnabledTasks.xflame = StateConfig.scorching or nil
	Manager.EnabledTasks.xflamelineup = StateConfig.xflame or nil

	if enabled and not Listeners.Get("passives") then
		const event = Events.PlayerAbilityEvent.OnClientEvent
		Listeners.Add("passives", event:Connect(on_event))
	elseif not enabled then
		Items.XFlame = nil
		Items.XFlameActive = nil

		Items.Scorching = nil
		lineup_ready, lineup_tight = false, false

		Listeners.Disconnect("passives")
	end
end
