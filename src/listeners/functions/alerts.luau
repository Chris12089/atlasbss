const State = require("@s/state")
const Events = require("@s/remotes").Events

const StateHooks = require("@s/listeners/state")
const Hooks = StateHooks.List
const Items = StateHooks.Items

const func = getconnections(Events.ReceiveAlert.OnClientEvent)[1].Function
local original: (...unknown) -> ...unknown

const function on_event(text: string, ...: unknown): ...unknown
	if text == "The Gummy Bee wants Gumdrops" then
		Items.GummyBee = os.clock()

		task.spawn(function()
			const root = State.Root
			const claimer = workspace.Toys:FindFirstChild("Gummy Bee Claimer")
			const platform = if claimer then claimer:FindFirstChild("Platform") else nil

			if platform and platform:IsA("BasePart") then
				while (root.Position - platform.Position).Magnitude < 50 do
					task.wait(1)
				end
			end

			Items.GummyBee = nil
		end)
	end

	return original(text, ...)
end

if func then
	original = hookfunction(func, newcclosure(on_event))
	Hooks[func] = true
end
return true
