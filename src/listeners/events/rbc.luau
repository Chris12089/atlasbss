const Context = require("@s/state").Context
const Listeners = require("@s/core/listeners")
const RBC = require("@s/features/rbc")
const Events = require("@s/remotes").Events

--always connected, so auto rbc can be enabled while a menu is open

Listeners.Add(
	"rbc_quest",
	Events.RoboBearQuestSelect.OnClientEvent:Connect(function(options: { any }?, max_rerolls: number?)
		RBC.SetPhase("quest", options, max_rerolls, os.clock())
	end)
)

Listeners.Add(
	"rbc_bee",
	Events.RoboBearBeeSelect.OnClientEvent:Connect(function(options: { any }?)
		RBC.SetPhase("bee", options, nil, os.clock())
	end)
)

Listeners.Add(
	"rbc_upgrade",
	Events.RoboBearUpgradeSelect.OnClientEvent:Connect(function(options: { any }?)
		RBC.SetPhase("upgrade", options, nil, os.clock())
	end)
)

Listeners.Add(
	"rbc_start",
	Events.RoboBearRoundStart.OnClientEvent:Connect(function()
		RBC.Reset()
		RBC.State.RoundStartedAt = os.clock()
		Context.Cancelled = true
	end)
)

Listeners.Add(
	"rbc_end",
	Events.RoboBearRoundEnd.OnClientEvent:Connect(function()
		RBC.Reset()
		Context.Cancelled = true
	end)
)

Listeners.Add(
	"rbc_challenge_end",
	Events.RoboBearChallengeEnd.OnClientEvent:Connect(function()
		RBC.Reset()
		RBC.SetPhase("end", nil, nil, os.clock())
		Context.Cancelled = true
	end)
)

return nil
