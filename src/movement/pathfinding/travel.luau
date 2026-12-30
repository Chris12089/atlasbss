const State = require("@s/state")
const GetCosts = require("@s/movement/pathfinding").GetCosts
const PlanTrip = require("@s/movement/pathfinding/plan_trip")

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

	const reachable: { number } = {}
	const unreachable: { T } = {}
	const stops: { Vector3 } = {}
	const first: { number } = {}

	for i, cost in GetCosts(State.Root.Position, positions) do
		if cost < math.huge then
			table.insert(reachable, i)
			table.insert(stops, positions[i])
			table.insert(first, cost)
		else
			table.insert(unreachable, items[i])
		end
	end

	const planned = #reachable
	const sorted: { T } = {}

	if planned == 1 then
		sorted[1] = items[reachable[1]]
	elseif planned > 1 then
		const field = State.FarmingField
		if field then
			table.insert(stops, field.Position)
		end

		const between: { { number } } = {}
		for i = 1, planned do
			between[i] = GetCosts(stops[i], stops)
		end

		for _, i in PlanTrip(first, between) do
			table.insert(sorted, items[reachable[i]])
		end
	end

	table.move(unreachable, 1, #unreachable, #sorted + 1, sorted)
	return sorted
end

return {
	Sort = Sort,
}
