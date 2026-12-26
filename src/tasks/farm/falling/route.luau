const Types = require("@s/types")
const State = require("@s/state")
const Farm = require("@s/tasks/farm/falling/farm")
const GetField = require("@s/tasks/farm/get_field")
const CheckRange = require("@s/tasks/farm/check_range")
const SpeedTimeline = require("@s/utils/speed_timeline")
const Hit = require("@s/utils/hit")

type Target = {
	Pos: Vector3,
	ArriveTime: number,
	EndTime: number,
}

const function distance(from: Vector3, to: Vector3): number
	const dx, dz = to.X - from.X, to.Z - from.Z
	return math.sqrt(dx * dx + dz * dz)
end

const function can_arrive(target: Target, arrival: number, background: boolean?): boolean
	return arrival < target.ArriveTime and (not background or target.EndTime - arrival <= 1)
end

const function better_route(catches: number, finish: number, other_catches: number, other_finish: number): boolean
	return catches > other_catches or (catches == other_catches and finish < other_finish)
end

return function(
	context: Types.Context,
	bucket: { [Vector3]: Types.ShowerData? },
	field: string,
	fall_dur: number,
	range_sq: number,
	check_range: boolean,
	background: boolean?,
	priority: number?,
	entry_margin: number?
): boolean
	const range = math.sqrt(range_sq)

	while not context.Cancelled and not context.Cancelled2 do
		const start_pos = State.Root.Position
		const timeline = SpeedTimeline.Build()

		const now = os.clock()
		const avoid = context.Avoid
		const targets: { Target } = {}

		for pos, data in bucket do
			const arrive_time = math.min(data.Start + fall_dur, data.End)
			if arrive_time <= now or (check_range and not CheckRange(pos, context.Origin, context.Range)) then
				continue
			end

			if GetField(pos, data, bucket, pos) == field then
				targets[#targets + 1] = { Pos = pos, ArriveTime = arrive_time, EndTime = data.End }
			end
		end

		table.sort(targets, function(a: Target, b: Target)
			return a.EndTime < b.EndTime
		end)

		const total = #targets
		local best_catches, best_finish, best_arrival = 0, math.huge, math.huge

		const catches_from = table.create(total, 1)
		const finish_from = table.create(total, 0)
		local best_pos: Vector3? = nil
		local best_end_time = math.huge

		for i = total, 1, -1 do
			const target = targets[i]
			const pos = target.Pos

			local route_finish = target.EndTime
			local route_catches = 1

			for j = i + 1, total do
				const next_stop = targets[j]
				if next_stop.ArriveTime <= target.EndTime then
					continue
				end

				const extended_catches = 1 + catches_from[j]
				const extended_finish = finish_from[j]

				if not better_route(extended_catches, extended_finish, route_catches, route_finish) then
					continue
				end

				const dist = distance(pos, next_stop.Pos)
				const travel = timeline.TravelTime(dist, math.max(0, target.EndTime - now))
				const arrive_time = target.EndTime + travel

				if
					not can_arrive(next_stop, arrive_time, background)
					or avoid and Hit(avoid, pos, next_stop.Pos)
				then
					continue
				end

				route_catches = extended_catches
				route_finish = extended_finish
			end

			catches_from[i] = route_catches
			finish_from[i] = route_finish

			if better_route(best_catches, best_finish, route_catches, route_finish) then
				continue
			end

			const tied = best_catches == route_catches and best_finish == route_finish
			const dist = distance(start_pos, pos)
			const walk_dist = math.max(0, dist - range + 0.1)
			const arrive_time = if walk_dist == 0 then now else now + timeline.TravelTime(walk_dist, 0)

			if
				not can_arrive(target, arrive_time, background)
				or (tied and arrive_time >= best_arrival)
				or avoid and Hit(avoid, start_pos, pos)
			then
				continue
			end

			best_pos = pos
			best_catches = route_catches
			best_finish = route_finish
			best_arrival = arrive_time
			best_end_time = target.EndTime
		end

		if not best_pos then
			return true
		end

		if entry_margin and not background and best_end_time - best_arrival > entry_margin then
			return true
		end

		if priority then
			context.Priority = priority
		end

		if not Farm(context, bucket, best_pos, range_sq, background) then
			return false
		end
	end

	return true
end
