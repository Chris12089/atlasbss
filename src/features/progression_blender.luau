const Remotes = require("@s/remotes")
const Settings = require("@s/core/config").State
const Storage = require("@s/services").ReplicatedStorage
type Order = { Recipe: string, Count: number, StartTime: number }
export type Action = { recipe: string, count: number, collect: boolean, key: string, destination: Vector3 }
local own: Order? = nil
local pending = false
local recipes: any
local function matches(a: Order?, b: Order?): boolean
	return a ~= nil and b ~= nil and a.Recipe == b.Recipe and a.StartTime == b.StartTime and a.Count == b.Count
end
local function action(name: string, n: number, collect: boolean, key: string): (Action?, string)
	local toys = workspace:FindFirstChild("Toys")
	local toy = toys and toys:FindFirstChild("Blender")
	local p = toy and toy:FindFirstChild("Platform")
	if not p or not p:IsA("BasePart") then
		return nil, "Blender unavailable"
	end
	return { recipe = name, count = n, collect = collect, key = key, destination = p.Position },
		(if collect then "Collect " else "Craft ") .. n .. " " .. name
end

local function plan(cache: any, amounts: { [string]: number }, order: { string }, bees: number): (Action?, string)
	if not Settings.prog_blender or not Settings.prog_materials then
		return nil, "Auto Blender off"
	end
	if pending then
		return nil, "Unconfirmed order · check Blender"
	end
	if bees < 15 then
		return nil, "Blender needs 15 bees"
	end
	recipes = recipes or require(Storage.BlenderRecipes)
	local current = cache.BlenderState
	if current then
		if not matches(current, own) then
			return nil, "Existing order · collect manually"
		end
		local elapsed = Remotes.StatTools.GetTotalPlaytime(cache, true)
		if not elapsed then
			return nil, "Waiting for Blender timer"
		end
		local left = current.StartTime + current.Count * recipes.Get(current.Recipe).Time - elapsed
		if left > 0 then
			return nil, current.Recipe .. " · " .. math.ceil(left / 60) .. " min left"
		end
		return action(current.Recipe, current.Count, true, "collect:" .. current.StartTime)
	end
	own = nil
	local blocked: string? = nil
	local visiting: { [string]: boolean } = {}
	local function find(name: string, need: number): (Action?, string?)
		if need <= 0 or visiting[name] then
			return nil, nil
		end
		local recipe = recipes.Get(name)
		if not recipe or not recipe.Ingredients or #recipe.Ingredients == 0 then
			return nil, nil
		end
		if recipe.Requirements and not Remotes.StatTools.CheckReqs(cache, recipe.Requirements) then
			blocked = blocked or name .. " recipe locked"
			return nil, nil
		end
		local count = math.min(10, need)
		local shortages = {}
		local key = { name }
		for _, item in recipe.Ingredients do
			if item.Category ~= "Eggs" or not item.Type or item.Amount <= 0 or item.Type == "Ticket" then
				return nil, nil
			end
			local free = math.max(0, (cache.Eggs[item.Type] or 0) - (amounts[item.Type] or 0))
			count = math.min(count, math.floor(free / item.Amount))
			table.insert(key, item.Type .. "=" .. item.Amount)
			if free < item.Amount then
				table.insert(shortages, { name = item.Type, need = item.Amount - free })
			end
		end
		if count >= 1 then
			return action(name, count, false, table.concat(key, "|"))
		end
		visiting[name] = true
		for _, part in shortages do
			local result, description = find(part.name, part.need)
			if result then
				return result, description
			end
			blocked = blocked or "Need " .. part.need .. " " .. part.name .. " for " .. name
		end
		visiting[name] = nil
		return nil, nil
	end
	for _, name in order do
		local result, description = find(name, amounts[name] - (cache.Eggs[name] or 0))
		if result then
			return result, description or name
		end
	end
	return nil, blocked or "No missing Blender recipes"
end

local function execute(job: Action): string
	local stats = require(Storage.ClientStatCache)
	local cache = Remotes.Cache()
	if pending then
		return "Check Blender"
	end
	if job.collect then
		if not matches(cache.BlenderState, own) then
			return "Order changed"
		end
		local before = cache.Eggs[job.recipe] or 0
		pending = true
		local result = Remotes.Event.BlenderCommand("StopOrder")
		if result == false then
			pending = false
			return "Collection declined"
		end
		local deadline = os.clock() + 5
		repeat
			task.wait(0.2)
		until (Remotes.Cache().Eggs[job.recipe] or 0) >= before + job.count or os.clock() >= deadline
		if (Remotes.Cache().Eggs[job.recipe] or 0) < before + job.count then
			return "Check Blender collection"
		end
		if matches(Remotes.Cache().BlenderState, own) then
			stats:Set("BlenderState", nil)
		end
		pending = false
		own = nil
		return "Collected " .. job.recipe
	end
	if cache.BlenderState then
		return "Blender busy"
	end
	pending = true
	local response = Remotes.Event.BlenderCommand("PlaceOrder", { Recipe = job.recipe, Count = job.count })
	if response == false then
		pending = false
		return "Order declined"
	end
	if
		type(response) ~= "table"
		or response.Recipe ~= job.recipe
		or response.Count ~= job.count
		or type(response.StartTime) ~= "number"
	then
		return "Order unconfirmed"
	end
	own = { Recipe = response.Recipe, Count = response.Count, StartTime = response.StartTime }
	stats:Set("BlenderState", response)
	pending = false
	return "Blending " .. job.recipe
end
return {
	Plan = plan,
	Execute = execute,
	Busy = function()
		return own ~= nil or pending
	end,
}
