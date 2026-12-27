const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const StateConfig = Config.State
const State = require("@s/state")
const Items = require("@s/listeners/state").Items
const Field = require("@s/movement/field")
const Player = require("@s/services").LocalPlayer
const Mob = require("@s/features/mob_avoidance")
const FarmParticle = require("@s/movement").FarmParticle

const function mob_name(model: Model): string
	const kind = model:FindFirstChild("MonsterType")
	if kind and kind:IsA("StringValue") and kind.Value ~= "" then
		return kind.Value
	end
	return model.Name
end

const function attack_radius(model: Model): number?
	const config = model:FindFirstChild("Config")
	const radius = if config then config:FindFirstChild("AttackRadius") else nil
	return if radius and radius:IsA("NumberValue") then radius.Value else nil
end

const function alive(model: Model): boolean
	if not model.Parent then
		return false
	end
	const finished = model:FindFirstChild("Finished")
	if finished and finished:IsA("BoolValue") and finished.Value then
		return false
	end
	const humanoid = model:FindFirstChild("Humanoid")
	return not (humanoid and humanoid:IsA("Humanoid") and humanoid.Health <= 0)
end

Manager.Add("avoidmobs", function(context)
	const field = State.FieldName
	if not field or not StateConfig.avoid_mobs then
		return true
	end

	const player_position = State.Root.Position
	const zones: { Mob.Zone } = {}

	for instance in Items.Mob do
		if not instance:IsA("Model") or not alive(instance) then
			continue
		end

		const kind = Mob.Kind(mob_name(instance))
		if not kind then
			continue
		end
		const target = instance:FindFirstChild("Target")
		if not target or not target:IsA("ObjectValue") or not Mob.Targets(target.Value, Player, State.Character) then
			continue
		end
		const root = instance:FindFirstChild("HumanoidRootPart")
		if not root or not root:IsA("BasePart") then
			continue
		end

		const radius = Mob.Radius(kind, attack_radius(instance))
		if not Mob.Relevant(root.Position, field, Field.Find(root.Position), player_position, radius) then
			continue
		end

		const avoid = context.Avoid or {}
		context.Avoid = avoid
		avoid[root] = radius
		table.insert(zones, { Position = root.Position, Radius = radius })
	end

	const field_pos, field_size = State.FieldPosition, State.FieldSize
	if #zones > 0 and field_pos and field_size then
		const escape = Mob.Escape(player_position, field_pos, field_size, zones)
		if escape then
			return FarmParticle(escape, 3)
		end
	end

	return true
end, true, { "IgnoreField", "IgnoreAvoidMobs" })

const function refresh()
	Manager.Cancel("avoidmobs", StateConfig.avoid_mobs, State.Task2, "Cancelled2", true)
end

refresh()
Config.OnChange("avoid_mobs", refresh)
return nil
