-- Decisions for the Robo Bear Challenge. Nothing in here touches the game, src/tasks/main/10.rbc.luau does.
-- Based on the RBC code in https://github.com/Chris12089/atlasbss/pull/46
const Types = require("@s/types")

export type RBCPhase = "quest" | "bee" | "upgrade" | "end"

export type RBCState = {
	--the menu waiting for an answer
	Phase: RBCPhase?,
	Options: { any },
	MaxRerolls: number?,
	PhaseAt: number,

	--the last answer, kept until the game reacts to it
	Sent: { Phase: RBCPhase, Options: { any }, MaxRerolls: number?, At: number }?,
	Retries: number,

	Starting: boolean?,
	StartedAt: number,
	Attempts: number,

	Bought: boolean?,
	RoundStartedAt: number?,
}

const RESPONSE_TIMEOUT = 6
const MAX_RETRIES = 3

const State: RBCState = {
	Options = {},
	PhaseAt = 0,
	Retries = 0,
	StartedAt = 0,
	Attempts = 0,
}

const function ClearMenu()
	State.Phase = nil
	State.Options = {}
	State.MaxRerolls = nil
	State.Sent = nil
	State.Retries = 0
	State.Starting = nil
end

const function Reset()
	ClearMenu()
	State.Attempts = 0
	State.StartedAt = 0
	State.Bought = nil
	State.RoundStartedAt = nil
end

const function SetPhase(phase: RBCPhase, options: { any }?, max_rerolls: number?, now: number)
	ClearMenu()
	State.Phase = phase
	State.Options = if type(options) == "table" then options else {}
	State.MaxRerolls = max_rerolls
	State.PhaseAt = now
	State.Attempts = 0

	if phase == "quest" then
		State.Bought = nil
		State.RoundStartedAt = nil
	end
end

--- Call before sending an answer, the reply can be a new menu
const function Answered(now: number)
	const phase = State.Phase
	if phase then
		State.Sent = {
			Phase = phase,
			Options = State.Options,
			MaxRerolls = State.MaxRerolls,
			At = now,
		}
		State.Phase = nil
	end
end

--- Brings the last menu back if the game never reacted to the answer
const function Recover(now: number): boolean
	const sent = State.Sent
	if not sent or State.Phase or now - sent.At < RESPONSE_TIMEOUT or State.Retries >= MAX_RETRIES then
		return false
	end

	State.Phase = sent.Phase
	State.Options = sent.Options
	State.MaxRerolls = sent.MaxRerolls
	State.PhaseAt = now
	State.Sent = nil
	State.Retries += 1
	return true
end

const function Active(data: Types.ClientStatCache): Types.RBCChallenge?
	const log = data.RoboChallenges
	return if log then log.ActiveChallenge else nil
end

const function Running(challenge: Types.RBCChallenge): boolean
	const state = challenge.RoundState
	return state ~= nil and state ~= false and state ~= "Complete" and state ~= "Lost"
end

--- Round is the finished round until the next one's menus open
const function Completed(challenge: Types.RBCChallenge, in_menu: boolean): number
	return if challenge.RoundState == "Complete" and not in_menu then challenge.Round else challenge.Round - 1
end

const function normal_color(color: string?): string
	return if color == "Blue" or color == "Red" then color else "White"
end

const function quest_color(quest: Types.RBCQuest, zone_color: (string) -> string?): string?
	for _, task in quest.Tasks do
		if task.Color then
			return normal_color(task.Color)
		end

		const zone = task.Zone
		const color = if zone then zone_color(zone) else nil
		if color then
			return color
		end
	end
	return nil
end

const function needs_convert(quest: Types.RBCQuest): boolean
	for _, task in quest.Tasks do
		if task.Type == "Convert Pollen" then
			return true
		end
	end
	return false
end

const function ChooseQuest(
	options: { any },
	config: Types.StateConfig,
	round: number,
	available: (string) -> boolean,
	zone_color: (string) -> string?
): number?
	const highest = config.rbc_highest_cog and round <= config.rbc_cog_max_round
	local best: number?
	local best_score = -math.huge

	for i, option in options do
		if type(option) ~= "table" or type(option.Tasks) ~= "table" then
			continue
		end

		const quest = option :: Types.RBCQuest
		local score = quest.Reward or 0

		if not highest and quest_color(quest, zone_color) == config.rbc_preset then
			score += 1000
		end

		for _, task in quest.Tasks do
			if task.Zone and not available(task.Zone) then
				score -= 100000
			end
		end

		--going back to the hive takes too long
		if not (highest and config.rbc_cog_convert) and needs_convert(quest) then
			score -= 10000
		end

		if score > best_score then
			best = i
			best_score = score
		end
	end

	return best
end

const function ShouldRerollQuest(
	options: { any },
	config: Types.StateConfig,
	challenge: Types.RBCChallenge,
	max_rerolls: number?,
	zone_color: (string) -> string?
): boolean
	if
		not config.rbc_reroll_quests
		or challenge.Round < config.rbc_reroll_quests_min
		or not max_rerolls
		or (challenge.QuestRerolls or 0) >= max_rerolls
	then
		return false
	end

	for _, option in options do
		if
			type(option) == "table"
			and type(option.Tasks) == "table"
			and quest_color(option, zone_color) == config.rbc_preset
			and not needs_convert(option)
		then
			return false
		end
	end
	return #options > 0
end

--- RoboBearChallengeConstants.GetBeeRerollCost, the upgrade one is the same
const function RerollCost(rerolls: number, round: number): number
	const base = 4 + 8 * (round - 1) / 24
	return math.floor(base + base * 0.5 * rerolls + 0.5)
end

--- Returns the best bee, and if it's the digital bee
const function ChooseBee(
	options: { any },
	preset: string,
	get_bee: (any) -> (Types.BeeFile?, string?)
): (number?, boolean)
	local best: number?
	local best_score = -math.huge

	for i, option in options do
		if type(option) ~= "table" then
			continue
		end

		const bee, color = get_bee(option)
		if not bee then
			continue
		elseif bee.Type == "Digital" then
			return i, true
		end

		--colorless bees have no color type
		const bee_color = normal_color(color)
		const score = (bee.Lvl or 0) + (if bee_color == preset then 1000 elseif bee_color == "White" then 500 else 0)

		if score > best_score then
			best = i
			best_score = score
		end
	end

	return best, false
end

const function upgrade_level(challenge: Types.RBCChallenge, name: string): number
	for _, upgrade in challenge.ActiveUpgrades or {} do
		if upgrade[1] == name then
			return upgrade[2]
		end
	end
	return 0
end

const function pollen_score(upgrade: Types.RBCUpgrade, preset: string): number
	local score = 0

	for _, mod in upgrade.BuffMods or {} do
		const value = mod.Value or mod.MinValue
		if mod.Type ~= "PollenBonus" or type(value) ~= "number" then
			continue
		end

		const params = mod.Params
		if params and params.Color and params.Color ~= preset then
			continue
		end

		const gain = if mod.Op == "Mul" then value - 1 else value
		--bonuses for one source like bombs only help some hives
		score += if params and params.Tag then gain * 0.25 else gain
	end

	return score
end

const function ChooseUpgrade(
	options: { any },
	challenge: Types.RBCChallenge,
	cogs: number,
	config: Types.StateConfig,
	upgrades: { [string]: Types.RBCUpgrade? }
): number?
	local best: number?
	local best_score = 0

	for i, option in options do
		--bought ones turn into "None"
		if type(option) ~= "table" then
			continue
		end

		const name, cost = option[1], option[2]
		const upgrade = upgrades[name]

		if not upgrade or type(cost) ~= "number" or cost > cogs then
			continue
		end

		const level = upgrade_level(challenge, name)
		if level >= (upgrade.MaxStacks or math.huge) then
			continue
		end

		local score = 0
		if config.rbc_homepage and name == "Homepage" and level < config.rbc_homepage_min then
			score = 1000
		end

		if config.rbc_cog_upgrades then
			for _, mod in upgrade.BuffMods or {} do
				const gain = mod.Value or mod.MinValue or 0
				if (mod.Type == "CogsPerRound" or mod.Type == "RBCMonetize") and gain > 0 then
					score = math.max(score, 100 + gain)
				end
			end
		end

		if config.rbc_upgrades then
			score = math.max(score, pollen_score(upgrade, config.rbc_preset))
		end

		if score > best_score then
			best = i
			best_score = score
		end
	end

	return best
end

export type RBCFieldOptions = {
	read available: (string) -> boolean,
	--best field for a color
	read best: (string) -> string?,
	--field a monster is in
	read monster: (string) -> string?,
}

--- Only looks at unfinished tasks
const function ChooseField(
	quest: Types.RBCQuest,
	progress: { [number]: { number } },
	preset: string,
	options: RBCFieldOptions
): string?
	const function find(get: (Types.RBCQuestTask) -> string?): string?
		for i, task in quest.Tasks do
			const done = progress[i]
			if done and done[1] >= 1 then
				continue
			end

			const field = get(task)
			if field and options.available(field) then
				return field
			end
		end
		return nil
	end

	return find(function(task)
		return task.Zone
	end) or find(function(task)
		return if task.Color then options.best(normal_color(task.Color)) else nil
	end) or find(function(task)
		return if task.MonsterType then options.monster(task.MonsterType) else nil
	end) or options.best(preset)
end

const function QuestDone(quest: Types.RBCQuest, progress: { [number]: { number } }): boolean
	for i in quest.Tasks do
		const task = progress[i]
		if not task or task[1] < 1 then
			return false
		end
	end
	return #quest.Tasks > 0
end

--- Pollen to convert, honey to make, and if there's nothing else left to do
const function ConvertLeft(quest: Types.RBCQuest, progress: { [number]: { number } }): (number, number, boolean)
	local pollen = 0
	local honey = 0
	local only = true

	for i, task in quest.Tasks do
		const done = progress[i]
		const part = if done then done[1] else 0

		if part < 1 then
			const left = (task.Amount or 0) * (1 - part)
			if task.Type == "Convert Pollen" then
				pollen += left
			elseif task.Type == "Make Honey" then
				honey += left
			else
				only = false
			end
		end
	end
	return pollen, honey, only
end

const DRIVES: { [string]: { Tag: string, Item: Types.EggTypeName, Honey: number, Cogs: number } } = {
	Blue = { Tag = "RBBDrive", Item = "BlueDrive", Honey = 250000, Cogs = 50 },
	Red = { Tag = "RBRDrive", Item = "RedDrive", Honey = 250000, Cogs = 50 },
	White = { Tag = "RBWDrive", Item = "WhiteDrive", Honey = 250000, Cogs = 50 },
	Glitched = { Tag = "RBGDrive", Item = "GlitchedDrive", Honey = 1000000, Cogs = 100 },
}

--- Only buys drives you have none of
const function CanBuyDrive(name: string, data: Types.ClientStatCache, honey: number): boolean
	const drive = DRIVES[name]
	const eggs = data.Eggs

	if not drive or (eggs[drive.Item] or 0) > 0 or (eggs.Cog or 0) < drive.Cogs then
		return false
	end

	const bundles = if data.Totals then data.Totals.Bundles else nil
	const count = (if bundles then bundles[drive.Tag] or 0 else 0) + 1
	if honey < drive.Honey * count * count then
		return false
	end

	if name == "Glitched" then
		return (eggs.RedDrive or 0) >= 5 and (eggs.WhiteDrive or 0) >= 5 and (eggs.BlueDrive or 0) >= 5
	end
	return true
end

return {
	State = State,
	Reset = Reset,
	ClearMenu = ClearMenu,
	SetPhase = SetPhase,
	Answered = Answered,
	Recover = Recover,

	Active = Active,
	Running = Running,
	Completed = Completed,
	NormalColor = normal_color,

	ChooseQuest = ChooseQuest,
	ShouldRerollQuest = ShouldRerollQuest,
	RerollCost = RerollCost,
	ChooseBee = ChooseBee,
	ChooseUpgrade = ChooseUpgrade,
	ChooseField = ChooseField,
	QuestDone = QuestDone,
	ConvertLeft = ConvertLeft,
	CanBuyDrive = CanBuyDrive,
}
