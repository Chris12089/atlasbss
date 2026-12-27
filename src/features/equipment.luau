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
}

const failed_until: { [string]: number? } = {}
--- Returns false if context is cancelled. Retries are already handled
const function Equip(item: string, silent: boolean?): boolean
	const retry_at = failed_until[item]
	if retry_at then
		if os.clock() < retry_at then
			return true
		end

		failed_until[item] = nil
	end

	const shop = ShopMap[item]
	local owned

	if not shop then
		return true
	end

	const cache = Remotes.Cache()
	const mask = string.find(item, "Mask") ~= nil
	const items = if mask then cache.Accessories else cache.Collectors
	if type(items) ~= "table" then
		return true
	end

	for _, v in items do
		if v == item then
			owned = true
			break
		end
	end

	if not owned then
		return true
	end

	if not silent and State.Console then
		State.Console.Status(nil, "Equiping", item)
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
			failed_until[item] = os.clock() + 60
			return true
		end
	end

	const data: Types.EquipData = {
		Type = item,
		Category = if mask then "Accessory" else "Collector",
	}

	if Remotes.Event.ItemPackageEvent("Equip", data) then
		task.wait(0.25)
		return true
	else
		const console = State.Console
		if console then
			console.Error("Failed to equip", item)
		else
			warn(`Failed to equip {item}`)
		end

		failed_until[item] = os.clock() + 60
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
	Equip = Equip,
	--DemonMask = DemonMask,
}
