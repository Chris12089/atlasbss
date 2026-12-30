const Manager = require("@s/core/manager")
const State = require("@s/state")
const GetBuffInfo = require("@s/remotes").GetBuffInfo

const StateConfig = require("@s/core/config").State
const GetField = require("@s/tasks/farm/get_field")
const FarmParticle = require("@s/movement").FarmParticle
const Hit = require("@s/utils/hit")

const Items = require("@s/listeners/state").Items
const Marks = Items.Mark
const PreciseMarks = Items.PreciseMark

const MIN_SPOT_RADIUS = 3

Manager.Add("precisemaintain", function(context)
	if not context.Precise then
		return true
	end

	const started, combo = GetBuffInfo("Precision")
	if started and combo and combo >= 10 and workspace:GetServerTimeNow() - started <= 40 then
		return true
	end

	for _, entry in Manager.Fallback do
		if entry.Name == "precise" then
			State.Task2 = entry
			return entry.FN(context)
		end
	end

	return true
end, true, { "NoFarm" })

const function flat_distance(a: Vector3, b: Vector3): number
	return Vector3.new(a.X - b.X, 0, a.Z - b.Z).Magnitude
end

const function find_mark_spot(field: string, start_pos: Vector3): (number?, Vector3?, number)
	const marks: { { Id: number, Position: Vector3, Radius: number } } = {}
	for id in PreciseMarks do
		const data = Marks[id]
		if data and GetField(data.Position, data, Marks, id) == field then
			table.insert(marks, { Id = id, Position = data.Position, Radius = data.Radius })
		end
	end

	local best_id, best_pos
	local best_radius, best_count, best_dist = 0, 0, math.huge

	for i, first in marks do
		for j = i, #marks do
			const pos = (first.Position + marks[j].Position) / 2
			local count, radius = 0, math.huge

			for _, mark in marks do
				const inside = mark.Radius - flat_distance(pos, mark.Position)
				if inside >= MIN_SPOT_RADIUS then
					count += 1
					radius = math.min(radius, inside)
				end
			end

			const dist = flat_distance(pos, start_pos)
			if
				count > best_count
				or count > 0
					and count == best_count
					and (radius > best_radius or radius == best_radius and dist < best_dist)
			then
				best_id, best_pos = first.Id, pos
				best_radius, best_count, best_dist = radius, count, dist
			end
		end
	end

	return best_id, best_pos, best_radius
end

Manager.Add("precisemark", function(context): boolean
	const field = State.FieldName
	if not field or not StateConfig.precise or GetBuffInfo("Scorching Star Aura") then
		return true
	end

	const start_pos = State.Root.Position
	const id, spot, radius = find_mark_spot(field, start_pos)
	if not id or not spot then
		return true
	end

	if context.Avoid and Hit(context.Avoid, start_pos, spot) then
		return true
	end

	context.Origin = spot
	context.Range = radius
	context.XFlame = true
	context.PreciseMark = true

	if not context.Precise and flat_distance(start_pos, spot) > radius then
		return FarmParticle(spot, MIN_SPOT_RADIUS, PreciseMarks, id)
	end

	return true
end, true, { "NoFarm", "Range", "Origin" })
return nil
