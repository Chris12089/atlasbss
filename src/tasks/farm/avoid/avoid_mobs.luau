const Types = require("@s/types")
const Manager = require("@s/core/manager")
const State = require("@s/state")
const StateConfig = require("@s/core/config").State

const Items = require("@s/listeners/state").Items

--MonsterTypes Cogmower, Cogturret and Golden Cogmower all have AttackRadius = 4.25
type Found = { Position: Vector3, Distance: number }

const COG_ATTACK_RADIUS = 4.25
--UNVERIFIED: added on top of the attack radius, the cogs walk after you and the path is only re-checked on updates
const SAFETY_MARGIN = 6
const AVOID_RADIUS = COG_ATTACK_RADIUS + SAFETY_MARGIN
--UNVERIFIED: only cogs this close to you are looked at
const MAX_DISTANCE = 70
--UNVERIFIED: a lot of zones can close the whole field, only the nearest ones count
const MAX_ZONES = 6
--the mesh is rebuilt when a zone moves, snapping keeps it from happening every frame
const SNAP = 4

const function snap(position: Vector3): Vector3
	return Vector3.new(
		math.round(position.X / SNAP) * SNAP,
		math.round(position.Y / SNAP) * SNAP,
		math.round(position.Z / SNAP) * SNAP
	)
end

const function collect(bucket: Types.RbcMobsBucket, origin: Vector3, found: { Found })
	for _, entity in bucket do
		const part = entity.Part
		if not entity.Alive or not part or not part.Parent then
			continue
		end

		const position = part.Position
		const distance = (position - origin).Magnitude

		if distance <= MAX_DISTANCE then
			table.insert(found, { Position = position, Distance = distance })
		end
	end
end

Manager.Add("avoid_mobs", function(context)
	--only for the rbc round that asked for it
	if not context.RBCAvoidMobs or not StateConfig.rbc_avoid_mobs then
		Manager.EnabledTasks.avoid_mobs = nil
		return true
	end

	const task1 = State.Task1
	if not task1 or task1.Name ~= "rbc" then
		return true
	end

	const found: { Found } = {}
	const origin = State.Root.Position

	collect(Items.Cog, origin, found)
	collect(Items.CogTurret, origin, found)

	--this one is the target while hunting it
	if not context.RBCHuntGold then
		collect(Items.GoldCog, origin, found)
	end

	if #found == 0 then
		return true
	end

	table.sort(found, function(a: Found, b: Found)
		return a.Distance < b.Distance
	end)

	const avoid = context.Avoid or {}
	context.Avoid = avoid

	for i = 1, math.min(#found, MAX_ZONES) do
		avoid[snap(found[i].Position)] = AVOID_RADIUS
	end

	return true
end, { "NoField" })

return nil
