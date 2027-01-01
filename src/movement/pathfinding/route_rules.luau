const State = require("@s/state")
const Config = require("@s/core/config")
const Remotes = require("@s/remotes")

export type Edge = {
	From: number,
	To: number,
	BothWays: boolean?,
}

export type EdgeRules = { [string]: { Edge } }
export type NodeRules = { [string]: { number } }

export type BlockedEdges = { [number]: { [number]: boolean? } }
export type BlockedNodes = { [number]: boolean? }

export type Blocked = {
	Edges: BlockedEdges?,
	Nodes: BlockedNodes?,
}

local decorations_destroyed = Config.State.hide_decorations == true
Config.Subscribe("hide_decorations", function(value)
	if value == true then
		decorations_destroyed = true
	end
end)

const is_blocked_fns: { [string]: (() -> boolean)? } = {
	Requires35Bees = function()
		return not (State.Bees >= 35)
	end,
	RequiresDecorationsDestroyed = function()
		return not (decorations_destroyed or Config.State.hide_decorations)
	end,
	RequiresVinesCut = function()
		return not Remotes.IsGateOpen("Vines", Remotes.Cache())
	end,
}

const function block_edge(blocked: BlockedEdges, from: number, to: number)
	local row = blocked[from]

	if not row then
		row = {}
		blocked[from] = row
	end

	row[to] = true
end

return function(edge_rules: EdgeRules, node_rules: NodeRules): Blocked?
	const blocked_edges: BlockedEdges = {}
	const blocked_nodes: BlockedNodes = {}
	const checked: { [string]: boolean? } = {}

	const function check_condition(condition: string): boolean
		const previous = checked[condition]
		if previous ~= nil then
			return previous
		end

		const is_blocked_fn = is_blocked_fns[condition]
		local blocked = true

		if is_blocked_fn then
			blocked = is_blocked_fn()
		end

		checked[condition] = blocked
		return blocked
	end

	for condition, edges in edge_rules do
		if #edges == 0 or not check_condition(condition) then
			continue
		end

		for _, edge in edges do
			block_edge(blocked_edges, edge.From, edge.To)

			if edge.BothWays then
				block_edge(blocked_edges, edge.To, edge.From)
			end
		end
	end

	for condition, nodes in node_rules do
		if #nodes > 0 and check_condition(condition) then
			for _, id in nodes do
				blocked_nodes[id] = true
			end
		end
	end

	const edges = if next(blocked_edges) then blocked_edges else nil
	const nodes = if next(blocked_nodes) then blocked_nodes else nil
	return if edges or nodes then { Edges = edges, Nodes = nodes } else nil
end
