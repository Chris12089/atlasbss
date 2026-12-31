const Types = require("@s/types")
const Core = require("@s/movement/pathfinding/access_core")
const Remotes = require("@s/remotes")

const Waypoints: Types.Waypoints = require("@s/movement/pathfinding/mesh_data/waypoints")
const Connections = require("@s/movement/pathfinding/mesh_data/connections") :: Types.Connections
const CannonLinks = require("@s/movement/pathfinding/mesh_data/cannonlinks") :: Types.Connections

const REFRESH_SECONDS = 10

const door_edges: { [Instance]: { Core.Edge }? } = {}
local edges: { [number]: { [number]: boolean? } } = {}
local next_refresh = 0

const function block(from: number, to: number)
	local row = edges[from]
	if not row then
		row = {}
		edges[from] = row
	end
	row[to] = true
end

--- Edges the player cannot use yet: closed gates, and cannons that want more bee types
return function(): { [number]: { [number]: boolean? } }
	if os.clock() < next_refresh then
		return edges
	end
	next_refresh = os.clock() + REFRESH_SECONDS
	edges = {}

	const data = Remotes.Cache()

	for _, gate in workspace.Gates:GetChildren() do
		const door = gate:FindFirstChild("Door")
		--the Coconut Gate opens and closes with the crab fight, not with progress
		if not door or not door:IsA("BasePart") or gate.Name == "Coconut Gate" or Remotes.MeetsRequirements(gate, data) then
			continue
		end

		const crossing = door_edges[gate]
			or Core.DoorEdges(Waypoints, Connections, CannonLinks, door.CFrame, door.Size)
		door_edges[gate] = crossing
		for _, edge in crossing do
			block(edge.From, edge.To)
		end
	end

	const usable: { [string]: boolean? } = {}
	for from, links in CannonLinks do
		for to, label in links do
			const name = Core.ToyFor(label)
			local can = usable[name]
			if can == nil then
				const toy = workspace.Toys:FindFirstChild(name)
				can = toy ~= nil and Remotes.MeetsRequirements(toy, data)
				usable[name] = can
			end
			if not can then
				block(from, to)
			end
		end
	end
	return edges
end
