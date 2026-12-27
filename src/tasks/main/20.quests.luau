const Types = require("@s/types")
const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const State = require("@s/state")
const Field = require("@s/movement/field")
const Movement = require("@s/movement")
const Services = require("@s/services")
const Quests = require("@s/features/quests")
const Remotes = require("@s/remotes")
const Toys = require("@s/features/toys")

const REFRESH_INTERVAL = 5
const CLAIM_COOLDOWN = 15
const ACCEPT_COOLDOWN = 15
local next_refresh = 0
const claims: { [string]: number? } = {}
const accepts: { [string]: number? } = {}
const actions: { [string]: number? } = {}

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

const function toy_action(name: string, data: Types.ClientStatCache): boolean
	const toy = workspace.Toys:FindFirstChild(name)
	const platform = if toy then toy:FindFirstChild("Platform") else nil
	if not toy or not platform or not platform:IsA("BasePart") then
		return false
	end
	const last = actions[name]
	if last and os.clock() - last < 15 then
		return false
	end
	const cost = toy:FindFirstChild("CostAmount")
	const category = toy:FindFirstChild("CostCategory")
	const kind = toy:FindFirstChild("CostType")
	if cost and cost:IsA("IntValue") then
		const group = if category and category:IsA("StringValue") then category.Value else "Eggs"
		const item = if kind and kind:IsA("StringValue") then kind.Value else "Ticket"
		const inventory = (data :: any)[group]
		if not inventory or (inventory[item] or 0) < cost.Value then
			return false
		end
	end
	if Toys.GetCooldown(name, toy, data) > 0 then
		return false
	end
	actions[name] = os.clock()
	Toys.DoToy(name, { Instance = toy, Position = platform.Position })
	return true
end

const function cooldown(key: string, seconds: number): boolean
	const last = actions[key]
	return not last or os.clock() - last >= seconds
end

const function mark(key: string)
	actions[key] = os.clock()
end

const function platform(folder: Instance?, name: string): BasePart?
	const instance = if folder then folder:FindFirstChild(name) else nil
	const target = if instance then instance:FindFirstChild("Platform") else nil
	return if target and target:IsA("BasePart") then target else nil
end

const function use_item(item: string, data: Types.ClientStatCache): boolean
	const egg = Remotes.GetEggType(item)
	if not egg or not egg.Usable or (data.Eggs[item] or 0) <= 0 then
		return false
	end
	const name = egg.DisplayName or item
	if (item == "Gumdrops" or item == "Coconut" or item == "JellyBeans") and not Field.Find(State.Root.Position) then
		return false
	end
	const now = workspace:GetServerTimeNow()
	const last = data.PlayerActiveTimes[name]
	const wait = if type(egg.UseCooldown) == "number" then math.max(1, egg.UseCooldown) else 2
	if last and now - last < wait then
		return false
	end
	Remotes.Event.PlayerActivesCommand({ Name = name :: any })
	data.PlayerActiveTimes[name] = now
	return true
end

const function sharing(): boolean
	const field = Field.Find(State.Root.Position)
	if not field then
		return false
	end
	const players = Services.Players
	if not players then
		return false
	end
	for _, player in players:GetPlayers() do
		if player ~= Services.LocalPlayer and player.Character then
			const part = player.Character.PrimaryPart
			if part and Field.Find(part.Position) == field then
				return true
			end
		end
	end
	return false
end

const function donation(quest: Quests.QuestData, data: Types.ClientStatCache): boolean
	const item = quest.Item
	if not item or not cooldown("donate", 15) then
		return false
	end
	const egg = Remotes.GetEggType(item)
	const owned = data.Eggs[item] or 0
	const amount = math.min(Quests.Remaining(quest), owned)
	if not egg or not egg.DonatableToWindShrine or amount <= 0 then
		return false
	end
	const cooldown_value = Services.ReplicatedStorage:FindFirstChild("WindShrineCooldown")
	const interval = if cooldown_value and cooldown_value:IsA("NumberValue") then cooldown_value.Value else 3600
	const last = data.SystemTimes.WindShrine
	if last and last > 0 and workspace:GetServerTimeNow() - last < interval then
		return false
	end
	const spot = platform(workspace:FindFirstChild("NPCs"), "Wind Shrine")
	if not spot or not Movement.Move(spot.Position, "Wind Shrine") then
		return false
	end
	mark("donate")
	const result = Remotes.Event.WindShrineDonation(item, amount)
	if type(result) == "table" then
		data.SystemTimes.WindShrine = workspace:GetServerTimeNow()
		Remotes.Event.WindShrineTrigger()
	end
	return type(result) == "table"
end

const function craft(quest: Quests.QuestData, data: Types.ClientStatCache): boolean
	if not cooldown("craft", 15) then
		return false
	end
	const active = data.BlenderState
	if active then
		const recipe = Remotes.BlenderRecipe(active.Recipe)
		const playtime = Remotes.StatTools.GetTotalPlaytime(data, true)
		if
			not recipe
			or not recipe.Time
			or not active.StartTime
			or not playtime
			or playtime - active.StartTime < recipe.Time * active.Count
		then
			return false
		end
		const spot = platform(workspace:FindFirstChild("Toys"), "Blender")
		if not spot or not Movement.Move(spot.Position, "Blender") then
			return false
		end
		mark("craft")
		Remotes.Event.BlenderCommand("StopOrder")
		data.BlenderState = nil
		return true
	end
	const wanted = Quests.Remaining(quest)
	if wanted <= 0 then
		return false
	end
	const name, amount = Quests.Recipe(Remotes.BlenderRecipe, data.Eggs, wanted, function(key)
		const recipe = Remotes.BlenderRecipe(key)
		return not recipe
			or not recipe.Requirements
			or #recipe.Requirements == 0
			or Remotes.StatTools.CheckReqs(data, recipe.Requirements)
	end)
	if not name or amount <= 0 then
		return false
	end
	const spot = platform(workspace:FindFirstChild("Toys"), "Blender")
	if not spot or not Movement.Move(spot.Position, "Blender") then
		return false
	end
	mark("craft")
	const result = Remotes.Event.BlenderCommand("PlaceOrder", { Recipe = name, Count = amount })
	if result then
		data.BlenderState = result
	end
	return result ~= nil
end

const function auto_jelly(data: Types.ClientStatCache): boolean
	if (data.Eggs.RoyalJelly or 0) <= 1 then
		return false
	end
	const settings = data.Settings
	if not settings then
		return false
	end
	const tools = Remotes.AutoJellyTools
	if tools then
		const resolved = tools.GetSettings(data)
		return resolved.Gifted == true
			or resolved.Legendary == true
			or resolved.Mythic == true
			or resolved.Mutation == true
			or resolved.BeeType ~= nil
			or tools.IsOn(resolved)
	end
	if settings.RollToGifted or settings.RollToLegendary or settings.RollToMythic or settings.RollToMutation then
		return true
	end
	for _, value in { settings.RollToBeeType, settings.RollToRarity } do
		if
			type(value) == "string" and value ~= "" and value ~= "Any"
			or type(value) == "table" and next(value) ~= nil
		then
			return true
		end
	end
	return false
end

const function feed(quest: Quests.QuestData, data: Types.ClientStatCache): boolean
	const rj = quest.Type == "RJ"
	if rj and auto_jelly(data) then
		return false
	end
	const x, y = Quests.BeeTarget(data.Honeycomb, quest.Level, quest.BeeType, Config.State.quest_rj_bee_bl, rj)
	if not x or not y or not cooldown("hive", 2) then
		return false
	end
	local item = if rj then "RoyalJelly" else Quests.FeedItem(quest.Item, data.Eggs)
	if not item and quest.Level and Config.State.quest_treats and cooldown("buy_treats", 15) then
		const amount = 10
		const purchases = if data.Totals
				and data.Totals.Purchases
				and data.Totals.Purchases.Eggs
			then data.Totals.Purchases.Eggs.Treat or 0
			else 0
		const honey = data.Honey or Services.LocalPlayer.CoreStats.Honey.Value
		if honey >= Quests.TreatCost(purchases, amount) then
			mark("buy_treats")
			if
				Remotes.Event.ItemPackageEvent(
					"Purchase",
					{ Category = "Eggs", Type = "Treat", Amount = amount } :: Types.PurchaseData
				)
			then
				data.Eggs.Treat = (data.Eggs.Treat or 0) + amount
				if data.Totals and data.Totals.Purchases and data.Totals.Purchases.Eggs then
					data.Totals.Purchases.Eggs.Treat = purchases + amount
				end
				return true
			end
		end
		return false
	end
	if not item then
		return false
	end
	const egg = Remotes.GetEggType(item)
	if not egg or not rj and not egg.TreatValue then
		return false
	end
	if egg.ValidBees and not table.find(egg.ValidBees, quest.BeeType or "") and not rj then
		const column = if data.Honeycomb then data.Honeycomb["x" .. x] else nil
		const bee = if column then column["y" .. y] else nil
		if not bee or not table.find(egg.ValidBees, bee.Type) then
			return false
		end
	end
	const owned = data.Eggs[item] or 0
	if owned <= 0 then
		return false
	end
	const remaining = Quests.Remaining(quest)
	local amount = if rj or egg.AlwaysUse1
		then 1
		elseif quest.Level then math.min(1000, owned)
		else math.min(remaining, owned)
	if amount <= 0 then
		return false
	end
	if quest.Level and not rj then
		const bond, multiplier = Remotes.Event.GetBondToLevel(x, y, item)
		const value = egg.TreatValue
		if bond and value and value > 0 then
			const column = if data.Honeycomb then data.Honeycomb["x" .. x] else nil
			const bee = if column then column["y" .. y] else nil
			const types = Remotes.BeeTypes
			const definition = if bee and types then types:Get(bee.Type) else nil
			const treats = if definition and definition.Tastes then definition.Tastes.Treats else nil
			const likes = if treats then treats.Likes else nil
			const favorite = if likes and table.find(likes, item) then 2 else 1
			const rate = if multiplier and multiplier > 0 then multiplier else 1
			amount = math.min(amount, math.max(1, math.ceil(bond / (value * favorite * rate))))
		end
	end
	const player = Services.LocalPlayer
	if not player.Honeycomb.Value or not Remotes.HiveNear(player, 40) then
		const spawn = player.SpawnPos.Value
		if not spawn or not Movement.Move(spawn.Position, "Hive") then
			return false
		end
	end
	if not player.Honeycomb.Value or not Remotes.HiveNear(player, 40) then
		return false
	end
	mark("hive")
	const left, success, honeycomb, _, uses = Remotes.Event.ConstructHiveCellFromEgg(x, y, item, amount, false)
	if success then
		if left then
			data.Eggs[item] = left
		end
		if honeycomb then
			data.Honeycomb = honeycomb
		end
		if uses and data.Totals then
			data.Totals.EggUses = uses
		end
	end
	return success == true
end

const function action(data: Types.ClientStatCache): boolean
	for _, quest in Quests.State.Priority do
		if quest.Type == "Toy" and quest.Toy and Config.State.quest_toys then
			if toy_action(quest.Toy, data) then
				return true
			end
		elseif quest.Type == "Match" and Config.State.quest_memory_match then
			for _, name in
				{
					"Memory Match",
					"Mega Memory Match",
					"Night Memory Match",
					"Extreme Memory Match",
					"Winter Memory Match",
				}
			do
				if toy_action(name, data) then
					return true
				end
			end
		elseif quest.Type == "Feed" and (Config.State.quest_feed_bees or Config.State.quest_items) then
			if feed(quest, data) then
				return true
			end
		elseif quest.Type == "Level" and Config.State.quest_level_bees then
			if feed(quest, data) then
				return true
			end
		elseif quest.Type == "RJ" and Config.State.quest_rj then
			if feed(quest, data) then
				return true
			end
		elseif quest.Type == "Items" and quest.Item and Config.State.quest_items then
			if use_item(quest.Item, data) then
				return true
			end
		elseif quest.Type == "Donate" and Config.State.quest_windshrine then
			if donation(quest, data) then
				return true
			end
		elseif quest.Type == "Craft" and Config.State.quest_craft then
			if craft(quest, data) then
				return true
			end
		elseif quest.Type == "Share" and Config.State.quest_share_beans and cooldown("share", 30) then
			if sharing() and use_item("JellyBeans", data) then
				mark("share")
				return true
			end
		end
	end
	return false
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
		if action(data) then
			return false
		end
	end
	return not context.Cancelled
end)

const function refresh()
	next_refresh = 0
	table.clear(accepts)
	table.clear(claims)
	table.clear(actions)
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
