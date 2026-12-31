const Types = require("@s/types")
const StateConfig = require("@s/core/config").State
const Remotes = require("@s/remotes")

const Recipes = Remotes.BlenderRecipes
const FINISH_MARGIN = 10

const function GetTimeLeft(data: Types.ClientStatCache): number?
	const order = data.BlenderState
	if not order then
		return nil
	end

	const recipe = Recipes[order.Recipe]
	const playtime = Remotes.StatTools.GetTotalPlaytime(data, true)
	if not recipe or not playtime then
		return math.huge
	end

	return order.StartTime + order.Count * recipe.Time + FINISH_MARGIN - playtime
end

const function get_affordable(name: string, stock: Types.CacheNumberMap): number
	local count = math.huge
	for _, item in Recipes[name].Ingredients do
		count = math.min(count, (stock[item.Type] or 0) // item.Amount)
	end
	return count
end

const function get_first_order(name: string, count: number, stock: Types.CacheNumberMap): Types.BlenderOrder?
	local first: Types.BlenderOrder?

	for _, item in Recipes[name].Ingredients do
		const needed = item.Amount * count
		const missing = needed - (stock[item.Type] or 0)

		if missing > 0 then
			const order = if Recipes[item.Type] then get_first_order(item.Type, missing, stock) else nil
			if not order then
				return nil
			end
			first = first or order
		end

		stock[item.Type] = math.max(-missing, 0)
	end

	return first or { Recipe = name, Count = count }
end

const function GetNextOrder(data: Types.ClientStatCache, refused: { [string]: boolean? }): Types.BlenderOrder?
	const target = StateConfig.blender_target
	const eggs: Types.CacheNumberMap = data.Eggs :: any
	local best: Types.BlenderOrder?
	local best_owned = math.huge

	for item in StateConfig.blender_items do
		const name = item:gsub(" ", "")
		const owned = eggs[name] or 0

		if not Recipes[name] or owned >= target or owned >= best_owned then
			continue
		end

		const affordable = get_affordable(name, eggs)
		local order: Types.BlenderOrder?

		if affordable >= 1 then
			order = { Recipe = name, Count = math.min(affordable, math.ceil(target - owned)) }
		elseif StateConfig.blender_ingredients then
			order = get_first_order(name, 1, table.clone(eggs))
		end

		if order and not refused[order.Recipe] then
			order.Count = math.min(order.Count, StateConfig.blender_max)
			best, best_owned = order, owned
		end
	end

	return best
end

return {
	GetTimeLeft = GetTimeLeft,
	GetNextOrder = GetNextOrder,
}
