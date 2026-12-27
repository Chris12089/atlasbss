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
const Mob = require("@s/features/mob_avoidance")

const Mobs = Items.Mob
const tracked_bosses: { [Instance]: BossKey? } = {}
const target_connections: { [Model]: RBXScriptConnection? } = {}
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
		EnabledTasks.avoidsnail = if model then true else nil
	end
end

const function watch_target(model: Model)
	if target_connections[model] then
		return
	end

	const target = model:WaitForChild("Target", 2)
	if not target or not target:IsA("ObjectValue") or not model.Parent or not Mobs[model] then
		return
	end

	const function changed()
		if State.Active and StateConfig.avoid_mobs and Mob.Targets(target.Value, Player, State.Character) then
			const current = State.Task2
			if not current or current.Name ~= "avoidmobs" then
				Manager.Cancel("avoidmobs", true, current, "Cancelled2", true)
			end
		end
	end

	target_connections[model] = target.Changed:Connect(changed)
	changed()
end

const function added(instance: Instance)
	if not instance:IsA("Model") then
		return
	end

	const name = instance.Name
	if name == "Mondo Chick (Lvl 8)" then
		Items.Mondo = instance
		EnabledTasks.avoidmondo = true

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
		if not target or not target:IsA("ObjectValue") or not instance.Parent or not State.Active then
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
		if aphid and not StateConfig.aphid and not (StateConfig.quest_enabled and StateConfig.quest_mobs) then
			return
		end

		const root = instance:WaitForChild("HumanoidRootPart", 2)
		if not root or not root:IsA("BasePart") or not instance.Parent or not State.Active then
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

			EnabledTasks.vicious = StateConfig.vicious
			EnabledTasks.avoidvicious = true
		else
			Items.Aphid[instance] = { Field = field, Root = root }
			EnabledTasks.avoidaphid = true
		end
	else
		Mobs[instance] = true
		const t1 = State.Task1

		if t1 and t1.Name == "antchallenge" then
			Context.Cancelled = true
		end

		const type_value = instance:FindFirstChild("MonsterType")
		const kind_name = if type_value
				and type_value:IsA("StringValue")
				and type_value.Value ~= ""
			then type_value.Value
			else name
		if Mob.Kind(kind_name) then
			watch_target(instance)
		end
	end
end

const function removed(instance: Instance)
	if instance:IsA("Model") then
		const connection = target_connections[instance]
		if connection then
			connection:Disconnect()
			target_connections[instance] = nil
		end
	end

	const key = tracked_bosses[instance]
	const vicious = Items.Vicious

	if key then
		tracked_bosses[instance] = nil
		set_boss(key, nil)
	elseif Items.Mondo == instance then
		Items.Mondo = nil
		EnabledTasks.avoidmondo = nil
	elseif vicious and vicious.Instance == instance then
		Items.Vicious = nil
		EnabledTasks.avoidvicious = nil
		EnabledTasks.vicious = nil
	elseif Items.Aphid[instance] then
		Items.Aphid[instance] = nil
		if not next(Items.Aphid) then
			EnabledTasks.avoidaphid = nil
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

return true
