const Types = require("@s/types")
const StateConfig = require("@s/core/config").State
const Items = require("@s/listeners/state").Items

const State = require("@s/state")
const Context = State.Context

const Manager = require("@s/core/manager")
const EnabledTasks = Manager.EnabledTasks

const Player = require("@s/services").LocalPlayer
const Listeners = require("@s/core/listeners")

const FindField = require("@s/movement/field").Find
const IsViciousAllowed = require("@s/features/vicious").IsAllowed
const MobLoot = require("@s/features/mob_loot")

const Mobs = Items.Mob
const tracked_bosses: { [Instance]: BossKey? } = {}
type BossKey = "CocoCrab" | "KingBeetle" | "StumpSnail" | "TunnelBear"

const boss_keys: { read [string]: BossKey? } = {
	["Coconut Crab (Lvl 12)"] = "CocoCrab",
	["King Beetle (Lvl 7)"] = "KingBeetle",
	["Stump Snail (Lvl 6)"] = "StumpSnail",
	["Tunnel Bear (Lvl 9)"] = "TunnelBear",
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

--- The body stays for a moment, so the loot around it must not be avoided
const function watch_aphid(instance: Model, data: Types.AphidData)
	const humanoid = instance:FindFirstChildOfClass("Humanoid") or instance:WaitForChild("Humanoid", 2)
	if not humanoid or not humanoid:IsA("Humanoid") then
		return
	end

	const function check()
		if humanoid.Health <= 0 and not data.Dead then
			data.Dead = true
			MobLoot.Died(data.Field, data.Root.Position)
		end
	end

	humanoid.HealthChanged:Connect(check)
	check()
end

const function added(instance: Instance)
	if not instance:IsA("Model") then
		return
	end

	const name = instance.Name
	if name == "Mondo Chick (Lvl 8)" then
		Items.Mondo = instance
		EnabledTasks.avoid_mondo = true

		if State.Task1 and EnabledTasks.mondo then
			Context.Cancelled = true
		elseif State.Task2 then
			Context.Cancelled2 = true
		end

		return
	end

	const key = boss_keys[name]
	if key then
		const target = instance:WaitForChild("Target", 2)
		if not target or not target:IsA("ObjectValue") or not instance.Parent or not Listeners.Get("monsters1") then
			return
		end

		if target.Value == Player then
			tracked_bosses[instance] = key
			set_boss(key, instance)
		end

		return
	end

	const bucket = find_bucket(name)
	if bucket then
		bucket[instance] = true
		return
	end

	const vicious = string.find(name, "Vicious", 1, true) ~= nil
	const aphid = not vicious and string.find(name, "Aphid", 1, true) ~= nil

	if vicious or aphid then
		const root = instance:WaitForChild("HumanoidRootPart", 2)
		if not root or not root:IsA("BasePart") or not instance.Parent or not Listeners.Get("monsters1") then
			return
		end

		const field = FindField(root.Position)
		if not field then
			return
		end

		if vicious then
			const data = {
				Instance = instance,
				Gifted = string.find(name, "Gifted Vicious", 1, true) ~= nil,
				Lvl = tonumber(string.match(name, "%d+")) or 1,
				Field = field,
				Root = root,
			}

			Items.Vicious = data
			EnabledTasks.vicious = StateConfig.vicious
			EnabledTasks.avoid_vicious = true

			if not Items.SproutLooting and not Items.PuffshroomLooting and IsViciousAllowed(data) then
				Manager.CancelTask1("vicious")
			end
		else
			const data: Types.AphidData = { Field = field, Root = root }

			if StateConfig.aphid then
				Items.Aphid[instance] = data
				EnabledTasks.avoid_aphid = true
			end

			watch_aphid(instance, data)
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
	const key = tracked_bosses[instance]
	const vicious = Items.Vicious

	if key then
		tracked_bosses[instance] = nil
		set_boss(key, nil)
	elseif Items.Mondo == instance then
		Items.Mondo = nil
		EnabledTasks.avoid_mondo = nil
	elseif vicious and vicious.Instance == instance then
		Items.Vicious = nil
		EnabledTasks.avoid_vicious = nil
		EnabledTasks.vicious = nil
	elseif Items.Aphid[instance] then
		const data = Items.Aphid[instance]
		Items.Aphid[instance] = nil

		if data and not data.Dead then
			data.Dead = true
			MobLoot.Died(data.Field, data.Root.Position)
		end

		if not next(Items.Aphid) then
			EnabledTasks.avoid_aphid = nil
		end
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
