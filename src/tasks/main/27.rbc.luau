const Types = require("@s/types")
const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const State = require("@s/state")
const Player = require("@s/services").LocalPlayer
const Remotes = require("@s/remotes")
const Movement = require("@s/movement")
const Field = require("@s/movement/field")
const Shops = require("@s/movement/shops")
const RBC = require("@s/features/rbc")

local next_action = 0
local quit_pending = false
local quit_sent = false
const drive_times: { [string]: number? } = {}

const function cooldown(now: number, duration: number?)
	next_action = now + (duration or 0.5)
end

const function buy_drives(data: Types.ClientStatCache, now: number): boolean
	const selected = Config.State.rbc_buy_drives
	if type(selected) ~= "table" then
		return false
	end
	for _, name in { "Blue", "Red", "White", "Glitched" } do
		if selected[name] ~= true or not RBC.CanBuyDrive(name, data) then
			continue
		end
		const last = drive_times[name]
		if last and now - last < 60 then
			continue
		end
		const bundle = RBC.DriveBundle(name)
		if not bundle then
			continue
		end
		if not Movement.Move(Shops.DigitalBeeShop, bundle) then
			cooldown(now, 15)
			return true
		end
		drive_times[name] = now
		const purchase: Types.PurchaseData = { Category = "Bundle", Type = bundle }
		const ok = Remotes.Event.ItemPackageEvent("Purchase", purchase)
		const console = State.Console
		if ok and console then
			console.Log("Purchased", bundle)
		end
		cooldown(now, 3)
		return true
	end
	return false
end

const function notify(message: string)
	if not RBC.State.Notified then
		RBC.State.Notified = true
		if State.Notify then
			State.Notify("Robo Bear Challenge", message, { Type = "warning" })
		end
	end
end

const function equipment(round: number)
	const preset = RBC.Color(Config.State.rbc_preset)
	if not preset then
		return
	end
	const suffix = string.lower(preset)
	if Config.State.rbc_mask and round >= Config.State.rbc_mask_min_round then
		const item = Config.Values["rbc_" .. suffix .. "_mask"]
		if type(item) == "string" and not State.Character:FindFirstChild(item) then
			const Equip = require("@s/features/equipment").Equip
			Equip(item, true)
		end
	end
	if Config.State.rbc_tool and round >= Config.State.rbc_tool_min_round then
		const item = Config.Values["rbc_" .. suffix .. "_tool"]
		if type(item) == "string" and not State.Character:FindFirstChild(item) then
			const Equip = require("@s/features/equipment").Equip
			Equip(item, true)
		end
	end
end

const function buy_pass(now: number): boolean
	if
		not Config.State.rbc_buy_pass
		or RBC.State.LastPass and now - RBC.State.LastPass < Config.State.rbc_pass_cooldown * 60
	then
		return false
	end
	const toy = workspace.Toys:FindFirstChild("Robo Pass Dispenser")
	const platform = if toy then toy:FindFirstChild("Platform") else nil
	const cost = if toy then toy:FindFirstChild("CostAmount") else nil
	if not toy or not platform or not platform:IsA("BasePart") or not cost or not cost:IsA("IntValue") then
		return false
	end
	if (Remotes.Cache().Eggs.Ticket or 0) < cost.Value then
		return false
	end
	if not Movement.Move(platform.Position, toy.Name) then
		return false
	end
	const text, color = Remotes.Button("Toys", true, Player, toy)
	if not text or color == "Red" then
		return false
	end
	Remotes.Button("Toys", false, Player, toy)
	RBC.State.LastPass = now
	return true
end

const function start_challenge(now: number, continuing: boolean?): boolean
	const data = Remotes.Cache()
	if not continuing and not RBC.HasPass(data) then
		if buy_pass(now) then
			cooldown(now, 3)
			return false
		end
		cooldown(now, 15)
		return true
	end
	if not RBC.Unlocked(data) then
		if not RBC.State.Notified then
			notify("Complete Repairing Robo Bear to unlock the challenge.")
		end
		cooldown(now, 60)
		return true
	end
	if RBC.State.LastStart and now - RBC.State.LastStart < 10 then
		return false
	end
	const npc = workspace.NPCs:FindFirstChild("Robo Bear")
	const platform = if npc then npc:FindFirstChild("Platform") else nil
	if not npc or not platform or not platform:IsA("BasePart") then
		cooldown(now, 15)
		return true
	end
	if not Movement.Move(platform.Position, "Robo Bear") then
		cooldown(now, 15)
		return false
	end
	RBC.State.Starting = true
	RBC.State.Continue = continuing == true
	RBC.State.LastStart = now
	Remotes.Button("NPCs", false, Player, npc)
	cooldown(now, 2)
	return false
end

const function choose_quest(challenge: Types.RBCChallenge, now: number): boolean
	const options = RBC.State.Options
	const config = Config.State
	const remaining = if type(RBC.State.Rerolls) == "number" then RBC.State.Rerolls else nil
	if RBC.ShouldRerollQuest(options, config, challenge.Round, remaining) then
		Remotes.Event.RoboBearReroll()
		RBC.State.Phase = nil
		cooldown(now)
		return false
	end
	const choice = RBC.ChooseQuest(options, config, challenge.Round)
	if choice then
		Remotes.Event.RoboBearQuestSelect(choice)
		RBC.State.Phase = nil
		cooldown(now)
	end
	return false
end

const function choose_bee(challenge: Types.RBCChallenge, now: number): boolean
	const config = Config.State
	const choice, reroll = RBC.ChooseBee(RBC.State.Options, config, function(option)
		const bee = Remotes.StatTools.GetBeeFile(nil, option[1], option[2])
		if not bee then
			return nil, nil
		end
		const definition = Remotes.BeeTypes:Get(bee.Type)
		return bee, if definition then definition.ColorType else nil
	end)
	const cogs = Remotes.Cache().Eggs.Cog or 0
	if reroll and cogs >= RBC.RerollCost(RBC.State.BeeRerolls, challenge.Round) then
		RBC.State.BeeRerolls += 1
		Remotes.Event.RoboBearReroll()
		RBC.State.Phase = nil
		cooldown(now)
	elseif choice then
		Remotes.Event.RoboBearBeeSelect(choice)
		RBC.State.Phase = nil
		cooldown(now)
	end
	return false
end

const function choose_upgrade(challenge: Types.RBCChallenge, now: number): boolean
	const config = Config.State
	const cogs = Remotes.Cache().Eggs.Cog or 0
	const choice = RBC.ChooseUpgrade(RBC.State.Options, challenge, cogs, config, Remotes.RBCUpgrades.GetUpgrades())
	if choice then
		const option = RBC.State.Options[choice]
		if type(option) == "table" and type(option[1]) == "string" then
			RBC.State.Purchased[option[1]] = true
		end
		Remotes.Event.RoboBearUpgradeSelect(choice)
		RBC.State.Phase = nil
		cooldown(now)
		return false
	end
	if
		config.rbc_reroll_upgrades
		and RBC.State.UpgradeRerolls < config.rbc_reroll_upgrades_max
		and next(RBC.State.Purchased)
		and cogs >= RBC.RerollCost(RBC.State.UpgradeRerolls, challenge.Round)
	then
		RBC.State.UpgradeRerolls += 1
		Remotes.Event.RoboBearReroll()
		RBC.State.Phase = nil
		cooldown(now)
		return false
	end
	Remotes.Event.RoboBearRoundStart()
	RBC.State.Phase = nil
	cooldown(now)
	return false
end

const function goo(challenge: Types.RBCChallenge, now: number)
	if Config.State.rbc_goo_method ~= "Gumdrops" or not challenge.ActiveQuest then
		return
	end
	local needs = false
	for _, task in challenge.ActiveQuest.Tasks do
		if type(task) == "table" and task.Type == "Collect Goo" then
			needs = true
			break
		end
	end
	if not needs then
		return
	end
	const data = Remotes.Cache()
	const current = Field.Find(State.Root.Position)
	const target = RBC.Field(challenge.ActiveQuest, Config.State, Field.FieldNames)
	if not current or current ~= target or (data.Eggs.Gumdrops or 0) <= 0 then
		return
	end
	const last = data.PlayerActiveTimes.Gumdrops
	if not last or now - last >= 2.5 then
		Remotes.Event.PlayerActivesCommand({ Name = "Gumdrops" })
		data.PlayerActiveTimes.Gumdrops = now
	end
end

Manager.Add("rbc", function(context)
	if not Config.State.rbc_enabled then
		return true
	end
	const now = os.clock()
	if now < next_action then
		return if RBC.State.Phase or RBC.State.Starting then false else true
	end
	const data = Remotes.Cache()
	const challenge = RBC.Active(data)
	if RBC.State.Phase == "end" then
		Remotes.Event.RoboBearClaimRewards()
		Remotes.CloseRBCPrompt()
		RBC.State.Phase = nil
		RBC.State.Ended = true
		RBC.State.LastClaim = now
		quit_pending, quit_sent = false, false
		cooldown(now, 2)
		return true
	end
	if not challenge then
		RBC.State.Ended = nil
		if RBC.State.LastClaim and now - RBC.State.LastClaim < 3 then
			return true
		end
		if buy_drives(data, now) then
			return false
		end
		return start_challenge(now)
	end
	RBC.SetRound(challenge.Round)
	if RBC.State.Ended then
		return true
	end
	if RBC.AtLimit(challenge, Config.State) and not RBC.Quit(challenge, Config.State) then
		if not RBC.State.Notified then
			notify(`Automation stopped at round {challenge.Round}.`)
		end
		Config.Set("rbc_enabled", false)
		return true
	end
	if RBC.State.Phase == "quest" then
		if
			quit_pending
			or RBC.Quit(challenge, Config.State) and challenge.Round > Config.State.rbc_disable_at_round_min
		then
			Remotes.Event.RoboBearRoundEnd(true)
			RBC.State.Phase = nil
			quit_pending = false
			cooldown(now)
			return false
		end
		return choose_quest(challenge, now)
	elseif RBC.State.Phase == "bee" then
		return choose_bee(challenge, now)
	elseif RBC.State.Phase == "upgrade" then
		return choose_upgrade(challenge, now)
	end
	if not RBC.Running(challenge) then
		if challenge.RoundState == "Complete" and not quit_sent then
			if buy_drives(data, now) then
				return false
			end
			if quit_pending then
				quit_sent = true
				Remotes.Event.RoboBearRoundEnd(true)
				cooldown(now, 3)
				return false
			end
			return start_challenge(now, true)
		elseif challenge.RoundState == "Complete" and quit_pending and quit_sent then
			return start_challenge(now, true)
		end
		return true
	end
	if quit_pending and challenge.Round > Config.State.rbc_disable_at_round_min then
		Remotes.Event.RoboBearRoundEnd(true)
		quit_pending = false
		cooldown(now, 3)
		return false
	end
	if not context.Cancelled and not Remotes.IsPlayerFrozen() then
		equipment(challenge.Round)
		if Config.State.rbc_materials then
			require("@s/features/materials").Run(context, { UseConfig = true, Skip = true }, data, true)
		end
		goo(challenge, workspace:GetServerTimeNow())
	end
	if challenge.ActiveQuest and #challenge.ActiveQuest.Tasks > 0 then
		const progress = Remotes.QuestProgress(challenge.ActiveQuest.Tasks, data, nil, nil)
		if RBC.Complete(progress) then
			if RBC.Quit(challenge, Config.State) then
				quit_pending = true
			end
			Remotes.Event.RoboBearRoundEnd(false)
			cooldown(now, 3)
			return false
		end
	end
	return true
end, nil, { "Passive" })

const function refresh()
	next_action = 0
	quit_pending, quit_sent = false, false
	table.clear(drive_times)
	Manager.Cancel("rbc", Config.State.rbc_enabled, State.Task1, "Cancelled", true)
	if not Config.State.rbc_enabled then
		RBC.Reset()
		RBC.State.Ended = nil
	end
end

refresh()
Config.OnChange("rbc_enabled", refresh)
return nil
