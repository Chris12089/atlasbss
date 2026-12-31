const Types = require("@s/types")
const Manager = require("@s/core/manager")
const State = require("@s/state")
const Context = State.Context

const Config = require("@s/core/config")
const StateConfig = Config.State

const Hive = require("@s/features/hive")
const Remotes = require("@s/remotes")
const Move = require("@s/movement").Move
const Shops = require("@s/movement/shops")

const Services = require("@s/services")
const Player = Services.LocalPlayer
const WaitWhile = Services.WaitWhile
const FormatNum = require("@s/utils/format").FormatNum

const CHECK_INTERVAL = 300
const RETRY_COOLDOWN = 60
const FEED_DELAY = 0.3

local next_check = 0

const function buy_treats(amount: number): boolean
	const console = assert(State.Console)
	console.Status(true, "Buying", `{FormatNum(amount)} treats`)

	if not Move(Shops.TreatShop, "Treat Shop") then
		return false
	end

	const bought = Remotes.Event.ItemPackageEvent("Purchase", {
		Type = "Treat",
		Category = "Eggs",
		Amount = amount,
	})

	if not bought then
		console.Error("Failed to buy treats")
	end
	return bought
end

const function feed(bee: Hive.HiveBee, amount: number): boolean
	if not Move(Player.SpawnPos.Value.Position, "Hive") then
		return false
	end

	const console = assert(State.Console)
	console.Status(nil, "Feeding", `{FormatNum(amount)} treats to a level {bee.Level} bee`)

	const treats, fed, honeycomb = Remotes.Event.ConstructHiveCellFromEgg(bee.X, bee.Y, "Treat", amount, false)
	if not fed then
		console.Error("Failed to feed treats")
		return false
	end

	const data = Remotes.Cache()
	if treats then
		data.Eggs.Treat = treats
	end
	if honeycomb then
		data.Honeycomb = honeycomb
	end

	WaitWhile(function()
		return not Context.Cancelled
	end, FEED_DELAY)

	return true
end

Manager.Add("hive", function(context): boolean
	if os.clock() < next_check then
		return true
	end

	next_check = os.clock() + RETRY_COOLDOWN

	local data = Hive.Refresh()
	local can_buy = StateConfig.hive_buy_treats
	local worked = false

	while not context.Cancelled do
		const target = StateConfig.hive_target_lvl
		const bees = Hive.GetBees(data, target)
		const bee = bees[1]

		if not bee then
			break
		end

		Hive.UpdateMultiplier(bee)

		const owned = data.Eggs.Treat or 0
		const total = Hive.GetTotalTreats(bees, target)
		const amount = Hive.GetTreats(bee, if owned >= total then target else bee.Level + 1)

		if owned >= amount then
			if not feed(bee, amount) then
				return false
			end
			worked = true
			data = Remotes.Cache()
		else
			const affordable = Player.CoreStats.Honey.Value // Hive.TREAT_PRICE
			const to_buy = math.min(total - owned, affordable)

			if not can_buy or owned + to_buy < amount then
				break
			end

			can_buy = false
			if not buy_treats(to_buy) then
				return false
			end
			worked = true
			data = Hive.Refresh()
		end
	end

	if context.Cancelled then
		return false
	end

	next_check = os.clock() + CHECK_INTERVAL
	if worked then
		Hive.UpdateLabel()
	end

	return true
end, { "Passive" })

const function refresh()
	next_check = 0
	Manager.Cancel("hive", StateConfig.hive_lvl_up, State.Task1, "Cancelled", true)
end

refresh()
Config.OnChange("hive_lvl_up", refresh)
Config.OnChange("hive_buy_treats", refresh)
Config.OnChange("hive_target_lvl", refresh)
Config.OnChange("hive_refresh_honey", Hive.UpdateLabel)

return nil
