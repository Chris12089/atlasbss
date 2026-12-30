const State = require("@s/state")
const Context = State.Context
const StateConfig = require("@s/core/config").State

const Types = require("@s/types")
const Remotes = require("@s/remotes")
const FormatNum = require("@s/utils/format").FormatNum
const WaitWhile = require("@s/services").WaitWhile

const VIAL = "CloudVial"

const function normalize(name: string): string
	return (string.gsub(string.lower(name), "%s", ""))
end

const function FindItem(): (string?, string?)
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

const function IsEnabled(): boolean
	return StateConfig.windshrine or StateConfig.vials_donate
end

const function get_donation(data: Types.ClientStatCache): (string?, string?, number)
	if StateConfig.vials_donate then
		const vials = data.Eggs[VIAL] or 0
		if vials >= StateConfig.vials_min then
			return VIAL, if vials == 1 then "Cloud Vial" else "Cloud Vials", vials
		end
	end

	if StateConfig.windshrine then
		const item, display_name = FindItem()
		const amount = math.floor(StateConfig.windshrine_amount)
		if item and amount >= 1 and (data.Eggs[item] or 0) >= amount then
			return item, display_name, amount
		end
	end

	return nil, nil, 0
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

	return if get_donation(data) then 0 else 30
end

const function Donate(): boolean
	const item, display_name, amount = get_donation(Remotes.Cache())
	if not item then
		return false
	end

	const console = assert(State.Console)
	console.Status(nil, "Donating", amount, display_name, "to Wind Shrine")
	Remotes.Event.WindShrineDonation(item, amount)
	Remotes.Event.WindShrineTrigger()

	return WaitWhile(function()
		return not Context.Cancelled and time_left(Remotes.Cache()) <= 0
	end, 5) and not Context.Cancelled
end

const function CheckFavour()
	const shrine = Remotes.Cache().WindShrine
	const notify = assert(State.Notify)
	notify("Wind Shrine", `Favour: {FormatNum(if shrine then shrine.WindyFavor or 0 else 0)}`)
end

return {
	FindItem = FindItem,
	IsEnabled = IsEnabled,
	GetCooldown = GetCooldown,
	Donate = Donate,
	CheckFavour = CheckFavour,
}
