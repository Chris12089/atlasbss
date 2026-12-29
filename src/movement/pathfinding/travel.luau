const Types = require("@s/types")
const State = require("@s/state")
const StateConfig = require("@s/core/config").State

const GetPath = require("@s/movement/pathfinding").GetPath
const ShortcutCost = require("@s/movement/pathfinding/shortcut_cost")
const CannonLinks = require("@s/movement/pathfinding/mesh_data/cannonlinks") :: { [number]: { [number]: string? } }

const shortcut_labels: { [string]: boolean? } = {}
for _, links in CannonLinks do
	for _, label in links do
		shortcut_labels[label] = true
	end
end

-- Length of a route in studs, with cannon and portal legs counted by the time they take.
const function RouteCost(start: Vector3, path: Types.Path): number
	const walk_speed = math.max(State.Humanoid.WalkSpeed, 16)
	local previous = start
	local cost = 0

	for _, point in path do
		const distance = (point.Position - previous).Magnitude
		cost += if shortcut_labels[point.Label] then ShortcutCost(point.Label, distance, walk_speed) else distance
		previous = point.Position
	end

	return cost
end

const function Cost(from: Vector3, to: Vector3): number
	if (to - from).Magnitude <= 9 then
		return 0
	end

	const path = GetPath(from, to, StateConfig.cannon, StateConfig.jump_shortcuts)
	return if path then RouteCost(from, path) else math.huge
end

-- Above this many stops the route searches add up, so just go closest first.
const MAX_PLANNED = 5

-- Orders stops for the shortest total trip from the player.
-- Routes are only searched when there is a choice to make.
const function Sort<T>(items: { T }, position: (T) -> Vector3): { T }
	const count = #items
	if count < 2 then
		return items
	end

	const start = State.Root.Position
	const first: { number } = {}
	for i, item in items do
		first[i] = Cost(start, position(item))
	end

	local best: { number }?
	local best_cost = math.huge

	if count <= MAX_PLANNED then
		const between: { { number } } = {}
		for i, from in items do
			between[i] = {}
			for j, to in items do
				between[i][j] = if i == j then 0 else Cost(position(from), position(to))
			end
		end

		const order: { number } = {}
		const used: { [number]: boolean? } = {}

		const function search(cost: number)
			if cost >= best_cost then
				return
			end

			if #order == count then
				best, best_cost = table.clone(order), cost
				return
			end

			const last = order[#order]
			for i = 1, count do
				if not used[i] then
					used[i] = true
					table.insert(order, i)
					search(cost + if last then between[last][i] else first[i])
					table.remove(order)
					used[i] = nil
				end
			end
		end

		search(0)
	end

	-- too many stops, or one of them has no route
	if not best then
		const closest: { number } = {}
		for i = 1, count do
			closest[i] = i
		end

		table.sort(closest, function(a: number, b: number): boolean
			return first[a] < first[b]
		end)
		best = closest
	end

	const sorted: { T } = {}
	for i, index in assert(best) do
		sorted[i] = items[index]
	end

	table.move(sorted, 1, count, 1, items)
	return items
end

return {
	RouteCost = RouteCost,
	Sort = Sort,
}
