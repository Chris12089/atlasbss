const Types = require("@s/types")
const Manager = require("@s/core/manager")

const State = require("@s/state")
const Context = State.Context

const Config = require("@s/core/config")
const StateConfig = Config.State

const Services = require("@s/services")
const Player = Services.LocalPlayer
const WaitWhile = Services.WaitWhile

const Remotes = require("@s/remotes")
const Move = require("@s/movement").Move
const GetPath = require("@s/movement/pathfinding").GetPath
const ShortcutCost = require("@s/movement/pathfinding/shortcut_cost")
const CannonLinks = require("@s/movement/pathfinding/mesh_data/cannonlinks") :: { [number]: { [number]: string? } }
const Dialog = require("@s/tasks/main/2.menus").Dialog

const CHECK_INTERVAL = 1
const RETRY_COOLDOWN = 60

local next_check = 0
const retry_at: { [string]: number? } = {}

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

const shortcut_labels: { [string]: boolean? } = {}
for _, links in CannonLinks do
	for _, label in links do
		shortcut_labels[label] = true
	end
end

-- Length of the route in studs, with cannon and portal legs counted by the time they take.
const function travel_cost(npc: Types.Npc): number
	const model = npc.Model
	const platform = if model then model:FindFirstChild("Platform") else nil
	if not platform or not platform:IsA("BasePart") then
		return math.huge
	end

	local previous = State.Root.Position
	const target = platform.Position
	if (target - previous).Magnitude <= 9 then
		return 0
	end

	const path = GetPath(previous, target, StateConfig.cannon, StateConfig.jump_shortcuts)
	if not path then
		return math.huge
	end

	const walk_speed = math.max(State.Humanoid.WalkSpeed, 16)
	local cost = 0

	for _, point in path do
		const distance = (point.Position - previous).Magnitude
		cost += if shortcut_labels[point.Label] then ShortcutCost(point.Label, distance, walk_speed) else distance
		previous = point.Position
	end

	return cost
end

type Ready = {
	Name: string,
	Npc: Types.Npc,
	Phase: string,
	Title: string?,
}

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

const function get_ready_quest(npc: Types.Npc, data: Types.ClientStatCache): (string?, string?)
	const index, phase = Remotes.GetNextEventPhase(npc.Name, data)
	const event = if index then npc.Events[index] else nil

	if event and (phase == "Start" or phase == "Finish") then
		if event.Type == "Single Quest" then
			return phase, get_quest_title(event.Quest)
		elseif event.Type == "Repeat Quest" then
			return phase, nil
		end
	end

	const override, override_phase = Remotes.ResolveOverrideEvent(npc.Name)
	if override and override.Type == "Single Quest" and (override_phase == "Start" or override_phase == "Finish") then
		return override_phase, get_quest_title(override.Quest)
	end

	return nil, nil
end

const function claim(name: string, npc: Types.Npc, phase: string, title: string?): boolean
	const model = npc.Model
	const platform = if model then model:FindFirstChild("Platform") else nil

	if not model or not platform or not platform:IsA("BasePart") then
		return false
	end

	const console = assert(State.Console)
	console.Status(nil, if phase == "Start" then "Starting" else "Claiming", title or "quest", "from", name)

	if not Move(platform.Position, name) then
		return false
	end

	Remotes.Button("NPCs", nil, Player, model)
	WaitWhile(function()
		return not Context.Cancelled and not Dialog.Visible
	end, 4)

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
	const ready: { Ready } = {}

	for name in StateConfig.quest_claim do
		if os.clock() < (retry_at[name] or 0) or not is_unlocked(name, data) then
			continue
		end

		const npc = find_npc(name)
		if not npc then
			continue
		end

		const phase, title = get_ready_quest(npc, data)
		if phase then
			table.insert(ready, { Name = name, Npc = npc, Phase = phase, Title = title })
		end
	end

	local best = ready[1]

	if #ready > 1 then
		local best_cost = math.huge

		for _, quest in ready do
			const cost = travel_cost(quest.Npc)
			if cost < best_cost then
				best = quest
				best_cost = cost
			end
		end
	end

	if best then
		if not claim(best.Name, best.Npc, best.Phase, best.Title) and not Context.Cancelled then
			retry_at[best.Name] = os.clock() + RETRY_COOLDOWN
		end

		-- menus task will handle it
		return false
	end

	next_check = os.clock() + CHECK_INTERVAL
	return true
end, nil, { "Passive" })

const function refresh()
	table.clear(retry_at)
	next_check = 0
	Manager.Cancel("claim_quests", next(StateConfig.quest_claim) ~= nil, State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("quest_claim", refresh)

return nil
