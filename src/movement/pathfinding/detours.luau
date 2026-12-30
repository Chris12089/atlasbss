-- Remembers where the player got stuck, so that the next route goes around it.
-- It only makes those places longer and never blocks them, because there might be no other way.

const CannonLinks = require("@s/movement/pathfinding/mesh_data/cannonlinks") :: { [number]: { [number]: string } }

export type Detours = {
	--- By label
	read Shortcuts: { [string]: number? },
	read Nodes: { [number]: number? },
	read Edges: { [number]: { [number]: number? }? },
}

type Entry = {
	From: number?,
	To: number,
	Label: string,
	Toy: string?,
	Cost: number,
	End: number,
}

--studs, doubles every time
const WALK_COST = 40
const SHORTCUT_COST = 300
const MAX_COST = 2400
--things in the way can move, and gates can open
const EXPIRE_TIME = 180

const NAMED_TOYS: { [string]: boolean? } = {
	BluePortal = true,
	RedPortal = true,
	BlueCannon = true,
	YellowCannon = true,
	Slingshot = true,
}

--the other labels are all places to land from the Red Cannon
const toys: { [string]: string? } = {}
for _, links in CannonLinks do
	for _, label in links do
		toys[label] = if NAMED_TOYS[label] then label else "Red Cannon"
	end
end

const entries: { [string]: Entry? } = {}
local cached: Detours?

--- `label` is from the path, empty when walking. A cannon that fails is avoided for all of its flights
const function Report(from: number?, to: number, label: string)
	const toy = toys[label]
	const key = toy or `{from or 0}_{to}`
	const now = os.clock()
	const old = entries[key]

	const cost = if old and old.End > now
		then math.min(old.Cost * 2, MAX_COST)
		elseif label ~= "" then SHORTCUT_COST
		else WALK_COST

	entries[key] = { From = from, To = to, Label = label, Toy = toy, Cost = cost, End = now + EXPIRE_TIME }
	cached = nil
end

const function Get(): Detours?
	if not next(entries) then
		return nil
	end

	const now = os.clock()
	for key, entry in entries do
		if entry.End <= now then
			entries[key] = nil
			cached = nil
		end
	end

	if cached or not next(entries) then
		return cached
	end

	const nodes: { [number]: number? } = {}
	const edges: { [number]: { [number]: number? }? } = {}
	const shortcuts: { [string]: number? } = {}

	for _, entry in entries do
		const from, to = entry.From, entry.To

		if entry.Toy then
			for label, toy in toys do
				if toy == entry.Toy then
					shortcuts[label] = entry.Cost
				end
			end
			continue
		end

		if entry.Label == "" then
			nodes[to] = math.max(nodes[to] or 0, entry.Cost)
		end

		if from then
			const row = edges[from] or {}
			row[to] = entry.Cost
			edges[from] = row
		end
	end

	const detours: Detours = { Nodes = nodes, Edges = edges, Shortcuts = shortcuts }
	cached = detours
	return detours
end

return {
	Report = Report,
	Get = Get,
}
