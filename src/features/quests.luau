const Types = require("@s/types")
const StateConfig = require("@s/core/config").State
const FieldNames = require("@s/movement/field").FieldNames
const Items = require("@s/listeners/state").Items

const SecureCall = require("@s/remotes/secure_call")
const ReplicatedStorage = require("@s/services").ReplicatedStorage

const Remotes = require("@s/remotes")
const Cache = Remotes.Cache

export type QuestData = {
	Title: string,
	Description: string,
	Theme: string?,

	Type: string,
	Progress: { number }?,
	Amount: number?,
	NPC: string?,
	Field: string?,
	Color: string?,
	Type2: string?,
	Tool: string?,
	MonsterType: string?,
	Toy: string?,
	Planter: string?,
	Item: string?,
	NectarType: string?,
}

export type StateQuests = {
	List: { QuestData },
	Priority: { QuestData },
	Planters: { QuestData },
	Puffshrooms: { QuestData },
	Field: string?,
}

export type Claim = {
	Name: string,
	Pool: string?,
}

const StateQuests: StateQuests = {
	List = {},
	Priority = {},
	Planters = {},
	Puffshrooms = {},
}

const COLOR_FIELDS: { [string]: { string } } = {
	Blue = { "Blue Flower Field", "Bamboo Field", "Stump Field", "Pine Tree Forest", "Coconut Field" },
	Red = { "Strawberry Field", "Rose Field", "Mushroom Field", "Pepper Patch" },
	White = { "Sunflower Field", "Dandelion Field", "Spider Field", "Pineapple Patch", "Pumpkin Patch" },
}

const function npc_enabled(npc: string, repeatable: boolean)
	return npc == "Black Bear" and not repeatable and StateConfig.quest_blackbear
		or npc == "Mother Bear" and StateConfig.quest_motherbear
		or npc == "Panda Bear" and StateConfig.quest_pandabear
		or npc == "Science Bear" and StateConfig.quest_sciencebear
		or npc == "Dapper Bear" and StateConfig.quest_dapperbear
		or npc == "Onett" and StateConfig.quest_onett
		or npc == "Spirit Bear" and StateConfig.quest_spiritbear
		or npc == "Black Bear" and repeatable and StateConfig.quest_blackbear2
		or npc == "Brown Bear" and StateConfig.quest_brownbear
		or npc == "Bucko Bee" and StateConfig.quest_buckobee
		or npc == "Riley Bee" and StateConfig.quest_rileybee
		or npc == "Honey Bee" and StateConfig.quest_honeybee
		or npc == "Polar Bear" and StateConfig.quest_polarbear
		--or npc == "Stick Bug" and StateConfig.quest_stickbug
		or string.find(npc, "Gummy Bear", 1, true) and StateConfig.quest_gummybear
		or string.find(npc, "Bee Bear", 1, true) and StateConfig.quest_beebear
end

const function get_quest_type(task_info: Types.QuestTask): string?
	if task_info.Type == "Collect Pollen" then
		if task_info.Zone == "Ant Field" then
			return StateConfig.quest_ants and "Ant" or nil
		else
			return if StateConfig.quest_pollen then "Farm" else nil
		end
	elseif task_info.Type == "Collect Goo" then
		if task_info.Zone == "Ant Field" then
			return StateConfig.quest_ants and "Ant" or nil
		else
			return if StateConfig.quest_goo then "Goo" else nil
		end
	elseif task_info.Type == "Defeat Monsters" then
		if string.find(task_info.MonsterType, "Ant", 1, true) then
			return StateConfig.quest_ants and "Ant" or nil
		else
			return if StateConfig.quest_mobs then "Mob" else nil
		end
	elseif task_info.Type == "Collect Tokens" then
		if StateConfig.quest_duped_tokens and task_info.Tag == "Duped Ability" then
			return "Duped"
		elseif StateConfig.quest_rage_tokens and task_info.Tag == "Rage" then
			return "Rage"
		elseif StateConfig.quest_planters and task_info.Tag and string.find(task_info.Tag, "Planter", 1, true) then
			return "Planter Tokens"
		end
	elseif task_info.Type == "Use Toy" then
		return if StateConfig.quest_toys then "Toy" else nil
	elseif task_info.Type == "Match Pairs" then
		return if StateConfig.quest_memory_match then "Match" else nil
	elseif task_info.Type == "Donate To Wind Shrine" then
		return if StateConfig.quest_windshrine then "Donate" else nil
	elseif task_info.Type == "Craft Ingredients" then
		return if StateConfig.quest_craft then "Craft" else nil
	elseif task_info.Type == "Share Jelly Beans" then
		return if StateConfig.quest_share_beans then "Share" else nil
	elseif task_info.Type == "Defeat Puffshrooms" then
		return if StateConfig.quest_puffs then "Puffshrooms" else nil
	elseif task_info.Type == "Have Total" then
		const tag = task_info.Tag
		if StateConfig.quest_near_blooms and type(tag) == "table" and tag[1] == "Petals" then
			return "Blooms"
		end
	elseif task_info.Type == "Use Items" then
		if task_info.Item == "RoyalJelly" then
			return if StateConfig.quest_rj then "RJ" else nil
		else
			return if StateConfig.quest_items then "Items" else nil
		end
	elseif task_info.Type == "Have Bees" then
		return if StateConfig.quest_level_bees and task_info.Level then "Level" else nil
	elseif task_info.Type == "Collect Items" then
		const source = task_info.Source
		const planter = source == "Planter" or (type(source) == "table" and table.find(source, "Planter") ~= nil)
		return if StateConfig.quest_planters and planter then "Planter Items" else nil
	elseif task_info.Type == "Collect Nectar" then
		return if StateConfig.quest_planters and task_info.NectarType then "Planter Nectar" else nil
	end

	return nil
end

const function field_for(quest: QuestData): string?
	if quest.Field and FieldNames[quest.Field] then
		return quest.Field
	end
	const color = quest.Color
	if not color then
		return nil
	end
	const preferred = if color == "Blue"
		then StateConfig.quest_best_blue_field
		elseif color == "Red" then StateConfig.quest_best_red_field
		elseif color == "White" then StateConfig.quest_best_white_field
		else nil
	if preferred and preferred ~= "Auto" and preferred ~= "None" and FieldNames[preferred] then
		return preferred
	end
	for _, field in COLOR_FIELDS[color] or {} do
		if FieldNames[field] then
			return field
		end
	end
	return nil
end

const function Field(): string?
	if not StateConfig.quest_enabled then
		return nil
	end
	for _, quest in StateQuests.List do
		const field = field_for(quest)
		if field then
			return field
		end
	end
	return nil
end

const function claim_selected(npc: string): boolean
	const selected = StateConfig.quest_claim
	if type(selected) ~= "table" then
		return false
	end
	if selected[npc] then
		return true
	end
	return (npc:find("Bee Bear", 1, true) ~= nil and selected["Bee Bear"] == true)
		or (npc:find("Gummy Bear", 1, true) ~= nil and selected["Gummy Bear"] == true)
end

const function available_quest(name: string, npc: string): boolean
	const quest = Remotes.QuestData[name]
	if not quest or quest.Hidden or quest.Theme == "Xmas" and not StateConfig.quest_xmas then
		return false
	end
	return npc_enabled(npc, quest.Repeatable) == true
end

const function Acceptable(data: Types.ClientStatCache): { Claim }
	const result = {}
	const seen: { [string]: boolean? } = {}
	for name, npc in Remotes.NPCData do
		if type(name) ~= "string" or type(npc) ~= "table" or type(npc.Events) ~= "table" then
			continue
		end
		if not npc_enabled(name, false) and not npc_enabled(name, true) then
			continue
		end
		const index, phase = Remotes.NPCPhase(name, data)
		const event = if type(index) == "number" then npc.Events[index] else nil
		if event and phase == "Start" then
			if
				event.Type == "Single Quest"
				and type(event.Quest) == "string"
				and available_quest(event.Quest, name)
			then
				seen[event.Quest] = true
				const claim: Claim = { Name = event.Quest }
				table.insert(result, claim)
			elseif event.Type == "Repeat Quest" and type(event.QuestPool) == "string" then
				const pool = event.QuestPool
				if npc_enabled(name, true) and not seen[pool] then
					seen[pool] = true
					const claim: Claim = { Name = pool, Pool = pool }
					table.insert(result, claim)
				end
			end
		end
		const override, override_phase = Remotes.NPCOverride(name)
		if override and override_phase == "Start" and override.Type == "Single Quest" then
			const quest = override.Quest
			if type(quest) == "string" and not seen[quest] and available_quest(quest, name) then
				seen[quest] = true
				const claim: Claim = { Name = quest }
				table.insert(result, claim)
			end
		end
	end
	return result
end

const function Claimable(data: Types.ClientStatCache): { Claim }
	const result = {}
	for _, active in data.Quests.Active do
		const quest = Remotes.QuestData[active.Name]
		if not quest or not quest.NPC or quest.Hidden or not claim_selected(quest.NPC) then
			continue
		end
		const progress = Remotes.QuestProgress(quest.Tasks, data, active.StartValues, active.Name)
		if type(progress) ~= "table" or #progress == 0 then
			continue
		end
		local complete = true
		for _, task in progress do
			if type(task) ~= "table" or type(task[1]) ~= "number" or task[1] < 1 then
				complete = false
				break
			end
		end
		if complete then
			table.insert(result, { Name = active.Name, Pool = quest.Pool })
		end
	end
	return result
end

const function Refresh()
	const data = Cache()
	const list, priority = StateQuests.List, StateQuests.Priority
	const planters, puffshrooms = StateQuests.Planters, StateQuests.Puffshrooms

	table.clear(list)
	table.clear(priority)
	table.clear(planters)
	table.clear(puffshrooms)
	StateQuests.Field = nil

	for _, v in data.Quests.Active do
		const quest_data = Remotes.QuestData[v.Name]

		if
			quest_data
			and quest_data.NPC
			and not quest_data.Hidden
			and (StateConfig.quest_xmas and quest_data.Theme == "Xmas" or quest_data.Theme ~= "Xmas")
			and npc_enabled(quest_data.NPC, quest_data.Repeatable)
		then
			local tasks = quest_data.Tasks
			const progress = Remotes.QuestProgress(tasks, data, v.StartValues, quest_data.Name)

			if type(tasks) == "function" then
				tasks = SecureCall(tasks, ReplicatedStorage.Quests, data)
			end

			if type(tasks) == "table" then
				for i, task_prog in progress do
					if type(task_prog) ~= "table" or type(task_prog[1]) ~= "number" or task_prog[1] >= 1 then
						continue
					end

					const task_info = tasks[i]
					if not task_info then
						continue
					end
					const quest_type = get_quest_type(task_info)

					if not quest_type then
						continue
					end

					local description = task_info.Description
					if type(description) == "function" then
						description = SecureCall(description, ReplicatedStorage.Gui.QuestMenu.QuestMenuData, data)
					end
					if type(description) ~= "string" then
						continue
					end

					local display_name = quest_data.DisplayName
					if display_name then
						if type(display_name) == "function" then
							display_name = SecureCall(display_name, ReplicatedStorage.Gui.QuestMenu.QuestMenuData, data)
						end
						if type(display_name) ~= "string" then
							continue
						end
					end

					const quest: QuestData = {
						Type = quest_type,
						Title = display_name or quest_data.Name,
						Description = description,
						Theme = quest_data.Theme,
					}

					if quest_type == "Farm" or quest_type == "Goo" then
						if StateConfig.quest_tools and task_info.Tag then
							const collector = Remotes.Collectors[task_info.Tag]
							if not collector or collector.Restricted then
								continue
							end

							quest.Type = "Tool"
							quest.Tool = task_info.Tag
							table.insert(priority, quest)
							continue
						end

						const is_zone = task_info.Zone and FieldNames[task_info.Zone] ~= nil
						const color = task_info.Color

						if not is_zone and not color then
							continue
						end

						local amount = task_info.Amount
						if type(amount) == "function" then
							amount = SecureCall(amount, ReplicatedStorage.Quests, data)
						end
						if type(amount) ~= "number" then
							continue
						end

						quest.Amount = amount
						quest.NPC = quest_data.NPC

						if is_zone then
							quest.Type2 = "Field"
							quest.Field = task_info.Zone
						elseif color then
							quest.Type2 = "Color"
							quest.Color = color
						end

						table.insert(list, quest)
					elseif quest_type == "Duped" then
						const field = Items.CorruptedField
						if not field then
							continue
						end

						quest.NPC = quest_data.NPC
						quest.Field = field
						table.insert(list, quest)
					elseif quest_type == "Blooms" then
						const field = if (task_info.Tag[3] == "InByColor" or task_info.Tag[3] == "In")
							then task_info.Tag[4]
							else nil

						const color = if field then task_info.Tag[5] else task_info.Tag[3]

						if field and FieldNames[field] then
							quest.Field = field
							quest.NPC = quest_data.NPC
							table.insert(list, quest)
						elseif not field and color then
							quest.Color = color
							quest.NPC = quest_data.NPC
							table.insert(list, quest)
						end
					elseif quest_type == "Items" and string.find(quest.Description, "Feed", 1, true) then
						quest.Type = "Feed"
						quest.Progress = task_prog
						table.insert(priority, quest)
					elseif
						quest_type == "Craft"
						or quest_type == "Share"
						or quest_type == "RJ"
						or quest_type == "Donate"
					then
						quest.Progress = task_prog
						table.insert(priority, quest)
					elseif quest_type == "Puffshrooms" then
						quest.Field = task_info.Zone
						table.insert(puffshrooms, quest)
					elseif quest_type == "Ant" or quest_type == "Rage" or quest_type == "Match" then
						table.insert(priority, quest)
					elseif quest_type == "Mob" then
						quest.MonsterType = task_info.MonsterType
						table.insert(priority, quest)
					elseif quest_type == "Toy" then
						quest.Toy = task_info.Toy
						table.insert(priority, quest)
					elseif quest_type == "Planter Tokens" then
						const field, count = string.gsub(task_info.Tag, "Planter In ", "")
						if FieldNames[field] then
							quest.Field = field
						elseif count == 0 then
							quest.Planter = task_info.Tag
						end

						if quest.Field or quest.Planter then
							table.insert(planters, quest)
						end
					elseif quest_type == "Planter Items" then
						quest.Item = task_info.Item
						table.insert(planters, quest)
					elseif quest_type == "Planter Nectar" then
						quest.NectarType = task_info.NectarType
						quest.Progress = task_prog
						table.insert(planters, quest)
					end
				end
			end
		end
	end
	StateQuests.Field = Field()
end

return {
	State = StateQuests,
	Refresh = Refresh,
	Field = Field,
	Acceptable = Acceptable,
	Claimable = Claimable,
}
