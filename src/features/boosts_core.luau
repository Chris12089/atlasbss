--!strict
-- Which field to farm while field boosts run, with no Roblox access.

type Modifier = {
	Src: string?,
	Op: string?,
	Value: number?,
	Combo: number?,
	Dur: number?,
	Start: number?,
	Removed: boolean?,
}
type Tile = { Combo: number?, TimerStart: number?, TimerDur: number? }
type Buckets = { [string]: { Mods: { [any]: Modifier } } }

-- Walking to another field for the last seconds of a boost costs more than it gives.
const MIN_SECONDS_LEFT = 60

--- Stacks and seconds left of every running field boost, by field name.
const function Running(pollen_bonus: Buckets, now: number): { [string]: { Stacks: number, Left: number } }
	const running = {}
	for tag, bucket in pollen_bonus do
		const field = string.match(tag, "^Zone:(.-),?$")
		if not field then
			continue
		end
		for _, modifier in bucket.Mods do
			if modifier.Src == `{field} Boost` and not modifier.Removed then
				const left = (modifier.Start or 0) + (modifier.Dur or 0) - now
				if left > 0 then
					running[field] = { Stacks = modifier.Combo or modifier.Value or 1, Left = left }
				end
			end
		end
	end
	return running
end

--- The boosted field worth leaving `home` for, or nil. `home` wins with as many stacks.
const function Pick(
	pollen_bonus: Buckets,
	now: number,
	min_stacks: number,
	home: string,
	current: string?,
	allowed: (field: string) -> boolean
): string?
	const running = Running(pollen_bonus, now)
	const at_home = if running[home] then running[home].Stacks else 0

	local best: string?
	local best_stacks = math.max(at_home, min_stacks - 1)
	local best_left = 0
	for field, boost in running do
		const enough_time = boost.Left >= MIN_SECONDS_LEFT or field == current
		if field == home or not enough_time or not allowed(field) then
			continue
		end
		if boost.Stacks > best_stacks or best and boost.Stacks == best_stacks and boost.Left > best_left then
			best = field
			best_stacks = boost.Stacks
			best_left = boost.Left
		end
	end
	return best
end

--- Boosts from the game's buff tiles, in the shape `Running` reads. The tiles change at once; the stat cache
--- can be minutes behind.
const function FromTiles(fields: { [string]: any }, tile_of: (name: string) -> Tile?): Buckets
	const buckets: Buckets = {}
	for field in fields do
		const tile = tile_of(`{field} Boost`)
		if tile and tile.TimerStart and tile.TimerDur then
			buckets[`Zone:{field},`] = {
				Mods = { { Src = `{field} Boost`, Combo = tile.Combo, Start = tile.TimerStart, Dur = tile.TimerDur } },
			}
		end
	end
	return buckets
end

const HOLD_STACKS = 2

--- Whether the boost on `field` is strong enough to put errands off.
const function Hold(pollen_bonus: Buckets, now: number, field: string): boolean
	const boost = Running(pollen_bonus, now)[field]
	return boost ~= nil and boost.Stacks >= HOLD_STACKS and boost.Left >= 20
end

-- A full hive balloon takes about five minutes to convert.
const CONVERT_SECONDS = 300

--- Whether converting should wait until the boost on `field` is over. A boosted field gives several times the
--- pollen, and the hive balloon only loses about 8% in ten minutes. An ending Balloon Blessing goes first.
const function DelayConvert(pollen_bonus: Buckets, now: number, field: string?, blessing_left: number?): boolean
	const boost = if field then Running(pollen_bonus, now)[field] else nil
	if not boost or boost.Left < 20 then
		return false
	end
	return not blessing_left or blessing_left > boost.Left + CONVERT_SECONDS
end

const FULL_SECONDS = 6
-- A full bag still wiggles by a few pollen; filling is at least this much.
const RISE = 1.002

--- Tells when the bag takes no more pollen: past its capacity and not risen for a few seconds. The capacity in
--- the game's stats leaves out field and colour bonuses, so passing it alone does not mean full.
const function BagWatch(): (pollen: number, capacity: number, now: number) -> boolean
	local last, rose_at, called_at = 0, 0, -math.huge
	return function(pollen, capacity, now)
		--after an errand nothing is known about the bag, so start counting again
		const gap = now - called_at >= FULL_SECONDS
		called_at = now
		if gap or pollen > last * RISE or pollen < capacity then
			rose_at = now
			last = pollen
		end
		last = math.min(last, pollen)
		return now - rose_at >= FULL_SECONDS
	end
end

const FRESH_WAIT_SECONDS = 600
const FRESH_BAG = 0.1

--- Whether a ready field booster waits for the next convert, so that its boost starts with an empty bag.
--- `waited` is how long it has been ready; it never waits forever.
const function WaitForConvert(pollen: number, capacity: number, waited: number): boolean
	return pollen > capacity * FRESH_BAG and waited < FRESH_WAIT_SECONDS
end

--- Changes whenever a field boost starts or gains a stack.
const function Signature(pollen_bonus: Buckets): string
	const parts = {}
	for tag, bucket in pollen_bonus do
		for _, modifier in bucket.Mods do
			table.insert(parts, `{tag}{modifier.Combo}@{modifier.Start}`)
		end
	end
	table.sort(parts)
	return table.concat(parts, ";")
end

return {
	Signature = Signature,
	WaitForConvert = WaitForConvert,
	BagWatch = BagWatch,
	DelayConvert = DelayConvert,
	FromTiles = FromTiles,
	Hold = Hold,
	Running = Running,
	Pick = Pick,
}
