const Types = require("@s/types")
const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const State = require("@s/state")
const Field = require("@s/movement/field")
const Quests = require("@s/features/quests")
const Remotes = require("@s/remotes")

const REFRESH_INTERVAL = 5
const CLAIM_COOLDOWN = 15
const ACCEPT_COOLDOWN = 15
local next_refresh = 0
const claims: { [string]: number? } = {}
const accepts: { [string]: number? } = {}

const function claim(data: Types.ClientStatCache, now: number)
	for _, quest in Quests.Claimable(data) do
		const key = quest.Pool or quest.Name
		const last = claims[key]
		if last and now - last < CLAIM_COOLDOWN then
			continue
		end
		claims[key] = now
		if quest.Pool then
			Remotes.Event.CompleteQuestFromPool(quest.Pool)
		else
			Remotes.Event.CompleteQuest(quest.Name)
		end
		const console = State.Console
		if console then
			console.Log("Claiming quest:", quest.Name)
		end
	end
end

const function accept(data: Types.ClientStatCache, now: number)
	for _, quest in Quests.Acceptable(data) do
		const key = quest.Pool or quest.Name
		const last = accepts[key]
		if last and now - last < ACCEPT_COOLDOWN then
			continue
		end
		accepts[key] = now
		if quest.Pool then
			Remotes.Event.GiveQuestFromPool(quest.Pool)
		else
			Remotes.Event.GiveQuest(quest.Name)
		end
		const console = State.Console
		if console then
			console.Log("Accepting quest:", quest.Name)
		end
	end
end

const function goo(data: Types.ClientStatCache)
	if Config.State.quest_goo_method ~= "Gumdrops" or (data.Eggs.Gumdrops or 0) <= 0 then
		return
	end
	const field = Field.Find(State.Root.Position)
	if not field then
		return
	end
	for _, quest in Quests.State.List do
		if quest.Type ~= "Goo" or quest.Field ~= field and (not quest.Color or Quests.Field() ~= field) then
			continue
		end
		const now = workspace:GetServerTimeNow()
		const last = data.PlayerActiveTimes.Gumdrops
		if not last or now - last >= 2.5 then
			Remotes.Event.PlayerActivesCommand({ Name = "Gumdrops" })
			data.PlayerActiveTimes.Gumdrops = now
		end
		return
	end
end

Manager.Add("quests", function(context)
	if not Config.State.quest_enabled then
		return true
	end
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
	if now >= next_refresh then
		Quests.Refresh()
		next_refresh = now + REFRESH_INTERVAL
	end
	claim(data, now)
	accept(data, now)
	if not context.Cancelled then
		goo(data)
	end
	return not context.Cancelled
end)

const function refresh()
	next_refresh = 0
	table.clear(accepts)
	table.clear(claims)
	Manager.Cancel("quests", Config.State.quest_enabled, State.Task1, "Cancelled", true)
	if not Config.State.quest_enabled then
		Quests.State.Field = nil
	end
end

refresh()
Config.OnChange("quest_enabled", refresh)
Config.OnChange("quest_claim", function()
	next_refresh = 0
end)

return nil
