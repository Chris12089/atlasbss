--!strict
-- Finds the best order for a trip, with no Roblox access.

--places that are not connected are still possible, but only if there is no other way
const NO_ROUTE = 1e6

--every stop doubles the time, 12 stops take a few milliseconds
const MAX_PERFECT = 12

type Costs = { { number } }

--- Checks every order, but remembers the best way to finish from each stop
const function plan_perfect(first: { number }, between: Costs): { number }
	const count = #first
	const all = bit32.lshift(1, count) - 1

	--best[visited][last] is the cost of everything that comes after it
	const best: Costs = {}
	const next_stop: Costs = {}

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

const function get_length(order: { number }, first: { number }, between: Costs): number
	const count = #order
	local length = math.min(first[order[1]], NO_ROUTE) + math.min(between[order[count]][count + 1] or 0, NO_ROUTE)

	for i = 2, count do
		length += math.min(between[order[i - 1]][order[i]], NO_ROUTE)
	end
	return length
end

--- Always goes to the closest one, then moves and reverses parts of it while that helps
const function plan_fast(first: { number }, between: Costs): { number }
	const count = #first
	const used: { [number]: boolean? } = {}
	local order: { number } = {}
	local costs = first

	for _ = 1, count do
		local closest, least = 0, math.huge
		for stop = 1, count do
			const cost = math.min(costs[stop], NO_ROUTE)
			if not used[stop] and cost < least then
				closest, least = stop, cost
			end
		end

		used[closest] = true
		table.insert(order, closest)
		costs = between[closest]
	end

	local length = get_length(order, first, between)

	const function try(new: { number }): boolean
		const new_length = get_length(new, first, between)
		if new_length >= length - 0.01 then
			return false
		end

		order, length = new, new_length
		return true
	end

	local improved = true
	while improved do
		improved = false

		for i = 1, count do
			for j = 1, count do
				if i == j then
					continue
				end

				const moved = table.clone(order)
				table.insert(moved, j, assert(table.remove(moved, i)))
				improved = try(moved) or improved

				if j > i then
					const reversed = table.clone(order)
					for k = 0, j - i do
						reversed[i + k] = order[j - k]
					end
					improved = try(reversed) or improved
				end
			end
		end
	end

	return order
end

--- `first[i]` is the cost from the start to stop i, `between[i][j]` from stop i to stop j.
--- If `between[i]` has one more entry than there are stops, that is the way back at the end
return function(first: { number }, between: Costs): { number }
	return if #first <= MAX_PERFECT then plan_perfect(first, between) else plan_fast(first, between)
end
