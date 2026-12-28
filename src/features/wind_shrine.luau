const State = require("@s/state")
const Context = State.Context
const StateConfig = require("@s/core/config").State

const Types = require("@s/types")
const Remotes = require("@s/remotes")
const FormatTime = require("@s/utils/format").FormatTime

const Services = require("@s/services")
const ShrineCooldown = Services.ReplicatedStorage:FindFirstChild("WindShrineCooldown")
const WaitWhile = Services.WaitWhile

local last_reply: string?

const function normalize(name: string): string
	return (string.gsub(string.lower(name), "%s", ""))
end

--- Accepts the name shown in game (Cloud Vial, Cloud Vials) or the internal name (CloudVial)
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

const function time_left(data: Types.ClientStatCache): number
	const last = data.SystemTimes.WindShrine
	const cooldown = if ShrineCooldown and ShrineCooldown:IsA("ValueBase") then (ShrineCooldown :: any).Value else 3600
	return if last then math.max(cooldown - (workspace:GetServerTimeNow() - last), 0) else 0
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

--- Only call this when `GetCooldown` is 0
const function Donate(): boolean
	const console = assert(State.Console)
	const item, display_name = FindItem()
	const amount = math.floor(StateConfig.windshrine_amount)

	console.Status(nil, "Donating", amount, display_name, "to Wind Shrine")
	const reply = Remotes.Event.WindShrineDonation(assert(item), amount)
	--the game sends this when the dialog closes
	Remotes.Event.WindShrineTrigger()

	const lines = {}
	for _, line in if type(reply) == "table" then reply else { reply } do
		if type(line) == "string" then
			table.insert(lines, line)
		end
	end

	if #lines > 0 then
		const text = table.concat(lines, " ")
		last_reply = text
		console.Log("Wind Shrine:", text)
	end

	return WaitWhile(function()
		return not Context.Cancelled and time_left(Remotes.Cache()) <= 0
	end, 5) and not Context.Cancelled
end

--- The game never sends the favour value, only the donation counts and what the shrine says
const function CheckFavour()
	const data = Remotes.Cache()
	const item, display_name = FindItem()
	const notify = assert(State.Notify)

	if not item then
		notify("Wind Shrine", `"{StateConfig.windshrine_item}" can't be donated`, { Type = "error" })
		return
	end

	const donated = if data.WindShrine then data.WindShrine.Donations[item] or 0 else 0
	const remaining = time_left(data)
	const next_donation = if remaining > 0 then `in {FormatTime(remaining)}` else "ready"
	const reply = last_reply or "Nothing yet, donate first"

	notify("Wind Shrine", `{display_name} donated: {donated}\nNext donation: {next_donation}\nLast reply: {reply}`)
end

return {
	FindItem = FindItem,
	GetCooldown = GetCooldown,
	Donate = Donate,
	CheckFavour = CheckFavour,
}
