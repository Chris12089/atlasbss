-- Names match the display parts in workspace.Shops. The parts supply the actual package IDs.
type Entry = { shop: string, group: string, rank: number }
const catalog: { [string]: Entry } = {}
const names: { [string]: string } = {}
const all: { string } = {}
const function group(key: string, tiers: { { string } })
	for rank, tier in tiers do
		for i = 2, #tier do
			const name = tier[i]
			catalog[name] = { shop = tier[1], group = key, rank = rank }
			names[string.lower(name)] = name
			table.insert(all, name)
		end
	end
end
group(
	"tool",
	{
		{ "BasicShop", "Scooper" },
		{ "BasicShop", "Rake" },
		{ "BasicShop", "Clippers" },
		{ "BasicShop", "Magnet" },
		{ "BasicShop", "Vacuum" },
		{ "ProShop", "Super-Scooper" },
		{ "ProShop", "Pulsar" },
		{ "ProShop", "Electro-Magnet" },
		{ "ProShop", "Scissors" },
		{ "ProShop", "Honey Dipper" },
		{ "BlueHQ", "Bubble Wand" },
		{ "Mountaintop", "Golden Rake" },
		{ "Mountaintop", "Spark Staff" },
		{ "Mountaintop", "Porcelain Dipper" },
		{ "Petal Shop", "Petal Wand" },
		{ "BlueHQ", "Tide Popper" },
	}
)
group(
	"bag",
	{
		{ "BasicShop", "Pouch" },
		{ "BasicShop", "Jar" },
		{ "BasicShop", "Backpack" },
		{ "BasicShop", "Canister" },
		{ "ProShop", "Mega-Jug" },
		{ "ProShop", "Compressor" },
		{ "ProShop", "Elite Barrel" },
		{ "ProShop", "Port-O-Hive" },
		{ "BlueHQ", "Blue Port-O-Hive" },
		{ "Mountaintop", "Porcelain Port-O-Hive" },
		{ "CoconutShop", "Coconut Canister" },
	}
)
group(
	"boots",
	{
		{ "BasicShop", "Basic Boots" },
		{ "ProShop", "Hiking Boots" },
		{ "Mountaintop", "Beekeeper's Boots" },
		{ "CoconutShop", "Coconut Clogs" },
		{ "GummyBearShop", "Gummy Boots" },
	}
)
group(
	"belt",
	{
		{ "BasicShop", "Belt Pocket" },
		{ "ProShop", "Belt Bag" },
		{ "Mountaintop", "Mondo Belt Bag" },
		{ "MasterRoomShop", "Honeycomb Belt" },
		{ "Petal Shop", "Petal Belt" },
		{ "CoconutShop", "Coconut Belt" },
	}
)
group(
	"head",
	{
		{ "BasicShop", "Helmet" },
		{ "ProShop", "Propeller Hat" },
		{ "Mountaintop", "Beekeeper's Mask" },
		{ "BlueHQ", "Bubble Mask" },
		{ "DiamondMaskShop", "Diamond Mask" },
	}
)
group("glider", { { "ProShop", "Parachute" }, { "Mountaintop", "Glider" } })
group(
	"blue guard",
	{ { "BlueHQ", "Blue Guard" }, { "BlueHQ", "Elite Blue Guard" }, { "BlueHQ", "Bucko Guard" }, {
		"MasterRoomShop",
		"Cobalt Guard",
	} }
)
group(
	"red guard",
	{ { "RedHQ", "Red Guard" }, { "RedHQ", "Elite Red Guard" }, { "RedHQ", "Riley Guard" }, {
		"MasterRoomShop",
		"Crimson Guard",
	} }
)
group(
	"sprinkler",
	{
		{ "BadgeBearersGuild", "Basic Sprinkler" },
		{ "BadgeBearersGuild", "Silver Soakers" },
		{ "BadgeBearersGuild", "Golden Gushers" },
		{ "BadgeBearersGuild", "Diamond Drenchers" },
		{ "BadgeBearersGuild", "The Supreme Saturator" },
	}
)
local default = {
	"Rake",
	"Jar",
	"Magnet",
	"Backpack",
	"Vacuum",
	"Canister",
	"Basic Boots",
	"Belt Pocket",
	"Helmet",
	"Super-Scooper",
	"Mega-Jug",
	"Electro-Magnet",
	"Compressor",
	"Hiking Boots",
	"Belt Bag",
	"Honey Dipper",
	"Port-O-Hive",
	"Blue Port-O-Hive",
	"Bubble Wand",
	"Glider",
	"Beekeeper's Mask",
	"Beekeeper's Boots",
	"Mondo Belt Bag",
	"Golden Rake",
	"Bubble Mask",
	"Porcelain Dipper",
	"Porcelain Port-O-Hive",
	"Cobalt Guard",
	"Crimson Guard",
	"Coconut Canister",
	"Coconut Clogs",
	"Diamond Mask",
	"Petal Belt",
	"Tide Popper",
}
const function parse(text: string): ({ string }?, string?)
	if not string.find(text, "%S") then
		return default, nil
	end
	if #text > 4096 then
		return nil, "Route is too long"
	end
	local route = {}
	local seen: { [string]: boolean } = {}
	for _, value in string.split(text, ",") do
		const key = string.lower(string.match(value, "^%s*(.-)%s*$") or "")
		const name = names[key]
		if not name then
			return nil, "Unknown item: " .. string.sub(value, 1, 32)
		end
		if seen[name] then
			return nil, "Duplicate item: " .. name
		end
		seen[name] = true
		table.insert(route, name)
	end
	return route, nil
end
table.sort(all)
return { Catalog = catalog, All = all, Default = default, Parse = parse }
