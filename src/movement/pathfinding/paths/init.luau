const Cannon = require("@s/movement/pathfinding/paths/cannon")
const UseToy = require("@s/movement/pathfinding/paths/toys")

type Handler = (Vector3) -> boolean

const handlers: { [string]: Handler? } = {
	KingBeetle = require("@s/movement/pathfinding/paths/kingbeetle"),
	Glide = require("@s/movement/pathfinding/glide").Glide,
}

const groups = {
	require("@s/movement/pathfinding/paths/diamond"),
	require("@s/movement/pathfinding/paths/drop"),
	require("@s/movement/pathfinding/paths/jump"),
}

for _, group in groups do
	for label, handler in group do
		handlers[label] = handler
	end
end

const toy_names: { [string]: string? } = {
	BluePortal = "Blue Portal",
	RedPortal = "Red Portal",
	BlueCannon = "Blue Cannon",
	YellowCannon = "Yellow Cannon",
	Slingshot = "Slingshot",
}

--- nil   = no handler,
--- false = handler failed
return function(label: string, target: Vector3): boolean?
	const handler = handlers[label]
	if handler then
		return handler(target)
	end

	const timing = Cannon.Times[label]
	if timing then
		return Cannon.Run(target, timing.Delay, timing.Duration)
	end

	const toy = toy_names[label]
	if toy then
		return UseToy(toy)
	end

	return nil
end
