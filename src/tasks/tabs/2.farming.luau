const Types = require("@s/types")
const Tasks = require("@s/core/tasks")
const Manager = require("@s/core/manager")

const Config = require("@s/core/config")
const StateConfig = Config.State

const State = require("@s/state")
const Context = State.Context

const Remotes = require("@s/remotes")
const SecureCall = Remotes.SecureCall

const LocalCollect = Remotes.LocalCollect
const Mask = require("@s/services").ReplicatedStorage.ClickManager

const function autofarm(value: Types.ConfigValue?)
	Context.Cancelled = true

	if type(value) == "boolean" then
		Manager.Cancel("sprinklers", value, State.Task2, "Cancelled2", true)
	end

	if value and not Tasks.Get("autodig") then
		Tasks.Add("autodig", function()
			while true do
				if State.StopDig then
					task.wait(0.1)
					continue
				end

				SecureCall(LocalCollect.Run, Mask)
				const t = SecureCall(LocalCollect.GetCollectorCooldown, Mask)
				task.wait(t)
			end
		end)
	elseif not value then
		Tasks.Cancel("autodig")
	end
end

Config.OnChange("autofarm", autofarm)
autofarm(StateConfig.autofarm)

return true
