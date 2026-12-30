const ReplicatedStorage = require("@s/services").ReplicatedStorage
const Remotes = require("@s/remotes")
const Core = require("@s/features/hive_core")

const Event: any = Remotes.Event
const BeeTypes = require(ReplicatedStorage.BeeTypes) :: any

const TRIES = 4

--- Runs functions of the game, which can lower the identity of this thread.
const function keep_identity(fn: () -> ())
	const identity = getthreadidentity()
	fn()
	setthreadidentity(identity)
end

const function stat_cache(): any
	return require(ReplicatedStorage.ClientStatCache)
end

const function Bee(slot: Core.Slot): Core.Bee?
	const honeycomb: any = Remotes.Cache().Honeycomb
	const column = honeycomb["x" .. slot.X]
	const bee = if column then column["y" .. slot.Y] else nil
	return if bee and bee.Type then bee else nil
end

const function Rarity(bee_type: string): string?
	const known = BeeTypes:Get(bee_type)
	return if known then known.Rarity else nil
end

const function Held(item: string): number
	return (Remotes.Cache() :: any).Eggs[item] or 0
end

--- Gives an item to the bee in a slot. Returns how many were used, or nil when the server refused.
--- Without `amount`, Royal Jelly rolls on by the "auto jelly" settings of the game.
const function Feed(slot: Core.Slot, item: string, amount: number?): number?
	for attempt = 1, TRIES do
		const before = Held(item)
		const eggs, ok, honeycomb, discovered, uses =
			Event.ConstructHiveCellFromEgg(slot.X, slot.Y, item, amount, if amount then false else nil)

		if ok then
			keep_identity(function()
				const cache = stat_cache()
				cache:Set({ "Eggs", item }, eggs)
				cache:Set("DiscoveredBees", discovered)
				cache:Set("Honeycomb", honeycomb)
				cache:Set({ "Totals", "EggUses" }, uses)
			end)
			return before - eggs
		end
		task.wait(0.5 * attempt)
	end
	return nil
end

const JELLY_SETTINGS = {
	"RollToGifted",
	"RollToMutation",
	"RollToLegendary",
	"RollToMythic",
	"RollToBeeType",
	"RollToRarity",
	"RollToMutationType",
	"RollToBeeTypeIgnoreHigher",
	"RollToBeeTypeStopRarity",
}

--- Sets the game's own "auto jelly" options: every option that is not named is switched off. Returns the old ones.
const function SetJelly(values: { [string]: any }): { [string]: any }
	const old = {}
	const settings = (Remotes.Cache() :: any).Settings or {}

	for _, name in JELLY_SETTINGS do
		const value = if values[name] == nil then false else values[name]
		old[name] = settings[name]
		if (settings[name] or false) ~= value then
			keep_identity(function()
				stat_cache():Set({ "Settings", name }, value)
			end)
			Event.PlayerSettingsEvent(name, value)
		end
	end
	return old
end

return {
	Bee = Bee,
	Rarity = Rarity,
	Held = Held,
	Feed = Feed,
	SetJelly = SetJelly,
}
