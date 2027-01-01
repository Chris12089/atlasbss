const Blender = require("@s/features/progression_blender")
const Route = require("@s/features/progression_route")
const Format = require("@s/utils/format").FormatNum
const Config = require("@s/core/config").State
const Remotes = require("@s/remotes")
const Services = require("@s/services")
const Shops = require("@s/movement/shops") :: { [string]: Vector3? }
local Packages: any

type Package = { Category: string, Type: string, Amount: number? }
type Plan = {
	name: string,
	shop: string,
	destination: Vector3?,
	pack: Package?,
	cost: string,
	craft: Blender.Action?,
	blender: string,
	gate: string,
	reason: string,
	ready: boolean,
	slots: number,
	bees: number,
	future: { string },
	price: number,
	signature: string,
}
const allowed: { [string]: boolean } =
	{ Collector = true, Accessory = true, Backpack = true, Parachute = true, Sprinkler = true, HiveSlot = true }
const gates: { [string]: number } = {
	ProShop = 10,
	Mountaintop = 25,
	BlueHQ = 0,
	RedHQ = 0,
	CoconutShop = 35,
	["Petal Shop"] = 35,
	DiamondMaskShop = 30,
}
const function packageFor(shop: string, name: string): Package?
	const shops = workspace:FindFirstChild("Shops")
	const location = if shops then shops:FindFirstChild(shop) else nil
	const items = if location then location:FindFirstChild("Items") else nil
	const display = if items then items:FindFirstChild(name) else nil
	if not display then
		return nil
	end
	const kind = display:FindFirstChild("ItemCategory")
	const item = display:FindFirstChild("ItemType")
	const amount = display:FindFirstChild("ItemAmount")
	if
		not kind
		or not kind:IsA("StringValue")
		or not item
		or not item:IsA("StringValue")
		or not allowed[kind.Value]
	then
		return nil
	end
	if (kind.Value == "HiveSlot") ~= (name == "Hive Slot") then
		return nil
	end
	local count: number? = nil
	if amount then
		if not (amount:IsA("IntValue") or amount:IsA("NumberValue")) or amount.Value ~= 1 then
			return nil
		end
		count = 1
	end
	return { Category = kind.Value, Type = item.Value, Amount = if name == "Hive Slot" then 1 else count }
end

const function owned(pack: Package, cache: any): boolean
	return Packages.PlayerHas(pack, cache) == true
end
const function confirmed(plan: Plan): boolean
	const cache = Remotes.Cache()
	if plan.name == "Hive Slot" then
		return cache.UnlockedCells > plan.slots
	end
	return plan.pack ~= nil and owned(plan.pack, cache)
end

const function exact(n: number): string
	local digits = string.format("%.0f", n)
	local groups = string.reverse(digits):gsub("(%d%d%d)", "%1,")
	return (string.reverse(groups):gsub("^,", ""))
end
const function quote(plan: Plan, cache: any)
	const pack = plan.pack
	if not pack or not plan.destination then
		plan.reason = "Shop item unavailable"
		return
	end
	local amounts: { [string]: number } = {}
	local order = {}
	local cost = Packages.GetCost(pack, cache)
	if type(cost) ~= "table" then
		plan.reason = "Price unavailable"
		return
	end
	local parts = {}
	local missing = {}
	local materials = false
	local signature = { pack.Category, pack.Type }
	for _, part in (if cost.Category then { cost } else cost) do
		local n = part.Amount
		if type(n) ~= "number" or not (n > 0 and n < math.huge) then
			plan.reason = "Invalid price"
			return
		end
		local kind = part.Category
		if kind == "Honey" then
			plan.price += n
		elseif kind == "Eggs" and type(part.Type) == "string" then
			materials = true
			table.insert(order, part.Type)
			amounts[part.Type] = n
			local have = cache.Eggs[part.Type] or 0
			if have < n then
				table.insert(missing, exact(n - have) .. " " .. part.Type)
			end
		else
			plan.reason = "Unsupported currency"
			return
		end
		local label = if kind == "Honey" then "honey" else part.Type
		table.insert(signature, label .. "=" .. tostring(n))
		table.insert(parts, exact(n) .. " " .. label)
	end
	if plan.price <= 0 then
		plan.reason = "No honey price"
		return
	end
	plan.signature = table.concat(signature, "|")
	plan.cost = table.concat(parts, ", ")

	if plan.bees < (gates[plan.shop] or 0) then
		plan.gate = "Needs " .. tostring(gates[plan.shop]) .. " bees"
	elseif not Packages.CanGive(pack, cache) or not Packages.CanPurchase(pack, cache) then
		plan.gate = "Shop requirements not met"
		local reqs = Packages.PurchaseRequirements and Packages.PurchaseRequirements(pack, cache)
		for _, req in reqs or {} do
			if req.Type == "Completed Quests" and req.Pool then
				local counts = cache.Totals and cache.Totals.QuestPoolCounts
				local done = counts and counts[req.Pool] or 0
				if done < req.Amount then
					plan.gate = req.Pool .. " quests: " .. done .. "/" .. req.Amount
					break
				end
			end
		end
	end
	local reserve = Config.prog_reserve
	if not (reserve >= 0 and reserve < math.huge) then
		plan.reason = "Invalid honey reserve"
		return
	end
	local honey = math.min(cache.Honey, Services.LocalPlayer.CoreStats.Honey.Value)
	if not (honey >= 0 and honey < math.huge) then
		plan.reason = "Waiting for honey balance"
		return
	end
	if honey < plan.price + reserve then
		table.insert(missing, 1, exact(plan.price + reserve - honey) .. " honey")
	end

	if materials or cache.BlenderState then
		local ok, job, msg = pcall(Blender.Plan, cache, amounts, order, plan.bees)
		if ok then
			plan.craft = job
			plan.blender = msg
		else
			plan.blender = "Recipe data unavailable"
		end
	end
	if #missing > 0 then
		plan.reason = "Need " .. table.concat(missing, ", ")
		return
	end
	if Blender.Busy() and Config.prog_blender and Config.prog_materials then
		plan.reason = "Waiting for Blender collection"
		return
	end
	if plan.gate ~= "" then
		plan.reason = "Cost covered · shop locked"
		return
	end
	if materials and not Config.prog_materials then
		plan.reason = "Ingredients disabled"
		return
	end
	plan.ready = true
	plan.reason = "Ready"
end

const function build(): Plan
	Packages = Packages or require(Services.ReplicatedStorage.ItemPackages)
	local cache = Remotes.Cache()
	local slots = cache.UnlockedCells
	local bees = Remotes.StatTools.CountBees(cache)
	local plan: Plan = {
		name = "—",
		shop = "—",
		cost = "—",
		blender = "—",
		gate = "",
		reason = "Route complete",
		slots = slots,
		bees = bees,
		ready = false,
		price = 0,
		future = {},
		signature = "",
	}
	local route, err = Route.Parse(Config.prog_route)
	if not route then
		plan.reason = err or "Invalid route"
		return plan
	end
	if type(slots) ~= "number" or slots < 25 or slots > 50 or type(bees) ~= "number" or bees < 1 then
		plan.reason = "Waiting for hive"
		return plan
	end
	local ranks: { [string]: number } = {}
	local missingShop: { [string]: string? } = {}
	local packages: { [string]: Package? } = {}
	for name, entry in Route.Catalog do
		local pack = packageFor(entry.shop, name)
		packages[name] = pack
		if not pack then
			missingShop[entry.group] = name
		elseif owned(pack, cache) then
			ranks[entry.group] = math.max(ranks[entry.group] or 0, entry.rank)
		end
	end
	local upcoming = {}
	for _, name in route do
		local entry = Route.Catalog[name]
		if entry.rank > (ranks[entry.group] or 0) then
			table.insert(upcoming, name)
		end
	end
	local slot = Config.prog_slots and slots >= 25 and slots < Config.prog_max_slots and bees >= slots
	if slot then
		table.insert(upcoming, 1, "Hive Slot")
	end
	if #upcoming == 0 then
		return plan
	end
	plan.name = upcoming[1]
	plan.shop = if slot then "Mountaintop" else Route.Catalog[plan.name].shop
	plan.pack = if slot then packageFor(plan.shop, plan.name) else packages[plan.name]
	if not slot then
		local missing = missingShop[Route.Catalog[plan.name].group]
		if missing then
			plan.reason = "Missing shop data: " .. missing
			return plan
		end
	end
	plan.destination = Shops[plan.shop]
	for i = 2, math.min(5, #upcoming) do
		table.insert(plan.future, upcoming[i])
	end
	quote(plan, cache)
	return plan
end
return { Build = build, Confirmed = confirmed }
