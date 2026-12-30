--!strict
-- Finds the best order for a trip, with no Roblox access.

--places that are not connected are still possible, but only if there is no other way
const NO_ROUTE = 1e6

--- `first[i]` is the cost from the start to stop i, `between[i][j]` from stop i to stop j.
--- If `between[i]` has one more entry than there are stops, that is the way back at the end.
--- Checks every order, but remembers the best way to finish from each stop
return function(first: { number }, between: { { number } }): { number }
	const count = #first
	const all = bit32.lshift(1, count) - 1

	--best[visited][last] is the cost of everything that comes after it
	const best: { { number } } = {}
	const next_stop: { { number } } = {}

	for visited = all, 1, -1 do
		const costs = table.create(count, math.huge)
		const nexts = table.create(count, 0)

		for last = 1, count do
			if not bit32.btest(visited, bit32.lshift(1, last - 1)) then
				continue
			end

			if visited == all then
				costs[last] = math.min(between[last][count + 1] or 0, NO_ROUTE)
				continue
			end

			for stop = 1, count do
				const bit = bit32.lshift(1, stop - 1)
				if bit32.btest(visited, bit) then
					continue
				end

				const cost = math.min(between[last][stop], NO_ROUTE) + best[visited + bit][stop]
				if cost < costs[last] then
					costs[last] = cost
					nexts[last] = stop
				end
			end
		end

		best[visited] = costs
		next_stop[visited] = nexts
	end

	local current, least = 1, math.huge
	for stop = 1, count do
		const cost = first[stop] + best[bit32.lshift(1, stop - 1)][stop]
		if cost < least then
			current, least = stop, cost
		end
	end

	const order: { number } = {}
	local visited = 0

	while current > 0 do
		table.insert(order, current)
		visited += bit32.lshift(1, current - 1)
		current = next_stop[visited][current]
	end

	return order
end
