-- Which walking edges pass through a gate, and which toy an edge needs. No game access.

type Points = { Vector3 }
type Links = { [number]: { [number]: string? }? }

export type Edge = { From: number, To: number }

const MARGIN = 1

const toys: { [string]: string? } = {
	BluePortal = "Blue Portal",
	RedPortal = "Red Portal",
	BlueCannon = "Blue Cannon",
	YellowCannon = "Yellow Cannon",
	Slingshot = "Slingshot",
}

--- Every other label in the cannon links names where the Red Cannon lands
const function ToyFor(label: string): string
	return toys[label] or "Red Cannon"
end

--- Slab test of one axis: narrows the part of the segment (0 to 1) that is inside
const function clip(from: number, to: number, half: number, enter: number, leave: number): (number, number)
	const delta = to - from
	if math.abs(delta) < 1e-6 then
		if math.abs(from) > half then
			return 1, 0
		end
		return enter, leave
	end

	const a, b = (-half - from) / delta, (half - from) / delta
	return math.max(enter, math.min(a, b)), math.min(leave, math.max(a, b))
end

const function CrossesBox(from: Vector3, to: Vector3, size: Vector3): boolean
	local enter, leave = clip(from.X, to.X, size.X / 2 + MARGIN, 0, 1)
	enter, leave = clip(from.Y, to.Y, size.Y / 2 + MARGIN, enter, leave)
	enter, leave = clip(from.Z, to.Z, size.Z / 2 + MARGIN, enter, leave)
	return enter <= leave
end

--- Edges that are not flights and go through the door
const function DoorEdges(points: Points, connections: Links, flights: Links, frame: CFrame, size: Vector3): { Edge }
	const edges = {}
	const placed: { [number]: Vector3 } = {}

	for id, point in points do
		placed[id] = frame:PointToObjectSpace(point)
	end

	for from, position in placed do
		const flying = flights[from]
		for to in connections[from] or {} do
			const target = placed[to]
			if target and not (flying and flying[to]) and CrossesBox(position, target, size) then
				table.insert(edges, { From = from, To = to })
			end
		end
	end
	return edges
end

-- Jump shortcuts climb 15 to 19 studs. 14.6 studs of jump (power 75) makes them, 7.9 (power 55, no
-- boots) does not and gets stuck there.
const MIN_JUMP = 14

const function CanUseJumpLinks(jump_power: number, gravity: number): boolean
	return jump_power * jump_power / (2 * gravity) >= MIN_JUMP
end

return {
	CanUseJumpLinks = CanUseJumpLinks,
	ToyFor = ToyFor,
	CrossesBox = CrossesBox,
	DoorEdges = DoorEdges,
}
