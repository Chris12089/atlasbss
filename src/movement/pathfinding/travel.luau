const State = require("@s/state")
const GetCosts = require("@s/movement/pathfinding").GetCosts
const PlanTrip = require("@s/movement/pathfinding/plan_trip")

--every stop needs a search and doubles the orders to compare, so the furthest ones are left for later
const MAX_PLANNED = 8

type Stop = { Index: number, Cost: number }

--- Orders stops for the shortest trip around all of them and back to the field.
--- Stops that can't be reached are last
const function Sort<T>(items: { T }, position: (T) -> Vector3): { T }
	const count = #items
	if count == 0 then
		return {}
	end

	const positions = table.create(count, Vector3.zero)
	for i, item in items do
		positions[i] = position(item)
	end

	const reachable: { Stop } = {}
	const unreachable: { T } = {}

	for i, cost in GetCosts(State.Root.Position, positions) do
		if cost < math.huge then
			table.insert(reachable, { Index = i, Cost = cost })
		else
			table.insert(unreachable, items[i])
		end
	end

	table.sort(reachable, function(a: Stop, b: Stop): boolean
		return a.Cost < b.Cost
	end)

	const planned = math.min(#reachable, MAX_PLANNED)
	const sorted: { T } = {}

	if planned > 1 then
		const stops = table.create(planned, Vector3.zero)
		const first = table.create(planned, 0)

		for i = 1, planned do
			const stop = reachable[i]
			stops[i] = positions[stop.Index]
			first[i] = stop.Cost
		end

		const field = State.FarmingField
		if field then
			table.insert(stops, field.Position)
		end

		const between: { { number } } = {}
		for i = 1, planned do
			between[i] = GetCosts(stops[i], stops)
		end

		for _, i in PlanTrip(first, between) do
			table.insert(sorted, items[reachable[i].Index])
		end
	end

	for i = #sorted + 1, #reachable do
		table.insert(sorted, items[reachable[i].Index])
	end

	table.move(unreachable, 1, #unreachable, #sorted + 1, sorted)
	return sorted
end

return {
	Sort = Sort,
}
