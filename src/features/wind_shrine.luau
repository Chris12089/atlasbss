const Types = require("@s/types")
const StateConfig = require("@s/core/config").State

const State = require("@s/state")
const Context = State.Context

const Remotes = require("@s/remotes")
const WaitWhile = require("@s/services").WaitWhile
const FormatNum = require("@s/utils/format").FormatNum

const function normalize(name: string): string
	return (string.gsub(string.lower(name), "%s", ""))
end

const function FindItem(): (Types.EggTypeName?, string?)
	const wanted = normalize(StateConfig.windshrine_item)

	for name, item in Remotes.EggTypes do
		if
			item.DonatableToWindShrine
			and (
				normalize(name) == wanted
				or normalize(item.DisplayName) == wanted
				or normalize(item.PluralDisplayName) == wanted
			)
		then
			return name, item.DisplayName
		end
	end

	return nil, nil
end

const function time_left(data: Types.ClientStatCache): number
	const last = data.SystemTimes.WindShrine
	return if last then math.max(3600 - (workspace:GetServerTimeNow() - last), 0) else 0
end

const function GetCooldown(data: Types.ClientStatCache): number
	const remaining = time_left(data)
	if remaining > 0 then
		return remaining
	end

	const item = FindItem()
	const amount = math.floor(StateConfig.windshrine_amount)

	const can_donate = item and amount >= 1 and (data.Eggs[item] or 0) >= amount
	return if can_donate then 0 else 30
end

const function Donate(): boolean
	const item, display_name = FindItem()
	const amount = math.floor(StateConfig.windshrine_amount)

	const console = assert(State.Console)
	console.Status(nil, `Donating {amount}x {display_name} to Wind Shrine`)

	Remotes.Event.WindShrineDonation(assert(item), amount)
	Remotes.Event.WindShrineTrigger()

	return WaitWhile(function()
		return not Context.Cancelled and time_left(Remotes.Cache()) <= 0
	end, 4) and not Context.Cancelled
end

const function CheckFavour()
	const shrine = Remotes.Cache().WindShrine
	const notify = assert(State.Notify)
	notify("Wind Shrine", `Favour: {FormatNum(if shrine then shrine.WindyFavor or 0 else 0)}`)
end

return {
	FindItem = FindItem,
	GetCooldown = GetCooldown,
	Donate = Donate,
	CheckFavour = CheckFavour,
}
