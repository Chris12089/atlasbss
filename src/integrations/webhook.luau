const State = require("@s/state")
const Services = require("@s/services")
const HttpService = Services.HttpService

const Config = require("@s/core/config")
const StateConfig = Config.State

const Integrations = require("@s/integrations")
const HttpRequest = Integrations.Req
const GetUrl = Integrations.GetUrl

const Remotes = require("@s/remotes")
const Cache = Remotes.Cache

const Session = require("@s/listeners/state/session")
const GetPlanterName = require("@s/features/planters/harvest").GetName
const PlanterTypes = Remotes.PlanterTypes
const Nectars = require("@s/utils/constants/planters/nectars")
const NectarFields = require("@s/utils/constants/planters/nectar_fields")
const Field = require("@s/movement/field")

const format = require("@s/utils/format")
const FormatNum = format.FormatNum
const FormatTime = format.FormatTime
const FormatDuration = format.FormatDuration

type Field = { name: string, value: string, inline: boolean? }

const FIELD_LIMIT = 1024
const DRIVES = { "RedDrive", "BlueDrive", "WhiteDrive", "GlitchedDrive" }
const BALLOON_EMOJI = "<:BalloonAura:1588108353840619570>" -- change this to ur emoji, i just added mine to test it
const NECTAR_EMOJIS = {
	Comforting = "<:Comforting:1281650571295719465>",
	Motivating = "<:Motivating:1281650572386107473>",
	Satisfying = "<:Satisfying:1281650573606781039>",
	Refreshing = "<:Refreshing:1281650568460242985>",
	Invigorating = "<:Invigorating:1281650569735442462>",
}
const PLANTER_EMOJIS = {
	["Paper Planter"] = "<:Paper:1304867679072555012>",
	["Ticket Planter"] = "<:Ticket:1277726200524963996>",
	["Sticker Planter"] = "<:Sticker:1277726199069540353>",
	["Festive Planter"] = "<:Festive:1301689282469171272>",
	["Plastic Planter"] = "<:Plastic:1276233244626522176>",
	["Candy Planter"] = "<:Candy:1276233242848133203>",
	["Red Clay Planter"] = "<:RedClay:1276233241229131927>",
	["Blue Clay Planter"] = "<:BlueClay:1276233239769387090>",
	["Tacky Planter"] = "<:Tacky:1276233237815103518>",
	["Pesticide Planter"] = "<:Pesticide:1276233235676008500>",
	["Petal Planter"] = "<:Petal:1276233230927794216>",
	["Heat-Treated Planter"] = "<:HeatTreated:1276233234224517282>",
	Hydroponic = "<:Hydroponic:1276233232794255463>",
	["The Planter Of Plenty"] = "<:ThePlanterOfPlenty:1276233229178896386>",
}
const DRIVE_EMOJIS = {
	RedDrive = "<:RedDrive:1324186975573508126>",
	WhiteDrive = "<:WhiteDrive:1324187006598905876>",
	BlueDrive = "<:BlueDrive:1324186900382351421>",
	GlitchedDrive = "<:GlitchedDrive:1324186946313912381>",
}
const FIELD_EMOJIS = {
	["Bamboo Field"] = "<:Bamboo:1291117918691528704>",
	["Blue Flower Field"] = "<:BlueFlower:1291117953722486835>",
	["Cactus Field"] = "<:Cactus:1291117876631175221>",
	["Clover Field"] = "<:Clover:1291117828887285902>",
	["Coconut Field"] = "<:Coconut:1291117831596806296>",
	["Dandelion Field"] = "<:Dandelion:1291117956574478336>",
	["Mountain Top Field"] = "<:MountainTop:1291117830389108768>",
	["Mushroom Field"] = "<:Mushroom:1291117955387494400>",
	["Pepper Patch"] = "<:PepperPatch:1291117871178715318>",
	["Pine Tree Forest"] = "<:PineTreeForest:1291117872419962981>",
	["Pineapple Patch"] = "<:Pineapple:1291117915721957437>",
	["Pumpkin Patch"] = "<:PumpkinPatch:1291117875117031467>",
	["Rose Field"] = "<:Rose:1291117873724522546>",
	["Spider Field"] = "<:Spider:1291117919920722083>",
	["Strawberry Field"] = "<:Strawberry:1291117952434966580>",
	["Stump Field"] = "<:Stump:1291117917261266985>",
	["Sunflower Field"] = "<:Sunflower:1291117957660807300>",
}
const BEEQUIP_EMOJIS = {
	["Autumn Sunhat"] = "<:AutumnSunhat:1348657007359561768>",
	Bandage = "<:Bandage:1348657008995471523>",
	["Bang Snap"] = "<:BangSnap:1348657010756816966>",
	["Bead Lizard"] = "<:BeadLizard:1348657012212502528>",
	Beret = "<:Beret:1348657013613396048>",
	["Bottle Cap"] = "<:BottleCap:1348657048434249818>",
	["Camo Bandana"] = "<:CamoBandana:1348657049910906920>",
	["Camphor Lip Balm"] = "<:CamphorLipBalm:1348657051542224916>",
	["Candy Ring"] = "<:CandyRing:1348657052917960756>",
	["Charm Bracelet"] = "<:CharmBracelet:1348657054402875523>",
	["Demon Talisman"] = "<:DemonTalisman:1348657121482248282>",
	Kazoo = "<:Kazoo:1348657122895859734>",
	Paperclip = "<:Paperclip:1348657124795875388>",
	["Pink Eraser"] = "<:PinkEraser:1348657127152943195>",
	["Rose Headband"] = "<:RoseHeadband:1348657128839188511>",
	["Smiley Sticker"] = "<:SmileySticker:1348657156324593728>",
	Sweatband = "<:Sweatband:1349055477534691420>",
	Thimble = "<:Thimble:1348657158639583352>",
	Thumbtack = "<:Thumbtack:1348657159835222037>",
	Whistle = "<:Whistle:1348657161697497200>",
}
const TREAT_NAMES = {
	Treat = true,
	["Sunflower Seed"] = true,
	Strawberry = true,
	Pineapple = true,
	Blueberry = true,
	Bitterberry = true,
	Neonberry = true,
	["Moon Charm"] = true,
}
const RARE_NAMES = {
	["Gingerbread Bear"] = true,
	["Tropical Drink"] = true,
	["Marshmallow Bee"] = true,
	["Super Smoothie"] = true,
	["Purple Potion"] = true,
	["Loaded Dice"] = true,
	["Blue Extract"] = true,
	["Red Extract"] = true,
	["Atomic Treat"] = true,
	["Star Treat"] = true,
	["Magic Bean"] = true,
	Enzymes = true,
	Glitter = true,
	Glue = true,
	Oil = true,
}

const function executor_name(): string
	const identify = identifyexecutor
	if type(identify) ~= "function" then
		return "Unknown executor"
	end

	const ok, name = pcall(identify)
	return if ok and type(name) == "string" and name ~= "" then name else "Unknown executor"
end

local item_last: { [string]: number } = {}
local earned_items: { [string]: number } = {}

for id, amount in Cache().Eggs do
	item_last[id] = amount or 0
end

const function ObserveSession(): ()
	const eggs = Cache().Eggs
	for id, value in eggs do
		const amount = value or 0
		const previous = item_last[id]
		if previous ~= nil and amount > previous then
			earned_items[id] = (earned_items[id] or 0) + amount - previous
		end
		item_last[id] = amount
	end

	for id, previous in item_last do
		if eggs[id] == nil then
			if previous > 0 then
				item_last[id] = 0
			end
		end
	end

end

const function item_name(id: string): string
	const data = (Remotes.EggTypes :: any)[id]
	return data and data.DisplayName or id
end

const function nectars(): string
	const lines = {}
	for _, nectar in Nectars do
		const tile = Remotes.GetBuffTile(`{nectar} Nectar`)
		if tile then
			const left = math.max(tile.TimerDur - (workspace:GetServerTimeNow() - tile.TimerStart), 0)
			if left > 0 then
				table.insert(lines, `{NECTAR_EMOJIS[nectar] or nectar} {FormatTime(left)}`)
			end
		end
	end
	return table.concat(lines, "\n")
end

const function planters(): string
	const lines = {}
	for _, planter in Remotes.GetPlanters() do
		const name = GetPlanterName(planter)
		const field = Field.Find(planter.Pos)
		const data = PlanterTypes[planter.Type]
		const time_left = if data then math.max((1 - planter.GrowthPercent) * data.MaxGrowth, 0) else 0
		if time_left <= 0 then
			continue
		end

		local nectar_emoji = ""
		if field then
			for nectar, fields in NectarFields do
				if fields and table.find(fields, field) then
					nectar_emoji = NECTAR_EMOJIS[nectar] or ""
					break
				end
			end
		end

		const field_emoji = if field then FIELD_EMOJIS[field] or "" else ""
		const planter_emoji = PLANTER_EMOJIS[name] or ""
		table.insert(lines, `{field_emoji}{nectar_emoji}{planter_emoji} {FormatTime(time_left)} left`)
	end
	return table.concat(lines, "\n")
end

const function balloon(): string
	const found, balloon = pcall(function()
		for _, balloon in workspace.Balloons.HiveBalloons:GetChildren() do
			if balloon.BalloonRoot.Position.X == Services.LocalPlayer.SpawnPos.Value.Position.X then
				return balloon
			end
		end
		return nil
	end)
	local pollen: number? = nil
	local hiveblessing: number? = nil
	if found and balloon then
		const pollen_ok, pollen_value = pcall(function()
			return tonumber((string.gsub(balloon.BalloonBody.GuiAttach.Gui.Bar.TextLabel.Text, ",", "")))
		end)
		const blessing_ok, blessing_value = pcall(function()
			return tonumber(string.match(balloon.BalloonBody.GuiAttach.Gui.BlessingBar.TextLabel.Text, "[xX](%d+)"))
		end)
		pollen = if pollen_ok then pollen_value else nil
		hiveblessing = if blessing_ok then blessing_value else nil
	end
	const time, blessing = Remotes.GetBuffInfo("Balloon Blessing")
	return `{if pollen
		then `{BALLOON_EMOJI} Pollen: {FormatNum(pollen)}{if hiveblessing then ` (x{hiveblessing})` else ""}`
		else ""}{if pollen and blessing then "\n" else ""}{if blessing
		then `{BALLOON_EMOJI} Blessing: x{blessing + 1}{if time
			then ` ({FormatTime(math.max(3600 - (workspace:GetServerTimeNow() - time), 0))})`
			else ""}`
		else ""}`
end

const function drives(): string
	const eggs = Cache().Eggs
	const lines = {}
	for _, id in DRIVES do
		const amount = eggs[id] or 0
		if amount > 0 then
			table.insert(lines, `{DRIVE_EMOJIS[id]} {item_name(id)}: {FormatNum(amount)}`)
		end
	end
	return table.concat(lines, "\n")
end

const function dapper_shop(): string
	const shop = Remotes.GetDapperShop()
	local slots: { { Index: number, Line: string } } = {}
	local resets_at: number? = nil
	for key, item in shop do
		const slot = tonumber(string.match(key, "%d+"))
		if slot and item and item.Packs and item.Packs[1] then
			if slot == 1 then
				resets_at = item.NextUpdate
			end
			const name = item.DisplayName
			const potential = math.round(item.Packs[1].Quality * 50) / 10
			local emoji = BEEQUIP_EMOJIS[name]
			table.insert(slots, {
				Index = slot,
				Line = `{if emoji then `{emoji} ` else ""}{name} - {potential} potential`,
			})
		end
	end

	if #slots == 0 then
		return ""
	end
	table.sort(slots, function(a, b)
		return a.Index < b.Index
	end)
	local lines = {}
	for _, offer in slots do
		table.insert(lines, offer.Line)
	end

	local reset_text = if resets_at then `Resets in <t:{math.floor(resets_at)}:R>\n` else ""
	return `{reset_text}{table.concat(lines, "\n")}`
end

const function items(): string
	local groups = { Eggs = {}, Treats = {}, Waxes = {}, Rares = {}, Others = {} }
	for id, amount in earned_items do
		if amount > 0 and not table.find(DRIVES, id) then
			const name = item_name(id)
			const group = if string.find(name, "Egg", 1, true) or string.find(name, "Royal Jelly", 1, true) then "Eggs"
				elseif TREAT_NAMES[name] then "Treats"
				elseif string.find(name, "Wax", 1, true) or string.find(name, "Turpentine", 1, true) then "Waxes"
				elseif RARE_NAMES[name] then "Rares"
				else "Others"
			table.insert(groups[group], `{name}: {FormatNum(amount)}`)
		end
	end

	local sections = {}
	for _, category in { "Eggs", "Treats", "Waxes", "Rares", "Others" } do
		const lines = groups[category]
		if #lines > 0 then
			table.sort(lines)
			table.insert(sections, `{category}:\n{table.concat(lines, "\n")}`)
		end
	end
	return table.concat(sections, "\n\n")
end

const sections: { { id: string, name: string, build: () -> string } } = {
	{ id = "webhook_nectars", name = "Nectars", build = nectars },
	{ id = "webhook_planters", name = "Planters:", build = planters },
	{ id = "webhook_balloon", name = "Balloon", build = balloon },
	{ id = "webhook_drives", name = "Digital Bee Drives", build = drives },
	{ id = "webhook_dappershop", name = "Dapper Shop:", build = dapper_shop },
	{ id = "webhook_items", name = "Items", build = items },
}

const function clip(text: string): string
	if #text <= FIELD_LIMIT then
		return text
	end

	-- cut at a line break so names are not split
	const head = string.sub(text, 1, FIELD_LIMIT - 4)
	return `{string.match(head, "^(.*)\n") or head}\n...`
end

const function build_fields(): { Field }
	const elapsed = os.clock() - Session.Start
	local fields: { Field } = {}
	if State.ConsoleStatus and State.ConsoleStatus ~= "" then
		const elapsed = if State.ConsoleStatusSince then os.clock() - State.ConsoleStatusSince else 0
		table.insert(fields, { name = "Status", value = clip(`{State.ConsoleStatus} for {FormatDuration(elapsed)}`), inline = false })
	end
	table.insert(
		fields,
		{ name = "Honey Per Hour", value = FormatNum(Session.Gain / math.max(elapsed, 1) * 3600), inline = true }
	)
	table.insert(fields, { name = "Session Honey", value = FormatNum(Session.Gain), inline = true })
	table.insert(fields, { name = "Uptime", value = FormatTime(elapsed), inline = true })

	for _, section in sections do
		if not Config.Values[section.id] then
			continue
		end

		const ok, value = pcall(section.build)
		if not ok then
			warn(`[Atlas webhook] {section.name} failed: {value}`)
			continue
		end
		if value ~= "" then
			const field_value = if section.id == "webhook_items" then `\`\`\`\n{clip(value)}\n\`\`\`` else clip(value)
			table.insert(fields, { name = section.name, value = field_value, inline = section.id ~= "webhook_items" })
		end
	end

	return fields
end

--- returns nil when the webhook may be sent, otherwise why not
const function Blocked(): string?
	if not StateConfig.webhook then
		return "Enable the webhook first"
	elseif StateConfig.webhook_url == "" then
		return "Add a webhook URL first"
	elseif not State.Active then
		return "Disconnected"
	end
	return nil
end

const function Send(test: boolean?): (boolean, string?)
	ObserveSession()
	const reason = Blocked()
	if reason then
		print(`[Atlas webhook] skipped: {reason}`)
		return false, reason
	end

	const ok, result = pcall(function(): number?
		const fields = build_fields()
		print(`[Atlas webhook] sending {if test then "test" else "stats"}, {#fields} fields`)

		const _, status = HttpRequest({
			Method = "POST",
			Url = StateConfig.webhook_url,
			Headers = { ["Content-Type"] = "application/json" },
			Body = HttpService:JSONEncode({
				username = "Atlas BSS",
				avatar_url = GetUrl("icon.png"),
				embeds = {
					{
						author = {
							name = `{if test then "Webhook Test" else "Honey Update"} - {executor_name()}`,
							icon_url = GetUrl("icon.png"),
						},
						fields = fields,
					},
				},
			}),
		}, "Failed to send webhook")

		return status
	end)

	if not ok then
		warn(`[Atlas webhook] error: {result}`)
		return false, tostring(result)
	end

	print(`[Atlas webhook] status: {result or "failed"}`)
	return result ~= nil, if result then nil else "Request failed, check the console"
end

const function send_alert(text: string, setting: string, title: string)
	if not Config.Values[setting] or Blocked() then
		return
	end

	HttpRequest({
		Method = "POST",
		Url = StateConfig.webhook_url,
		Headers = { ["Content-Type"] = "application/json" },
		Body = HttpService:JSONEncode({
			username = "Atlas BSS",
			avatar_url = GetUrl("icon.png"),
			embeds = {
				{
					author = { name = `{title} - {executor_name()}`, icon_url = GetUrl("icon.png") },
					description = text,
				},
			},
		}),
	}, "Failed to send sticker alert")
end

local seen_alerts = setmetatable({}, { __mode = "k" })
local alerts = Services.LocalPlayer.PlayerGui.ScreenGui:FindFirstChild("Alerts")
if alerts then
	alerts.ChildAdded:Connect(function(child: Instance)
		if seen_alerts[child] then
			return
		end
		seen_alerts[child] = true
		task.defer(function()
			task.wait(0.1)
			local parts = {}
			if child:IsA("TextLabel") and child.Text ~= "" then
				table.insert(parts, child.Text)
			end
			for _, object in child:GetDescendants() do
				if object:IsA("TextLabel") and object.Text ~= "" then
					table.insert(parts, object.Text)
				end
			end
			const text = table.concat(parts, "\n")
			if string.find(text, "Sticker", 1, true) and string.find(text, "+", 1, true) then
				send_alert(text, "webhook_stickers", "Collected Sticker")
			elseif string.find(string.lower(text), "beequip", 1, true) then
				send_alert(text, "webhook_beequips", "Collected Beequip")
			end
		end)
	end)
end

return {
	Blocked = Blocked,
	Send = Send,
	ObserveSession = ObserveSession,
}
