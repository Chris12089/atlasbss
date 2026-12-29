const Manager = require("@s/core/manager")
const State = require("@s/state")

const Bucket = require("@s/listeners/state").Items.Bubble
const StateConfig = require("@s/core/config").State

const FarmParticle = require("@s/movement").FarmParticle
const GetBuffInfo = require("@s/remotes").GetBuffInfo

const GetField = require("@s/tasks/farm/get_field")
const CheckRange = require("@s/tasks/farm/check_range")
const Hit = require("@s/utils/hit")
const BubbleRoute = require("@s/utils/bubble_route")

const RANGE = 8.5

Manager.Add("bubbles", function(context)
	if not next(Bucket) then
		Manager.EnabledTasks.bubbles = nil
		return true
	end

	-- stylua: ignore start
	const field = State.FieldName
	if not field then return false end
	-- stylua: ignore end

	if
		not StateConfig.bubbles
		and not (StateConfig.pop_star and (GetBuffInfo("Pop Star Aura") or GetBuffInfo("Tidal Surge")))
	then
		return true
	end

	const root = State.Root
	const start_pos = root.Position

	const speed = State.Humanoid.WalkSpeed
	const now = os.clock()

	local id
	local nearest, nearestd

	if StateConfig.bubbles_route then
		const bubbles = {}

		for i, data in Bucket do
			const pos = data.Position
			if GetField(pos, data, Bucket, i) == field and CheckRange(pos, context.Origin, context.Range) then
				table.insert(bubbles, { id = i, pos = pos, gold = data.Gold == true, expires = data.End })
			end
		end

		const best = BubbleRoute(start_pos, speed, now, bubbles, RANGE, function(from, to)
			return context.Avoid ~= nil and Hit(context.Avoid, from, to)
		end)

		return if best then FarmParticle(best.pos, RANGE, Bucket, best.id, true) else true
	end

	for i, data in Bucket do
		const pos = data.Position

		if GetField(pos, data, Bucket, i) ~= field then
			continue
		end

		const dx = pos.X - start_pos.X
		const dz = pos.Z - start_pos.Z
		const distance = dx * dx + dz * dz

		if
			nearestd and distance >= nearestd
			or data.End - now < (math.sqrt(distance) - RANGE) / speed
			or not CheckRange(pos, context.Origin, context.Range)
			or context.Avoid and Hit(context.Avoid, start_pos, pos)
		then
			continue
		end

		id = i
		nearest = pos
		nearestd = distance
	end

	return if nearest and id then FarmParticle(nearest, RANGE, Bucket, id, true) else true
end, true, { "Loot" })
return nil
