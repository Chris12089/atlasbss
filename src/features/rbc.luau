const Types = require("@s/types")

type QuestTask = {
	Type: string,
	Zone: string?,
	Color: string?,
	Tag: string?,
	MonsterType: string?,
	Amount: number?,
	StartValue: number?,
	AtHive: boolean?,
}

type Quest = {
	Tasks: { QuestTask },
	Reward: number?,
	Tag: string?,
}

type Bee = { Type: string, Lvl: number? }
type Option = { [number]: any }
type Upgrade = {
	MaxStacks: number?,
	BuffMods: { { Type: string, Op: string?, Value: number?, MinValue: number?, MaxValue: number? } }?,
}

type Config = {
	read rbc_enabled: boolean?,
	read rbc_preset: string?,
	read rbc_highest_cog: boolean?,
	read rbc_cog_convert: boolean?,
	read rbc_cog_max_round: number?,
	read rbc_reroll_quests: boolean?,
	read rbc_reroll_quests_min: number?,
	read rbc_reroll_bees: boolean?,
	read rbc_reroll_bees_max: number?,
	read rbc_cog_upgrades: boolean?,
	read rbc_reroll_upgrades: boolean?,
	read rbc_reroll_upgrades_max: number?,
	read rbc_homepage: boolean?,
	read rbc_homepage_min: number?,
	read rbc_best_blue_field: string?,
	read rbc_best_red_field: string?,
	read rbc_best_white_field: string?,
	read rbc_quit_at_round: boolean?,
	read rbc_disable_at_round: boolean?,
	read rbc_disable_at_round_min: number?,
	read rbc_buy_pass: boolean?,
	read rbc_pass_cooldown: number?,
	read rbc_gold_cog: boolean?,
	read rbc_gold_cog_max: number?,
}

type State = {
	Phase: string?,
	Options: { any },
	Rerolls: number?,
	Round: number?,
	BeeRerolls: number,
	UpgradeRerolls: number,
	Purchased: { [string]: boolean? },
	Starting: boolean?,
	Continue: boolean?,
	Ended: boolean?,
	LastClaim: number?,
	LastStart: number?,
	LastPass: number?,
	Notified: boolean?,
}

const State: State = {
	Options = {},
	BeeRerolls = 0,
	UpgradeRerolls = 0,
	Purchased = {},
}

const COLORS: { [string]: boolean? } = { Blue = true, Red = true, White = true }
const DEFAULT_FIELDS: { [string]: { string } } = {
	Blue = { "Blue Flower Field", "Bamboo Field", "Stump Field", "Pine Tree Forest", "Coconut Field" },
	Red = { "Strawberry Field", "Rose Field", "Mushroom Field", "Pepper Patch" },
	White = { "Sunflower Field", "Dandelion Field", "Spider Field", "Pineapple Patch", "Pumpkin Patch" },
}

const function Reset()
	State.Phase = nil
	State.Options = {}
	State.Rerolls = nil
	State.Round = nil
	State.BeeRerolls = 0
	State.UpgradeRerolls = 0
	State.Starting = nil
	State.Continue = nil
	State.Ended = nil
	State.Notified = nil
	table.clear(State.Purchased)
end

const function SetRound(round: number?)
	if round ~= State.Round then
		State.Round = round
		State.BeeRerolls = 0
		State.UpgradeRerolls = 0
		State.Notified = nil
		table.clear(State.Purchased)
	end
end

const function SetOptions(phase: string, options: { any }?, rerolls: number?)
	State.Phase = phase
	State.Options = if type(options) == "table" then options else {}
	State.Rerolls = rerolls
end

const function Active(data: Types.ClientStatCache): Types.RBCChallenge?
	const log = data.RoboChallenges
	return if log then log.ActiveChallenge else nil
end

const function Running(challenge: Types.RBCChallenge?): boolean
	if not challenge then
		return false
	end
	return challenge.RoundState ~= nil and challenge.RoundState ~= "Complete" and challenge.RoundState ~= "Lost"
end

const function HasPass(data: Types.ClientStatCache): boolean
	return (data.Eggs.RoboPass or 0) > 0
end

const function Unlocked(data: Types.ClientStatCache): boolean
	return table.find(data.Quests.Completed, "Robo1") ~= nil
end

const function color(value: string?): string?
	if value == "None" then
		return "White"
	end
	return if value and COLORS[value] then value else nil
end

const function quest_color(quest: Quest?): string?
	if not quest then
		return nil
	end
	for _, task in quest.Tasks do
		const value = color(task.Color)
		if value then
			return value
		end
	end
	return nil
end

const function has_convert(quest: Quest): boolean
	for _, task in quest.Tasks do
		if task.Type == "Convert Pollen" then
			return true
		end
	end
	return false
end

const function ChooseQuest(options: { Quest }, config: Config, round: number): number?
	local best: number?
	local score = -math.huge
	const highest = config.rbc_highest_cog and round <= (config.rbc_cog_max_round or 9)
	for index, quest in options do
		if type(quest) ~= "table" or type(quest.Tasks) ~= "table" then
			continue
		end
		const reward = if type(quest.Reward) == "number" then quest.Reward else 0
		const matching = quest_color(quest) == color(config.rbc_preset)
		const convert = has_convert(quest)
		const allowed = not convert or config.rbc_cog_convert
		const value = if highest
			then (if allowed then 1000 + reward else -1000 + reward)
			else (if matching then 100 else 0) + reward / 100
		if value > score then
			best = index
			score = value
		end
	end
	return best
end

const function ShouldRerollQuest(options: { Quest }, config: Config, round: number, rerolls: number?): boolean
	if
		#options == 0
		or not config.rbc_reroll_quests
		or round < (config.rbc_reroll_quests_min or 10)
		or not rerolls
		or rerolls <= 0
	then
		return false
	end
	local matching = false
	for _, quest in options do
		if type(quest) == "table" and quest_color(quest) == color(config.rbc_preset) then
			matching = true
			break
		end
	end
	return not matching
end

const function ChooseBee(options: { Option }, config: Config, get: (Option) -> (Bee?, string?)): (number?, boolean)
	local digital: number?
	local best: number?
	local score = -math.huge
	const preset = color(config.rbc_preset)
	for index, option in options do
		if type(option) ~= "table" then
			continue
		end
		const bee, kind = get(option)
		if not bee then
			continue
		end
		if bee.Type == "Digital" then
			digital = index
		end
		const value = (if kind == preset then 1000 else if kind == "White" or kind == "None" then 500 else 0)
			+ (bee.Lvl or 0)
		if value > score then
			best = index
			score = value
		end
	end
	if digital then
		return digital, false
	end
	const reroll = config.rbc_reroll_bees and State.BeeRerolls < (config.rbc_reroll_bees_max or 2)
	return best, reroll == true
end

-- Matches RoboBearChallengeConstants.GetBeeRerollCost / GetUpgradeRerollCost.
const function RerollCost(count: number, round: number): number
	const base = 4 + 8 * (math.clamp(round, 1, 25) - 1) / 24
	return math.floor(base + base * 0.5 * math.max(count, 0) + 0.5)
end

const function HasUpgrade(challenge: Types.RBCChallenge, name: string): number
	for _, entry in challenge.ActiveUpgrades or {} do
		if type(entry) == "table" and entry[1] == name and type(entry[2]) == "number" then
			return entry[2]
		end
	end
	return 0
end

const function ChooseUpgrade(
	options: { any },
	challenge: Types.RBCChallenge,
	cogs: number,
	config: Config,
	upgrades: { [string]: Upgrade }
): number?
	local best: number?
	local score = -math.huge
	for index, option in options do
		if type(option) ~= "table" or type(option[1]) ~= "string" or type(option[2]) ~= "number" then
			continue
		end
		const name = option[1]
		const cost = option[2]
		const definition = upgrades[name]
		const level = HasUpgrade(challenge, name)
		if
			cost > cogs
			or State.Purchased[name]
			or definition and definition.MaxStacks and level >= definition.MaxStacks
		then
			continue
		end
		local value = 0
		if config.rbc_homepage and name == "Homepage" and level < (config.rbc_homepage_min or 1) then
			value = 1000
		end
		if config.rbc_cog_upgrades and definition and definition.BuffMods then
			for _, mod in definition.BuffMods do
				const gain = mod.Value or mod.MinValue or 0
				if mod.Type == "CogsPerRound" and gain > 0 then
					value = math.max(value, 100 + gain)
				elseif mod.Type == "RBCMonetize" then
					value = math.max(value, 101)
				end
			end
		end
		if value > 0 and value > score then
			best = index
			score = value
		end
	end
	return best
end

const function Field(quest: Quest?, config: Config, available: { [string]: boolean? }?): string?
	if not quest then
		return nil
	end
	for _, task in quest.Tasks do
		if task.Zone and task.Zone ~= "Ant Field" and (not available or available[task.Zone]) then
			return task.Zone
		end
	end
	for _, task in quest.Tasks do
		if task.Zone == "Ant Field" and (not available or available[task.Zone]) then
			return task.Zone
		end
	end
	const preset = quest_color(quest) or color(config.rbc_preset)
	if not preset then
		return nil
	end
	local chosen = if preset == "Blue"
		then config.rbc_best_blue_field
		elseif preset == "Red" then config.rbc_best_red_field
		else config.rbc_best_white_field
	if chosen and chosen ~= "None" and (not available or available[chosen]) then
		return chosen
	end
	for _, name in DEFAULT_FIELDS[preset] or {} do
		if not available or available[name] then
			return name
		end
	end
	return nil
end

const function Complete(progress: { [number]: { number } }?): boolean
	if type(progress) ~= "table" or #progress == 0 then
		return false
	end
	for _, entry in progress do
		if type(entry) ~= "table" or type(entry[1]) ~= "number" or entry[1] < 1 then
			return false
		end
	end
	return true
end

const function AtLimit(challenge: Types.RBCChallenge, config: Config): boolean
	return config.rbc_disable_at_round == true and challenge.Round >= (config.rbc_disable_at_round_min or 15)
end

const function Quit(challenge: Types.RBCChallenge, config: Config): boolean
	return config.rbc_quit_at_round == true and challenge.Round >= (config.rbc_disable_at_round_min or 15)
end

const DRIVE_TAGS: { [string]: string } = {
	White = "RBWDrive",
	Red = "RBRDrive",
	Blue = "RBBDrive",
	Glitched = "RBGDrive",
}
const DRIVE_ITEMS: { [string]: string } = {
	White = "WhiteDrive",
	Red = "RedDrive",
	Blue = "BlueDrive",
	Glitched = "GlitchedDrive",
}

const function DriveBundle(name: string): string?
	return if DRIVE_TAGS[name] then `Robo Bear {name} Drive` else nil
end

const function DriveCost(name: string, count: number): (number?, number?)
	if not DRIVE_TAGS[name] or type(count) ~= "number" or count ~= count or count < 0 or count >= math.huge then
		return nil, nil
	end
	const next_count = math.floor(count) + 1
	if name == "Glitched" then
		return 1000000 * next_count * next_count, 100
	end
	return 250000 * next_count * next_count, 50
end

const function CanBuyDrive(name: string, data: Types.ClientStatCache): boolean
	const tag = DRIVE_TAGS[name]
	const item = DRIVE_ITEMS[name]
	if not tag or not item or (data.Eggs[item] or 0) > 0 then
		return false
	end
	const counts = if data.Totals then data.Totals.Bundles else nil
	const honey, cogs = DriveCost(name, if counts then counts[tag] or 0 else 0)
	if not honey or not cogs or (data.Honey or 0) < honey or (data.Eggs.Cog or 0) < cogs then
		return false
	end
	if name == "Glitched" then
		const log = data.RoboChallenges
		return log ~= nil
			and (log.HighestRound or 0) >= 15
			and (data.Eggs.RedDrive or 0) >= 5
			and (data.Eggs.WhiteDrive or 0) >= 5
			and (data.Eggs.BlueDrive or 0) >= 5
	end
	return true
end

return {
	State = State,
	Reset = Reset,
	SetRound = SetRound,
	SetOptions = SetOptions,
	Active = Active,
	Running = Running,
	HasPass = HasPass,
	Unlocked = Unlocked,
	Color = color,
	QuestColor = quest_color,
	ChooseQuest = ChooseQuest,
	ShouldRerollQuest = ShouldRerollQuest,
	ChooseBee = ChooseBee,
	RerollCost = RerollCost,
	HasUpgrade = HasUpgrade,
	ChooseUpgrade = ChooseUpgrade,
	Field = Field,
	Complete = Complete,
	AtLimit = AtLimit,
	Quit = Quit,
	DriveBundle = DriveBundle,
	DriveCost = DriveCost,
	CanBuyDrive = CanBuyDrive,
}
