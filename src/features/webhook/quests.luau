const Types = require("@s/types")
const Remotes = require("@s/remotes")

const Webhook = require("@s/integrations/webhook")
const Emojis = require("@s/utils/constants/webhook_emojis")

const FIXED_QUEST_NPCS: { [string]: boolean? } = {
	["Black Bear"] = true,
	["Mother Bear"] = true,
	["Panda Bear"] = true,
	["Science Bear"] = true,
	["Dapper Bear"] = true,
	["Spirit Bear"] = true,
}

const function get_title(quest: Types.Quest): string
	const display_name = quest.DisplayName
	return if type(display_name) == "string" then display_name else quest.Name
end

const function get_quest_index(npc: string, quest: string): number?
	if FIXED_QUEST_NPCS[npc] then
		for i, event in Remotes.NPCData[npc :: Types.NpcName].Events do
			if event.Type == "Single Quest" and event.Quest == quest then
				return i
			end
		end
	end

	return nil
end

const function send(title: string, npc: string, total: number?)
	--todo webhook.stats["Quests Done"] += 1
	local text = ""

	if npc == "Polar Bear" then
		local _started, combo = Remotes.GetBuffInfo("Polar Power")
		if not combo then
			_started, combo = Remotes.GetBuffInfo("Polar Power", true)
		end

		text = `Polar Power: {combo or 0} {Emojis.PolarPower}\n`
	elseif total then
		const name = string.gsub(npc, "Bear 2", "Bear")
		text = `Total {name} Quests: {total}\n`
	end

	Webhook.SendEmbed(title, `{text}Timestamp: <t:{os.time()}:R>`)
end

const completed: { [string]: boolean? } = {}
const pool_counts: { [string]: number? } = {}

const function check(notify: boolean)
	const data = Remotes.Cache()

	for _, name in data.Quests.Completed do
		-- stylua: ignore start
		if completed[name] then continue end
		completed[name] = true
		-- stylua: ignore end

		if not notify then
			continue
		end

		const quest = Remotes.QuestData[name]
		const npc = if quest then quest.NPC else nil

		if quest and npc and not quest.Hidden and not quest.Pool then
			send(`{npc}: {get_title(quest)}`, npc, get_quest_index(npc, name))
		end
	end

	for pool, count in data.Totals.QuestPoolCounts or {} do
		const increased = count > (pool_counts[pool] or 0)
		pool_counts[pool] = count

		if notify and increased then
			const last = data.Quests.PoolLastQuests[pool]
			const quest = if last then Remotes.QuestData[last] else nil

			const title = if quest then get_title(quest) else pool
			send(title, pool, count)
		end
	end
end

return function()
	check(false)

	while true do
		task.wait(1)
		check(Webhook.CanSend())
	end
end
