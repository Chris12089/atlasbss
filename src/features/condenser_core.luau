--!strict
-- Nectar Condenser choice with no Roblox access.

--- One vial takes this much of its nectar.
const COST_HOURS = 12
--- The game refuses to make more than this.
const MAX_VIALS = 10

--- The nectar to turn into a vial: an allowed one that still has `keep` hours left afterwards. The fewest vials come
--- first, then the longest nectar.
const function Pick(
	allowed: { [string]: boolean? },
	hours: { [string]: number? },
	vials: { [string]: number? },
	keep: number
): string?
	local best: string?

	for name, left in hours do
		if not left or not allowed[name] or left < COST_HOURS + keep or (vials[name] or 0) >= MAX_VIALS then
			continue
		end

		if best then
			const count, best_count = vials[name] or 0, vials[best] or 0
			if count > best_count or count == best_count and left <= (hours[best] or 0) then
				continue
			end
		end
		best = name
	end
	return best
end

return { Pick = Pick }
