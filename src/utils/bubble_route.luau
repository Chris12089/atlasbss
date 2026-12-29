-- Picks the next bubble by looking a few pops ahead, so pops per second are maximised
-- instead of just walking to the closest one.

export type Bubble = {
	id: number,
	pos: Vector3,
	gold: boolean,
	expires: number,
}

const DEPTH = 4
const WIDTH = 4 -- closest bubbles tried at each step
const BIAS = 2 -- stops a single very close bubble from always winning
const MAX_BUBBLES = 40 -- only the closest are planned over, so a flooded field stays cheap

return function(
	start: Vector3,
	speed: number,
	now: number,
	bubbles: { Bubble },
	range: number,
	blocked: (from: Vector3, to: Vector3) -> boolean,
	gold_weight: number
): Bubble?
	const range_sq = range * range

	if #bubbles > MAX_BUBBLES then
		const distances: { [Bubble]: number } = {}
		for _, bubble in bubbles do
			const dx, dz = bubble.pos.X - start.X, bubble.pos.Z - start.Z
			distances[bubble] = dx * dx + dz * dz
		end

		table.sort(bubbles, function(a, b)
			return distances[a] < distances[b]
		end)

		for index = #bubbles, MAX_BUBBLES + 1, -1 do
			bubbles[index] = nil
		end
	end
	const taken: { [Bubble]: boolean? } = {}
	local best: Bubble?
	local best_rate = 0

	const function search(x: number, z: number, elapsed: number, score: number, first: Bubble?, depth: number)
		const options: { { bubble: Bubble, distance: number } } = {}
		const from = Vector3.new(x, start.Y, z)

		for _, bubble in bubbles do
			if taken[bubble] then
				continue
			end

			const dx, dz = bubble.pos.X - x, bubble.pos.Z - z
			const distance = math.sqrt(dx * dx + dz * dz)

			if now + elapsed + (distance - range) / speed <= bubble.expires and not blocked(from, bubble.pos) then
				table.insert(options, { bubble = bubble, distance = distance })
			end
		end

		table.sort(options, function(a, b)
			return a.distance < b.distance
		end)

		for index = 1, math.min(WIDTH, #options) do
			const bubble = options[index].bubble
			const distance = options[index].distance
			const walk = math.max(0, distance - range)
			const fraction = if distance > 0 then walk / distance else 0
			const dx, dz = (bubble.pos.X - x) * fraction, (bubble.pos.Z - z) * fraction
			const length_sq = dx * dx + dz * dz
			const duration = walk / speed

			const popped = { bubble }
			local total = score + (if bubble.gold then gold_weight else 1)
			taken[bubble] = true

			-- anything within reach of this leg gets popped on the way
			for _, other in bubbles do
				if taken[other] then
					continue
				end

				const ox, oz = other.pos.X - x, other.pos.Z - z
				const t = if length_sq > 0 then math.clamp((ox * dx + oz * dz) / length_sq, 0, 1) else 0
				const gap_x, gap_z = ox - dx * t, oz - dz * t

				if gap_x * gap_x + gap_z * gap_z <= range_sq and now + elapsed + duration * t <= other.expires then
					taken[other] = true
					total += if other.gold then gold_weight else 1
					table.insert(popped, other)
				end
			end

			const finished = elapsed + duration
			const target = first or bubble
			const rate = total / (finished + BIAS)

			if rate > best_rate then
				best_rate = rate
				best = target
			end

			if depth < DEPTH then
				search(x + dx, z + dz, finished, total, target, depth + 1)
			end

			for _, v in popped do
				taken[v] = nil
			end
		end
	end

	search(start.X, start.Z, 0, 0, nil, 1)
	return best
end
