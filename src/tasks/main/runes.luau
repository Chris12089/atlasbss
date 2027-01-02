const Types = require("@s/types")
const Manager = require("@s/core/manager")
const Config = require("@s/core/config")
const StateConfig = Config.State

const State = require("@s/state")
const Context = State.Context

const Runes = require("@s/features/runes")
const GetBagPercentage = require("@s/features/instant_convert").GetBagPercentage

--- The bag isn't worth emptying below this percentage
const ALMOST_EMPTY = 10
--- Seconds a natural rune needs to have left to empty the bag first
const EMPTY_BAG_TIME = 150
const EMPTY_BAG_COOLDOWN = 300

const MESSAGES = {
	Activate = { Status = "Activating the rune in", Log = "Activated the rune in" },
	Change = { Status = "Changing the rune's shape in", Log = "Changed the rune's shape in" },
}

local empty_bag_at = 0

--- A full bag would interrupt the anomaly
const function should_empty_bag(rune: Types.Rune): boolean
	const ends = rune.Entry.Ends
	return StateConfig.convert_honey
		and os.clock() >= empty_bag_at
		and GetBagPercentage() > ALMOST_EMPTY
		and (not ends or ends - workspace:GetServerTimeNow() > EMPTY_BAG_TIME)
end

const function empty_bag()
	for _, entry in Manager.Fallback do
		if entry.Name == "convert" then
			entry.FN(Context, "the rune")
			break
		end
	end

	if not Context.Cancelled then
		empty_bag_at = os.clock() + EMPTY_BAG_COOLDOWN
	end
end

--startup/3.combat enables this when there is a rune to use
Manager.Add("runes", function(context)
	const rune, action = Runes.Find()

	if not rune or not action then
		Manager.EnabledTasks.runes = nil
		return true
	end

	if action == "Activate" and should_empty_bag(rune) then
		empty_bag()
		return false
	end

	const console = assert(State.Console)
	const field = rune.Entry.Field
	const messages = MESSAGES[action]
	console.Status(nil, messages.Status, field)

	if Runes.Use(rune, action) then
		console.Log(messages.Log, field)
	elseif not context.Cancelled then
		console.Warn("Failed to use the rune in", field)
	end

	return false
end)

Config.OnChange("runes", function(enabled)
	if not enabled then
		Manager.Cancel("runes", false, State.Task1, "Cancelled", true)
	end
end)
return nil
