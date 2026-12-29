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

const function Cost(target: Vector3): number
	const start = State.Root.Position
	if (target - start).Magnitude <= 9 then
		return 0
	end

	const path = GetPath(start, target, StateConfig.cannon, StateConfig.jump_shortcuts)
	return if path then RouteCost(start, path) else math.huge
end

-- Closest first. Routes are only searched when there is a choice to make.
const function Sort<T>(items: { T }, position: (T) -> Vector3): { T }
	if #items > 1 then
		const costs: { [T]: number } = {}
		for _, item in items do
			costs[item] = Cost(position(item))
		end

		table.sort(items, function(a: T, b: T): boolean
			return costs[a] < costs[b]
		end)
	end

	return items
end

return {
	RouteCost = RouteCost,
	Cost = Cost,
	Sort = Sort,
}
