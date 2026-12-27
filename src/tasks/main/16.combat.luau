const Types = require("@s/types")
const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const State = require("@s/state")
const Items = require("@s/listeners/state").Items
const Field = require("@s/movement/field")
const Movement = require("@s/movement")
const Farm = require("@s/tasks").Farm
const Services = require("@s/services")
const Combat = require("@s/features/combat")
const Quests = require("@s/features/quests")
const Materials = require("@s/features/materials")
const Remotes = require("@s/remotes")

const attempts: { [string]: number? } = {}
local ant_started = false
local ant_finished: number?

const function alive(model: Model?): boolean
	if not model or not model.Parent then
		return false
	end
	const finished = model:FindFirstChild("Finished")
	if finished and finished:IsA("BoolValue") and finished.Value then
		return false
	end
	const humanoid = model:FindFirstChild("Humanoid")
	return not (humanoid and humanoid:IsA("Humanoid") and humanoid.Health <= 0)
end

const function root(model: Model?): BasePart?
	if not model or not alive(model) then
		return nil
	end
	const part = model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart
	return if part and part:IsA("BasePart") then part else nil
end

const function mob_name(model: Model): string
	const kind = model:FindFirstChild("MonsterType")
	return if kind and kind:IsA("StringValue") and kind.Value ~= "" then kind.Value else model.Name
end

const function move(target: Vector3, name: string, range: number): boolean
	const position = State.Root.Position
	const dx, dz = target.X - position.X, target.Z - position.Z
	if dx * dx + dz * dz <= range * range then
		return true
	end
	if dx * dx + dz * dz <= 50 * 50 then
		State.Humanoid:Move(Vector3.new(dx, 0, dz).Unit, false)
		return true
	end
	return Movement.Move(target, name)
end

const function fight(name: string, model: Model?, context: Types.Context, field: string?): boolean
	const part = root(model)
	if not part then
		return false
	end
	const stingers = if Config.State.stingers then Config.State.stingers_wl[name] else nil
	const saw = if Config.State.starsaw then Config.State.starsaw_wl[name] else nil
	if stingers or saw then
		Materials.Run(context, { Skip = true, Stingers = stingers, StarSaw = saw })
	end
	if name == "Coconut Crab" and Config.State.crab_oil then
		Materials.Run(context, { Skip = true, Oil = true })
	end
	const console = State.Console
	if console then
		console.Status(true, "Fighting", name)
	end
	if not move(part.Position, name, 15) then
		return false
	end
	if field and Field.Find(State.Root.Position) == field then
		Field.Set(field, true)
		Farm({ IgnoreAvoidMobs = true, Origin = part.Position, Range = 40, XFlame = true } :: Types.Context)
	end
	return true
end

const function toy(name: string): (Instance?, BasePart?)
	const instance = workspace.Toys:FindFirstChild(name)
	const platform = if instance then instance:FindFirstChild("Platform") else nil
	return instance, if platform and platform:IsA("BasePart") then platform else nil
end

const function button(instance: Instance, text: boolean): (string?, string?, boolean?, boolean?)
	if text then
		return Remotes.Button("Toys", true, Services.LocalPlayer, instance)
	end
	Remotes.Button("Toys", false, Services.LocalPlayer, instance)
	return nil, nil, nil, nil
end

const function ant(context: Types.Context): boolean
	const instance, platform = toy("Ant Challenge")
	if not instance or not platform then
		return false
	end
	const busy = instance:FindFirstChild("Busy")
	const active = busy and busy:IsA("BoolValue") and busy.Value
	if ant_started then
		if active then
			Field.Set("Ant Field", true)
			if Field.Find(State.Root.Position) ~= "Ant Field" then
				const field = workspace.FlowerZones:FindFirstChild("Ant Field")
				if field and field:IsA("BasePart") then
					Movement.Move(field.Position, "Ant Field")
				end
			end
			Farm({ IgnoreAvoidMobs = true } :: Types.Context)
			return true
		end
		ant_started = false
		ant_finished = os.clock()
	end
	if active or State.Bees < 20 or (ant_finished and os.clock() - ant_finished < 30) then
		return false
	end
	const data = Remotes.Cache()
	if (data.Eggs.AntPass or 0) <= 0 then
		if not Config.State.ant_buy_pass then
			return false
		end
		const dispenser, spot = toy("Ant Pass Dispenser")
		if not dispenser or not spot then
			return false
		end
		const cost = dispenser:FindFirstChild("CostAmount")
		if not cost or not cost:IsA("IntValue") or (data.Eggs.Ticket or 0) < cost.Value then
			return false
		end
		const last = attempts["Ant Pass Dispenser"]
		if last and os.clock() - last < 30 then
			return false
		end
		attempts["Ant Pass Dispenser"] = os.clock()
		if not Movement.Move(spot.Position, "Ant Pass Dispenser") then
			return false
		end
		const _, color = button(dispenser, true)
		if color ~= "Red" then
			button(dispenser, false)
		end
		return true
	end
	const last = attempts["Ant Challenge"]
	if last and os.clock() - last < 30 then
		return false
	end
	attempts["Ant Challenge"] = os.clock()
	if not Movement.Move(platform.Position, "Ant Challenge") then
		return false
	end
	const _, color = button(instance, true)
	if color == "Red" then
		return false
	end
	button(instance, false)
	const started = Services.WaitWhile(function()
		return not context.Cancelled and not (busy and busy:IsA("BoolValue") and busy.Value)
	end, 5)
	if started and not context.Cancelled then
		ant_started = true
	end
	return started
end

Manager.Add("combat", function(context)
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
	const quests = if Config.State.quest_enabled then Quests.State.Priority else nil
	for _, boss in Combat.Bosses do
		const requested = Config.State.quest_mobs and Combat.QuestMob(boss.Name, quests)
		if not (Config.Values[boss.Config] or requested) or (boss.Name == "Coconut Crab" and State.Bees < 35) then
			continue
		end
		const model = (Items :: any)[boss.Key] :: Model?
		if alive(model) then
			if fight(boss.Name, model, context, boss.Field) then
				return false
			end
		elseif Remotes.IsMobReady(boss.Spawner) then
			const spawner = workspace.MonsterSpawners:FindFirstChild(boss.Spawner)
			if spawner and spawner:IsA("BasePart") then
				const last = attempts[boss.Spawner]
				if not last or os.clock() - last >= 60 then
					attempts[boss.Spawner] = os.clock()
					if not Movement.Move(spawner.Position, boss.Name) then
						continue
					end
					return false
				end
			end
		end
	end
	if
		(Config.State.mondo or (Config.State.quest_mobs and Combat.QuestMob("Mondo Chick", quests)))
		and alive(Items.Mondo)
	then
		if fight("Mondo Chick", Items.Mondo, context, "Mountain Top Field") then
			return false
		end
	end
	const vicious = Items.Vicious
	if vicious then
		const requested = Config.State.quest_mobs and Combat.QuestMob("Vicious Bee", quests)
		const last = data.MonsterTimes["Vicious Bee"]
			or data.MonsterTimes.ViciousBee
			or Items.KillTime["Vicious Bee"]
			or Items.KillTime.ViciousBee
		if
			Combat.Vicious(Config.State, vicious.Lvl, vicious.Gifted, last, workspace:GetServerTimeNow(), requested)
			and fight("Vicious Bee", vicious.Instance, context, vicious.Field)
		then
			return false
		end
	end
	const position = State.Root.Position
	for model in Items.Mob do
		if not model:IsA("Model") or not alive(model) then
			continue
		end
		const name = mob_name(model)
		const key = Combat.MobConfig(name)
		if not (key and Config.Values[key] or Config.State.quest_mobs and Combat.QuestMob(name, quests)) then
			continue
		end
		const part = root(model)
		if not part then
			continue
		end
		const field = Field.Find(part.Position)
		if field ~= State.FieldName and (position - part.Position).Magnitude > 100 then
			continue
		end
		if fight(name, model, context, field) then
			return false
		end
	end
	if Config.State.aphid or (Config.State.quest_mobs and Combat.QuestMob("Aphid", quests)) then
		for model, aphid in Items.Aphid do
			if
				model:IsA("Model")
				and alive(model)
				and (aphid.Field == State.FieldName or (position - aphid.Root.Position).Magnitude < 100)
			then
				if fight("Aphid", model, context, aphid.Field) then
					return false
				end
			end
		end
	end
	if Config.State.ant or (Config.State.quest_ants and Combat.QuestAnt(quests)) then
		if ant(context) then
			return false
		end
	end
	return true
end)

const function refresh()
	table.clear(attempts)
	const enabled = Config.State.king_beetle
		or Config.State.tunnel_bear
		or Config.State.crab
		or Config.State.snail
		or Config.State.mondo
		or Config.State.vicious
		or Config.State.aphid
		or Config.State.ladybug
		or Config.State.beetle
		or Config.State.spider
		or Config.State.mantis
		or Config.State.scorpion
		or Config.State.werewolf
		or Config.State.ant
		or (Config.State.quest_enabled and (Config.State.quest_mobs or Config.State.quest_ants))
	Manager.Cancel("combat", enabled, State.Task1, "Cancelled", true)
end

refresh()
for _, key in
	{
		"king_beetle",
		"tunnel_bear",
		"crab",
		"snail",
		"mondo",
		"vicious",
		"aphid",
		"ladybug",
		"beetle",
		"spider",
		"mantis",
		"scorpion",
		"werewolf",
		"ant",
		"quest_enabled",
		"quest_mobs",
		"quest_ants",
	}
do
	Config.OnChange(key, refresh)
end
return nil
