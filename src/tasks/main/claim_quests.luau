const Types = require("@s/types")
const Manager = require("@s/core/manager")

const State = require("@s/state")
const Context = State.Context

const Config = require("@s/core/config")
const StateConfig = Config.State

const Services = require("@s/services")
const Player = Services.LocalPlayer
const WaitWhile = Services.WaitWhile

const Dialog = require("@s/features/dialog").Gui
const Question = Player.PlayerGui.ScreenGui.QuestionBox

const Move = require("@s/movement").Move
const Remotes = require("@s/remotes")

const SecureCall = require("@s/remotes/secure_call")
const Mask = Player.PlayerGui.Camera.Controllers.NPC

const CHECK_INTERVAL = 1
const RETRY_COOLDOWN = 60

local next_check = 0
const retry_at: { [string]: number? } = {}
const intros: { [string]: number? } = {}

const npc_reqs: { [string]: { Bees: number?, Gate: string? }? } = {
	["Panda Bear"] = { Bees = 5 },
	["Science Bear"] = { Bees = 10 },
	["Dapper Bear"] = { Bees = 10, Gate = "Dapper Shop" },
	["Polar Bear"] = { Bees = 15 },
	["Honey Bee"] = { Bees = 15 },
	["Riley Bee"] = { Bees = 15, Gate = "Red HQ" },
	["Bucko Bee"] = { Gate = "Blue HQ" },
	Onett = { Bees = 30 },
	["Spirit Bear"] = { Bees = 35 },
}

const function is_unlocked(name: string, data: Types.ClientStatCache): boolean
	const reqs = npc_reqs[name]
	if not reqs then
		return true
	end

	if reqs.Bees and State.Bees < reqs.Bees then
		return false
	end

	return not reqs.Gate or Remotes.IsGateOpen(reqs.Gate, data)
end

const function find_npc(name: string): Types.Npc?
	if name ~= "Bee Bear" then
		return Remotes.NPCData[name :: Types.NpcName]
	end

	for _, npc in Remotes.NPCData do
		if npc.DisplayName == "Bee Bear" and npc.Model then
			return npc
		end
	end

	return nil
end

const function get_quest_title(name: string): string
	const quest = Remotes.QuestData[name]
	const display_name = if quest then quest.DisplayName else nil
	return if type(display_name) == "string" then display_name else name
end

const function get_active_quest(pool: string, data: Types.ClientStatCache): string?
	for _, active in data.Quests.Active do
		const quest = Remotes.QuestData[active.Name]
		if quest and quest.Pool == pool then
			return active.Name
		end
	end

	return nil
end

const function get_ready_quest(npc: Types.Npc, data: Types.ClientStatCache): (string?, string?, number?)
	const index, phase = Remotes.GetNextEventPhase(npc.Name, data)
	const event = if index then npc.Events[index] else nil

	if event and (phase == "Start" or phase == "Finish") then
		if event.Type == "Single Quest" then
			return phase, event.Quest, nil
		elseif event.Type == "Repeat Quest" then
			return phase, get_active_quest(event.QuestPool, data), nil
		end
	end

	const override, override_phase = Remotes.ResolveOverrideEvent(npc.Name)
	if override and override.Type == "Single Quest" and (override_phase == "Start" or override_phase == "Finish") then
		return override_phase, override.Quest, nil
	end

	--some npcs only give quests after their first talk
	if event and event.Type == "Dialogue" and phase == "Ongoing" and intros[npc.Name] ~= index then
		return "Start", nil, index
	end

	return nil, nil, nil
end

const function is_asking_for_stickers(): boolean
	return Question.Visible and Question.Box:FindFirstChild("StickerRow") ~= nil
end

type StickerTaken = {
	Type: string,
	Amount: number,
}

const function get_stickers(quest: string?): string
	const data = Remotes.Cache()
	const stickers = SecureCall(Remotes.StickersTaken, Mask, { CompleteQuest = quest }, data) :: { StickerTaken }?

	if not stickers then
		return "stickers"
	end

	const names: { string } = {}
	for _, sticker in stickers do
		table.insert(names, `{sticker.Amount}x {sticker.Type}`)
	end

	return table.concat(names, ", ")
end

const function claim(name: string, npc: Types.Npc, phase: string, quest: string?): boolean
	const model = npc.Model
	const platform = if model then model:FindFirstChild("Platform") else nil

	if not model or not platform or not platform:IsA("BasePart") then
		return false
	end

	const console = assert(State.Console)
	const title = if quest then get_quest_title(quest) else "quest"
	console.Status(nil, if phase == "Start" then "Starting" else "Claiming", title, "from", name)

	if not Move(platform.Position, name) then
		return false
	end

	Remotes.Button("NPCs", nil, Player, model)
	WaitWhile(function()
		return not Context.Cancelled and not Dialog.Visible and not is_asking_for_stickers()
	end, 4)

	if is_asking_for_stickers() then
		console.Log("Giving", name, get_stickers(quest), "for", title)
		const option = Question.Box.YesButton

		WaitWhile(function()
			const conns = getconnections(option.MouseButton1Click)
			for _, conn in conns do
				const fn = conn.Function
				if fn then
					SecureCall(fn, Mask)
				end
			end

			return is_asking_for_stickers()
		end)

		WaitWhile(function()
			return not Context.Cancelled and not Dialog.Visible
		end)
	end

	if Context.Cancelled then
		return false
	end

	if not Dialog.Visible then
		console.Error("Failed to open", name, "dialog")
		return false
	end

	task.wait(0.2)
	return true
end

Manager.Add("claim_quests", function(context)
	if os.clock() < next_check then
		return true
	end

	const data = Remotes.Cache()

	for name in StateConfig.quest_claim do
		if os.clock() < (retry_at[name] or 0) or not is_unlocked(name, data) then
			continue
		end

		const npc = find_npc(name)
		if not npc then
			continue
		end

		const phase, quest, intro = get_ready_quest(npc, data)
		if phase then
			if claim(name, npc, phase, quest) then
				intros[npc.Name] = intro or intros[npc.Name]
			elseif not Context.Cancelled then
				retry_at[name] = os.clock() + RETRY_COOLDOWN
			end

			-- menus task will handle it
			return false
		end
	end

	next_check = os.clock() + CHECK_INTERVAL
	return true
end, { "Passive" })

const function refresh()
	table.clear(retry_at)
	next_check = 0
	Manager.Cancel("claim_quests", next(StateConfig.quest_claim) ~= nil, State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("quest_claim", refresh)

return nil
