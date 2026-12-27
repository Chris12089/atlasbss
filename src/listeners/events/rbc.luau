const Config = require("@s/core/config")
const Listeners = require("@s/core/listeners")
const State = require("@s/state")
const Remotes = require("@s/remotes")
const RBC = require("@s/features/rbc")
const Events = Remotes.Events

const function challenge(data: any)
	if type(data) ~= "table" then
		return
	end
	const cache = Remotes.Cache()
	if cache then
		cache.RoboChallenges = data
	end
	const active = if type(data.ActiveChallenge) == "table" then data.ActiveChallenge else nil
	RBC.SetRound(if active then active.Round else nil)
end

const function quest(options: { any }?, max: number?)
	RBC.State.Starting = nil
	RBC.State.Continue = nil
	RBC.State.Ended = nil
	const active = RBC.Active(Remotes.Cache())
	if active then
		RBC.SetRound(active.Round)
	end
	local remaining = nil
	if type(max) == "number" and active then
		remaining = math.max(0, max - (active.QuestRerolls or 0))
	end
	RBC.SetOptions("quest", options, remaining)
end

const function bee(options: { any }?)
	const active = RBC.Active(Remotes.Cache())
	if active then
		RBC.SetRound(active.Round)
	end
	RBC.SetOptions("bee", options)
end

const function upgrade(options: { any }?)
	const active = RBC.Active(Remotes.Cache())
	if active then
		RBC.SetRound(active.Round)
		active.ActiveUpgradeOptions = options
	end
	RBC.SetOptions("upgrade", options)
end

const function start(data)
	challenge(data)
	RBC.State.Starting = nil
	RBC.State.Continue = nil
	RBC.State.Ended = nil
	RBC.State.Phase = nil
	RBC.State.Options = {}
	State.Context.Cancelled = true
end

const function finish(data)
	challenge(data)
	RBC.State.Phase = nil
	RBC.State.Options = {}
	State.Context.Cancelled = true
end

const function ended(data)
	challenge(data)
	RBC.Reset()
	RBC.State.Ended = true
	RBC.SetOptions("end", {})
	State.Context.Cancelled = true
end

local connected = false
const function toggle(value)
	if value == true and not connected then
		connected = true
		Listeners.Add("rbc_quest", Events.RoboBearQuestSelect.OnClientEvent:Connect(quest))
		Listeners.Add("rbc_bee", Events.RoboBearBeeSelect.OnClientEvent:Connect(bee))
		Listeners.Add("rbc_upgrade", Events.RoboBearUpgradeSelect.OnClientEvent:Connect(upgrade))
		Listeners.Add("rbc_start", Events.RoboBearRoundStart.OnClientEvent:Connect(start))
		Listeners.Add("rbc_end", Events.RoboBearRoundEnd.OnClientEvent:Connect(finish))
		Listeners.Add("rbc_challenge_end", Events.RoboBearChallengeEnd.OnClientEvent:Connect(ended))
	elseif value ~= true and connected then
		connected = false
		for _, name in { "rbc_quest", "rbc_bee", "rbc_upgrade", "rbc_start", "rbc_end", "rbc_challenge_end" } do
			Listeners.Disconnect(name)
		end
		RBC.Reset()
	end
end

Config.OnChange("rbc_enabled", toggle)
toggle(Config.State.rbc_enabled)
return toggle
