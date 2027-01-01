-- Keep task transitions independent of the UI. Only read the clock on a category change.
const totals: { [string]: number? } = {}
local category = "idle"
local since = os.clock()

const function Set(next_category: string)
	if next_category == category then
		return
	end
	const now = os.clock()
	totals[category] = (totals[category] or 0) + (now - since)
	since = now
	category = next_category
end

const function Reset(start: number)
	table.clear(totals)
	since = start
end

const function Seconds(key: string, now: number): number
	const closed = totals[key] or 0
	return if key == category then closed + math.max(0, now - since) else closed
end

return {
	Set = Set,
	Reset = Reset,
	Seconds = Seconds,
}
