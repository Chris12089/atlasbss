const Types = require("@s/types")
const StateConfig = require("@s/core/config").State
const Events = require("@s/remotes").Events

const Items = require("@s/listeners/state").Items
const Listeners = require("@s/core/listeners")

const Manager = require("@s/core/manager")
const CancelTask2 = Manager.CancelTask2

const function cancel_lineup()
	if StateConfig.xflame then
		CancelTask2("xflamelineup")
	end
end

const function on_event(passives: { [string]: Types.PassiveData? })
	for passive, data in passives do
		if passive == "X-Flame" then
			const action = data.Action

			if action == "Use" then
				Items.XFlame = nil
				Items.XFlameActive = os.clock() + 12
				CancelTask2("xflame")
			elseif action == "Update" then
				Items.XFlame = data.Values[1]
				cancel_lineup()
			elseif action == "Remove" then
				Items.XFlame = nil
			end
		elseif passive == "Scorching Star" then
			const action = data.Action

			if action == "Update" then
				Items.Scorching = data.Values[1]
				cancel_lineup()
			elseif action == "Remove" or action == "Use" then
				Items.Scorching = nil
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
		Items.ScorchingActive = nil

		Listeners.Disconnect("passives")
	end
end
