const Types = require("@s/types")
const MondoSchedule = require("@s/features/mondo_schedule")
const StateConfig = require("@s/core/config").State
const Items = require("@s/listeners/state").Items

const State = require("@s/state")
const Context = State.Context

const Manager = require("@s/core/manager")
const EnabledTasks = Manager.EnabledTasks

const Player = require("@s/services").LocalPlayer
const Listeners = require("@s/core/listeners")
const FindField = require("@s/movement/field").Find

const Mobs = Items.Mob
const tracked_bosses: { [Instance]: BossKey? } = {}
type BossKey = "CocoCrab" | "KingBeetle" | "StumpSnail" | "TunnelBear"

const watches: { [Instance]: string? } = {}
local serial = 0
const boss_keys: { read [string]: BossKey? } = {
	["Coconut Crab"] = "CocoCrab",
	["King Beetle"] = "KingBeetle",
	["Stump Snail"] = "StumpSnail",
	["Tunnel Bear"] = "TunnelBear",
}
const partial_buckets: { read [string]: Types.MonsterBucket? } = {
	Stick = Items.StickBug,
	Snowbear = Items.Snowbear,
	["Windy Bee"] = Items.WindyMob,
	["Commando Chick"] = Items.Commando,
}

const function find_bucket(name: string): Types.MonsterBucket?
	for search, bucket in partial_buckets do
		if string.find(name, search, 1, true) then
			return bucket
		end
	end

	return nil
end

const function set_boss(key: BossKey, model: Model?)
	Items[key] = model

	if key == "StumpSnail" then
		EnabledTasks.avoid_snail = if model then true else nil
	end
end

const function added(instance: Instance)
	if not instance:IsA("Model") then
		return
	end

	const name = instance.Name
	if name == "Mondo Chick" or string.match(name, "^Mondo Chick %(Lvl %d+%)$") then
		Items.Mondo = instance
		EnabledTasks.avoid_mondo = true

		if EnabledTasks.mondo and not MondoSchedule.Expired() then
			Manager.CancelTask1("mondo")
		end

		return
	end

	const key = boss_keys[(string.gsub(name, " %(Lvl %d+%)$", ""))]
	if key then
		const target = instance:WaitForChild("Target", 2)
		if not target or not target:IsA("ObjectValue") or not instance.Parent or not Listeners.Get("monsters1") then
			return
		end

		if instance.Parent ~= workspace.Monsters or watches[instance] then
			return
		end
		serial += 1
		const watch = "boss_target_" .. tostring(serial)
		watches[instance] = watch
		const function sync()
			if watches[instance] ~= watch then
				return
			end
			const owner = target.Value
			if owner and (owner == Player or owner == Player.Character) then
				tracked_bosses[instance] = key
				set_boss(key, instance)
			else
				tracked_bosses[instance] = nil
				if Items[key] == instance then
					set_boss(key, nil)
				end
			end
		end
		Listeners.Add(watch, target:GetPropertyChangedSignal("Value"):Connect(sync))
		sync()

		return
	end

	const bucket = find_bucket(name)
	if bucket then
		bucket[instance] = true
		if bucket == Items.WindyMob and EnabledTasks.windy then
			Manager.CancelTask1("windy")
		end
		return
	end

	const vicious = string.find(name, "Vicious", 1, true) ~= nil
	const aphid = not vicious and string.find(name, "Aphid", 1, true) ~= nil

	if vicious or aphid then
		if aphid and not StateConfig.aphid then
			return
		end

		const root = instance:WaitForChild("HumanoidRootPart", 2)
		if not root or not root:IsA("BasePart") or not instance.Parent or not Listeners.Get("monsters1") then
			return
		end

		const field = FindField(root.Position)
		if not field then
			return
		end

		if vicious then
			Items.Vicious = {
				Instance = instance,
				Gifted = string.find(name, "Gifted Vicious", 1, true) ~= nil,
				Lvl = tonumber(string.match(name, "%d+")) or 1,
				Field = field,
				Root = root,
			}

			if EnabledTasks.vicious then
				Manager.CancelTask1("vicious")
			end
			EnabledTasks.avoid_vicious = true
		else
			Items.Aphid[instance] = { Field = field, Root = root }
			EnabledTasks.avoid_aphid = true
		end
	else
		Mobs[instance] = true
		const t1 = State.Task1

		if t1 and t1.Name == "ant_challenge" then
			Context.Cancelled = true
		end

		if
			StateConfig.avoid_mobs
			and (
				string.find(name, "Ladybug", 1, true)
				or string.find(name, "Rhino", 1, true)
				or name == "Spider (Lvl 4)"
				or string.find(name, "Mantis", 1, true)
				or string.find(name, "Scorpion", 1, true)
				or name == "Werewolf (Lvl 7)"
			)
		then
			const target = instance:WaitForChild("Target", 2)
			if target and target:IsA("ObjectValue") and instance.Parent and Listeners.Get("monsters1") then
				const value = target.Value

				if value and value.Name == Player.Name then
					Manager.Cancel("avoid_mobs", true, State.Task2, "Cancelled2", true)
				end
			end
		end
	end
end

const function removed(instance: Instance)
	const watch = watches[instance]
	if watch then
		watches[instance] = nil
		Listeners.Disconnect(watch)
	end
	const key = tracked_bosses[instance]
	const vicious = Items.Vicious

	if key then
		tracked_bosses[instance] = nil
		if Items[key] == instance then
			set_boss(key, nil)
		end
	elseif Items.Mondo == instance then
		Items.Mondo = nil
		EnabledTasks.avoid_mondo = nil
	elseif vicious and vicious.Instance == instance then
		Items.Vicious = nil
		EnabledTasks.avoid_vicious = nil
	elseif Items.Aphid[instance] then
		Items.Aphid[instance] = nil
		if not next(Items.Aphid) then
			EnabledTasks.avoid_aphid = nil
		end
	elseif Items.WindyMob[instance] then
		Items.WindyMob[instance] = nil
	elseif Mobs[instance] then
		Mobs[instance] = nil
	elseif instance:IsA("Model") then
		const bucket = find_bucket(instance.Name)

		if bucket then
			bucket[instance] = nil
		end
	end
end

const monsters = workspace.Monsters
Listeners.Add("monsters1", monsters.ChildAdded:Connect(added))
Listeners.Add("monsters2", monsters.ChildRemoved:Connect(removed))

for _, instance in monsters:GetChildren() do
	task.spawn(added, instance)
end

return nil
