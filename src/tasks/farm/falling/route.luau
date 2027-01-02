const Types = require("@s/types")
const State = require("@s/state")

const Farm = require("@s/tasks/farm/falling/farm")
const GetField = require("@s/listeners/get_item_field")
const CheckRange = require("@s/tasks/farm/utils/check_range")
const Hit = require("@s/tasks/farm/utils/hit")

type Target<K> = {
	Id: K,
	Pos: Vector3,
	Weight: number,
	ArriveTime: number,
	EndTime: number,
	Finish: number,
}

const function distance(from: Vector3, to: Vector3): number
	const dx, dz = to.X - from.X, to.Z - from.Z
	return math.sqrt(dx * dx + dz * dz)
end

const function can_arrive<K>(target: Target<K>, arrival: number, background: boolean?): boolean
	return arrival < target.ArriveTime and (not background or target.EndTime - arrival <= 1)
end

const function better_route(weight: number, finish: number, other_weight: number, other_finish: number): boolean
	return weight > other_weight or (weight == other_weight and finish < other_finish)
end

--- get_target returns position, latest arrival time and weight
return function<K, V>(
	context: Types.Context,
	bucket: { [K]: V? },
	field: string,
	get_target: (id: K, data: V) -> (Vector3?, number, number),
	range_sq: number,
	check_range: boolean,
	background: boolean?,
	priority: number?
): boolean
	const range = math.sqrt(range_sq)

	while not context.Cancelled and not context.Cancelled2 do
		const start_pos = State.Root.Position
		const walk_speed = math.max(0, State.Humanoid.WalkSpeed)

		const now = os.clock()
		const avoid = context.Avoid
		const targets: { Target<K> } = {}

		for id, data in bucket do
			const pos, arrive_time, weight = get_target(id, data)

			if
				not pos
				or arrive_time <= now
				or (check_range and not CheckRange(pos, context.Origin, context.Range))
			then
				continue
			end

			-- Even a direct walk must reach the collection radius by the deadline.
			-- A detour via another stop cannot make this any faster.
			const reach = range + walk_speed * (arrive_time - now)
			const dx, dz = pos.X - start_pos.X, pos.Z - start_pos.Z
			if dx * dx + dz * dz > reach * reach then
				continue
			end

			if GetField(pos, data, bucket, id) == field then
				const end_time = (data :: any).End
				targets[#targets + 1] = {
					Id = id,
					Pos = pos,
					Weight = weight,
					ArriveTime = arrive_time,
					EndTime = end_time,
					Finish = end_time,
				}
			end
		end

		const total = #targets
		if total == 0 then
			return true
		end

		if total > 1 then
			table.sort(targets, function(a: Target<K>, b: Target<K>)
				return a.EndTime < b.EndTime
			end)
		end

		local best_weight, best_finish, best_arrival = 0, math.huge, math.huge

		local best = nil

		for i = total, 1, -1 do
			const target = targets[i]
			const pos = target.Pos

			local route_finish = target.EndTime
			local route_weight = target.Weight

			if walk_speed > 0 then
				for j = i + 1, total do
					const next_stop = targets[j]
					if next_stop.ArriveTime <= target.EndTime then
						continue
					end

					const extended_weight = target.Weight + next_stop.Weight
					const extended_finish = next_stop.Finish

					if not better_route(extended_weight, extended_finish, route_weight, route_finish) then
						continue
					end

					const dist = distance(pos, next_stop.Pos)
					const arrive_time = target.EndTime + dist / walk_speed

					if
						not can_arrive(next_stop, arrive_time, background)
						or avoid and Hit(avoid, pos, next_stop.Pos)
					then
						continue
					end

					route_weight = extended_weight
					route_finish = extended_finish
				end
			end

			-- Earlier stops only need the best suffix weight and finish time.
			target.Weight = route_weight
			target.Finish = route_finish

			if better_route(best_weight, best_finish, route_weight, route_finish) then
				continue
			end

			const tied = best_weight == route_weight and best_finish == route_finish
			const dist = distance(start_pos, pos)

			const arrive_time = if dist < range
				then now
				elseif walk_speed > 0 then now + (dist - range + 0.1) / walk_speed
				else math.huge

			if
				not can_arrive(target, arrive_time, background)
				or (tied and arrive_time >= best_arrival)
				or avoid and Hit(avoid, start_pos, pos)
			then
				continue
			end

			best = target
			best_weight = route_weight
			best_finish = route_finish
			best_arrival = arrive_time
		end

		if not best then
			return true
		end

		if priority then
			context.Priority = priority
		end

		if not Farm(context, bucket, best.Id, best.Pos, range_sq, background) then
			return false
		end
	end

	return true
end
