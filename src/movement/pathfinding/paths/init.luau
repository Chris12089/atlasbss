const Cannon = require("@s/movement/pathfinding/paths/cannon")
const UseToy = require("@s/movement/pathfinding/paths/toys")

type Handler = (Vector3) -> boolean
type CannonTime = { read Delay: number, read Duration: number }

const handlers: { [string]: Handler? } = {
	KingBeetle = require("@s/movement/pathfinding/paths/kingbeetle"),
	Glide = require("@s/movement/pathfinding/glide").Glide,
	GlideOnly = require("@s/movement/pathfinding/glide").GlideOnly,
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

const cannon_times: { [string]: CannonTime? } = {
	["20BeeGate"] = { Delay = 0.6, Duration = 5 },
	["Badge Guild"] = { Delay = 0.95, Duration = 4.7 },
	["Bamboo Field"] = { Delay = 1.25, Duration = 2 },
	["Blue Flower Field"] = { Delay = 0.7, Duration = 3.3 },
	["Blue HQ"] = { Delay = 0.4, Duration = 4.4 },
	["Brown Bear"] = { Delay = 1.4, Duration = 6 },
	["Sticker Printer"] = { Delay = 1.5, Duration = 2 },
	["Stick Bug"] = { Delay = 0.3, Duration = 1 },
	["Cactus Field"] = { Delay = 0.95, Duration = 2.7 },
	["Clover Field"] = { Delay = 0.5, Duration = 4 },
	["Honey Bee"] = { Delay = 1.15, Duration = 6 },
	["Mountain Top Field"] = { Delay = 2.25, Duration = 0 },
	["Mythic Meteor Shower"] = { Delay = 0.95, Duration = 6 },
	["Pine Tree Forest"] = { Delay = 0.925, Duration = 5 },
	["Pineapple Patch"] = { Delay = 1.85, Duration = 3 },
	["Polar Bear"] = { Delay = 1.2, Duration = 1.4 },
	["Pumpkin Patch"] = { Delay = 0.95, Duration = 3.5 },
	["Rose Field"] = { Delay = 0.55, Duration = 3 },
	["Spider Field"] = { Delay = 0.9, Duration = 0.3 },
	["Star Hall"] = { Delay = 0.75, Duration = 4.15 },
	["Strawberry Field"] = { Delay = 0.7, Duration = 1.8 },
	["Stump Field"] = { Delay = 1.85, Duration = 5.4 },
	["Treat Dispenser"] = { Delay = 1.6, Duration = 2.3 },
}

--- nil   = no handler,
--- false = handler failed
return function(label: string, target: Vector3): boolean?
	const handler = handlers[label]
	if handler then
		return handler(target)
	end

	const timing = cannon_times[label]
	if timing then
		return Cannon(target, timing.Delay, timing.Duration)
	end

	const toy = toy_names[label]
	if toy then
		return UseToy(toy)
	end

	return nil
end
