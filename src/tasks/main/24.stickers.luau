const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const State = require("@s/state")
const Movement = require("@s/movement")
const Remotes = require("@s/remotes")
const Stickers = require("@s/features/stickers")

local next_stack = 0
local next_discard = 0

const function stack(now: number): boolean
	if not Config.State.stacker or now < next_stack then
		return true
	end
	const data = Remotes.Cache()
	const choice = Stickers.StackChoice(data)
	if not choice then
		return true
	end
	const toy = workspace.Toys:FindFirstChild("Sticker Stack")
	const platform = if toy then toy:FindFirstChild("Platform") else nil
	if not platform or not platform:IsA("BasePart") or not Movement.Move(platform.Position, "Sticker Stack") then
		next_stack = now + 15
		return true
	end
	if State.Context.Cancelled then
		return false
	end
	Remotes.StickerStackMachine.InitListeners()
	Remotes.Event.StickerStackActivate(choice)
	next_stack = now + 15
	return true
end

const function discard(now: number): boolean
	if not Config.State.stacker_discard or now < next_discard then
		return true
	end
	const choice = Stickers.DiscardChoice(Remotes.Cache())
	if choice then
		Remotes.Event.StickerDiscard(choice, false)
		next_discard = now + 2
	end
	return true
end

Manager.Add("stickers", function(context)
	const data = Remotes.Cache()
	const rbc = if data.RoboChallenges then data.RoboChallenges.ActiveChallenge else nil
	if
		Config.State.rbc_enabled
		and rbc
		and rbc.RoundState
		and rbc.RoundState ~= "Complete"
		and rbc.RoundState ~= "Lost"
	then
		return true
	end
	const now = os.clock()
	if not stack(now) or context.Cancelled then
		return false
	end
	return discard(now)
end, nil, { "Passive" })

const function refresh()
	Manager.Cancel("stickers", Config.State.stacker or Config.State.stacker_discard, State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("stacker", refresh)
Config.OnChange("stacker_discard", refresh)
Config.OnChange("stacker_stickers", function()
	next_stack = 0
end)
Config.OnChange("stacker_tickets", function()
	next_stack = 0
end)
Config.OnChange("discard_stickers", function()
	next_discard = 0
end)

return nil
