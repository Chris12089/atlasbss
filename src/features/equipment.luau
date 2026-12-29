const Types = require("@s/types")
const _StateConfig = require("@s/core/config").State

const State = require("@s/state")
const Context = State.Context

const Remotes = require("@s/remotes")
const Shops = require("@s/movement/shops")
const Move = require("@s/movement").Move

const ShopMap = {
	["Gummy Mask"] = Shops.GummyBearShop,
	["Gummyballer"] = Shops.GummyBearShop,
	["Bubble Mask"] = Shops.BlueHQ,
	["Tide Popper"] = Shops.BlueHQ,
	["Fire Mask"] = Shops.RedHQ,
	["Dark Scythe"] = Shops.RedHQ,
	["Diamond Mask"] = Shops.DiamondMaskShop,
	["Demon Mask"] = Shops.LavaShop,
	["Honey Mask"] = Shops.MasterRoomShop,
	["Petal Wand"] = Shops["Petal Shop"],
	["Scythe"] = Shops.RedHQ,
	["Bubble Wand"] = Shops.BlueHQ,

	["Scooper"] = Shops.BasicShop,
	["Rake"] = Shops.BasicShop,
	["Clippers"] = Shops.BasicShop,
	["Magnet"] = Shops.BasicShop,
	["Vacuum"] = Shops.BasicShop,

	["Super-Scooper"] = Shops.ProShop,
	["Pulsar"] = Shops.ProShop,
	["Electro-Magnet"] = Shops.ProShop,
	["Scissors"] = Shops.ProShop,
	["Honey Dipper"] = Shops.ProShop,

	["Golden Rake"] = Shops.Mountaintop,
	["Spark Staff"] = Shops.Mountaintop,
	["Porcelain Dipper"] = Shops.Mountaintop,
}

const failed_end_times: { [string]: number? } = {}

const function is_mask(item: string): boolean
	return string.find(item, "Mask") ~= nil
end

const function CanEquip(item: string): boolean
	const failed_end_time = failed_end_times[item]
	if failed_end_time then
		if os.clock() < failed_end_time then
			return false
		end

		failed_end_times[item] = nil
	end

	const cache = Remotes.Cache()
	const items = if is_mask(item) then cache.Accessories else cache.Collectors

	return ShopMap[item] ~= nil and table.find(items, item) ~= nil
end

--- Returns false if context is cancelled. Retries are already handled
const function Equip(item: string, silent: boolean?): boolean
	if not CanEquip(item) then
		return true
	end

	if not silent then
		const console = assert(State.Console)
		console.Status(nil, "Equiping", item)
	end

	for i = 1, 4 do
		if Move(ShopMap[item], item) then
			task.wait(0.25)
			break
		end

		if Context.Cancelled or Context.Cancelled2 then
			return false
		end

		if i == 4 then
			failed_end_times[item] = os.clock() + 60
			return true
		end
	end

	const data: Types.EquipData = {
		Type = item,
		Category = if is_mask(item) then "Accessory" else "Collector",
	}

	if Remotes.Event.ItemPackageEvent("Equip", data) then
		task.wait(0.25)
		return true
	else
		const console = assert(State.Console)
		console.Error("Failed to equip", item)

		failed_end_times[item] = os.clock() + 60
		return true
	end
end

--- Returns false if context is cancelled. Retries are already handled
--[[ local function DemonMask(task: string): boolean
	return StateConfig.demon_mask
		and StateConfig.demon_mask_wl[task] == true
		and not State.Character:FindFirstChild("Demon Mask")
		and Equip("Demon Mask", true)
end ]]

return {
	CanEquip = CanEquip,
	Equip = Equip,
	--DemonMask = DemonMask,
}
