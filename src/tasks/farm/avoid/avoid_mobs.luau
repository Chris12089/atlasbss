const Types = require("@s/types")
const Mobs = require("@s/listeners/state").Items.Mob
const Walk = require("@s/movement/walk")

const Config = require("@s/core/config")
const StateConfig = Config.State

const Manager = require("@s/core/manager")
const Tasks = require("@s/core/tasks")

const State = require("@s/state")
const Context = State.Context

const Services = require("@s/services")
const Heartbeat = Services.RunService.Heartbeat
const Player = Services.LocalPlayer

--seconds to jump before a lunge, plus ping
const JUMP_EARLY = 0.6
--seconds from aim to lunge, if the mob has none
const DEFAULT_ATTACK_DELAY = 3
--mantises can lunge early
const MANTIS_ATTACK_DELAY = 0.8

--studs to keep outside attack radius
const AVOID_MARGIN = 11
--if the mob has none
const DEFAULT_ATTACK_RADIUS = 14

--seconds to keep avoiding after it loses us
const CHASE_SECONDS = 3
--last time each mob targeted us
const chased_at: { [Instance]: number? } = {}

--when each mob lunges
const lunge_at: { [Instance]: number? } = {}

const function IsChasing(mob: Instance): boolean
	const target = mob:FindFirstChild("Target")
	const value = if target and target:IsA("ObjectValue") then target.Value else nil
	return value ~= nil and value.Name == Player.Name
end

const function is_aiming(mob: Instance): boolean
	const look_at = mob:FindFirstChild("LookAt")
	return look_at ~= nil and look_at:IsA("ObjectValue") and look_at.Value ~= nil
end

const function get_stat(mob: Instance, name: string, default: number): number
	const config = mob:FindFirstChild("Config")
	const stat = if config then config:FindFirstChild(name) else nil
	return if stat and stat:IsA("NumberValue") then stat.Value else default
end

const function get_attack_delay(mob: Instance): number
	const monster_type = mob:FindFirstChild("MonsterType")
	if monster_type and monster_type:IsA("StringValue") and monster_type.Value == "Mantis" then
		return MANTIS_ATTACK_DELAY
	end

	return get_stat(mob, "AttackDelay", DEFAULT_ATTACK_DELAY)
end

const function GetAvoid(): Types.AvoidMap?
	const now = os.clock()
	const start_pos = State.Root.Position
	local avoid

	for mob, last_chase in chased_at do
		const root = mob:FindFirstChild("HumanoidRootPart")
		const humanoid = mob:FindFirstChildOfClass("Humanoid")

		if
			now - last_chase <= CHASE_SECONDS
			and root
			and root:IsA("BasePart")
			and (root.Position - start_pos).Magnitude < 90
			and not (humanoid and humanoid.Health <= 0)
		then
			const map: Types.AvoidMap = avoid or {}
			map[root] = get_stat(mob, "AttackRadius", DEFAULT_ATTACK_RADIUS) + AVOID_MARGIN
			avoid = map
		end
	end

	return avoid
end

const function update()
	for mob in chased_at do
		if not Mobs[mob] then
			chased_at[mob] = nil
			lunge_at[mob] = nil
		end
	end

	const now = os.clock()
	const early = Player:GetNetworkPing() + JUMP_EARLY
	const in_air = Walk.InAir(State.Character, State.Humanoid)

	local jump = false
	local new_chase = false

	for mob in Mobs do
		if not IsChasing(mob) then
			lunge_at[mob] = nil
			continue
		end

		new_chase = new_chase or now - (chased_at[mob] or 0) > CHASE_SECONDS
		chased_at[mob] = now

		local at = lunge_at[mob]
		if not at and is_aiming(mob) then
			at = now + get_attack_delay(mob)
		end

		if at and not in_air and now >= at - early then
			jump = true
			at = nil
		end

		lunge_at[mob] = at
	end

	if jump then
		Walk.Jump()
	end

	--the current walk was picked for different mobs
	const all_gone = Context.AvoidMobs and not GetAvoid()

	if all_gone or new_chase and not Context.SkipAvoidMobs then
		Manager.Cancel("avoid_mobs", true, State.Task2, "Cancelled2")
	end
end

Manager.Add("avoid_mobs", function(context)
	const avoid = GetAvoid()
	context.Avoid = avoid
	context.AvoidMobs = avoid ~= nil
	return true
end, { "NoField", "SkipAvoidMobs", "Avoid", "Origin" })

const function refresh()
	if StateConfig.avoid_mobs then
		Manager.EnabledTasks.avoid_mobs = true

		Tasks.Add("avoid_mobs", function()
			while Heartbeat:Wait() do
				if State.Active and StateConfig.autofarm and State.Humanoid.Health > 0 then
					update()
				end
			end
		end)
	else
		Manager.EnabledTasks.avoid_mobs = nil
		Tasks.Cancel("avoid_mobs")

		table.clear(chased_at)
		table.clear(lunge_at)
	end
end

Config.OnChange("avoid_mobs", refresh)
refresh()

return {
	GetAvoid = GetAvoid,
	IsChasing = IsChasing,
}
