const Types = require("@s/types")
const Events = require("@s/remotes").Events

const Items = require("@s/listeners/state").Items
const Listeners = require("@s/core/listeners")

const Manager = require("@s/core/manager")
const CancelTask2 = Manager.CancelTask2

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
				CancelTask2("xflamelineup")
			elseif action == "Remove" then
				Items.XFlame = nil
			end
		elseif passive == "Scorching Star" then
			const action = data.Action

			if action == "Update" then
				Items.Scorching = data.Values[1]
				CancelTask2("xflamelineup")
			elseif action == "Remove" or action == "Use" then
				Items.Scorching = nil
			end
		end
	end
end

return function(enabled: boolean)
	if enabled and not Listeners.Get("passives") then
		const event = Events.PlayerAbilityEvent.OnClientEvent
		Listeners.Add("passives", event:Connect(on_event))
	else
		Items.XFlame = nil
		Items.XFlameActive = nil

		Items.Scorching = nil
		Items.ScorchingActive = nil

		Manager.EnabledTasks.xflame = nil
		Manager.EnabledTasks.xflamelineup = nil
		Listeners.Disconnect("passives")
	end
end
