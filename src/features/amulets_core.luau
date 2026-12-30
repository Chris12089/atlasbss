--!strict
-- Which amulet to keep, with no Roblox access.

export type Mod = { Type: string, Value: number, Op: string? }
export type Amulet = { Type: string, Mods: { Mod }? }

--- Total of one stat of an amulet.
const function Stat(amulet: Amulet?, name: string): number
	local total = 0
	if amulet and amulet.Mods then
		for _, mod in amulet.Mods do
			if mod.Type == name and type(mod.Value) == "number" then
				total += mod.Value
			end
		end
	end
	return total
end

--- True when the new amulet has more of the stat that matters most, or as much of it and more in total.
const function Better(new: Amulet, old: Amulet?, main: string): boolean
	if not old then
		return true
	end

	const a, b = Stat(new, main), Stat(old, main)
	if math.abs(a - b) > 1e-6 then
		return a > b
	end

	local sum_new, sum_old = 0, 0
	for _, mod in new.Mods or {} do
		sum_new += mod.Value
	end
	for _, mod in old.Mods or {} do
		sum_old += mod.Value
	end
	return sum_new > sum_old
end

return { Stat = Stat, Better = Better }
