const State = require("@s/state")

const RANGE = 10
const CHECK_SECONDS = 1

--set once the game showed a sprinkler we just placed; until then its folder can't be relied on
local works = false
local arrived = false
local checked_at = -math.huge
local last_found = true

--- One of our sprinklers stands near one of the places.
const function Find(name: string, positions: { Vector3 }): boolean
	const gadgets = workspace:FindFirstChild("Gadgets")
	for _, model in if gadgets then gadgets:GetChildren() else {} do
		if model.Name ~= name or not model:IsA("PVInstance") then
			continue
		end

		const pos = model:GetPivot().Position
		for _, spot in positions do
			const dx, dz = pos.X - spot.X, pos.Z - spot.Z
			if dx * dx + dz * dz <= RANGE * RANGE then
				works = true
				return true
			end
		end
	end
	return false
end

--- The sprinklers that were placed here are gone, so they have to be placed again.
--- When the game doesn't show them, they are placed again after every walk to the field.
const function Missing(name: string, positions: { Vector3 }): boolean
	const now = os.clock()
	if arrived or now - checked_at >= CHECK_SECONDS then
		checked_at = now
		last_found = Find(name, positions)
	end
	return if works then not last_found else arrived
end

const function Placed(field: string?, spot: Vector3?)
	arrived = false
	last_found = true
	checked_at = os.clock()
	State.SprinklersField = field
	State.SprinklersSpot = spot
end

return {
	Find = Find,
	Missing = Missing,
	Placed = Placed,
	-- stylua: ignore
	Arrived = function() arrived = true end,
}
