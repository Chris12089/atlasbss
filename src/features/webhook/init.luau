const Types = require("@s/types")
const State = require("@s/state")
const StateConfig = require("@s/core/config").State

const Player = require("@s/services").LocalPlayer
const Remotes = require("@s/remotes")

const Format = require("@s/utils/format")
const FormatNum = Format.FormatNum
const FormatTime = Format.FormatTime

const Emojis = require("@s/utils/constants/webhook_emojis")
const Nectars = require("@s/utils/constants/planters/nectars")

const Webhook = require("@s/integrations/webhook")
const GetHoneyImage = require("@s/integrations/websocket").GetHoneyImage

const Session = require("@s/features/session").State
const GetItemsText = require("@s/features/webhook/items")

const FindField = require("@s/movement/field").Find
const Planters = require("@s/features/planters")
const GetPlanterName = require("@s/features/planters/harvest").GetName
const GetPlanterTimer = require("@s/features/planters/timer").GetTimer

-- discord limit is 4096
const MAX_ITEMS_EMBED = 3800
-- discord limit is 1024
const MAX_ITEMS_FIELD = 1000

const function get_nectars(): string?
	const lines: { string } = {}

	for _, nectar in Nectars do
		const hours = Planters.GetNectarHours(nectar)
		if hours > 0 then
			table.insert(lines, `{Emojis.Nectars[nectar] or nectar} {FormatTime(hours * 3600)}`)
		end
	end

	return if #lines > 0 then table.concat(lines, "\n") else nil
end

const function get_planters(): string?
	const lines: { string } = {}

	for _, planter in Remotes.GetPlanters() do
		-- stylua: ignore start
		const field = FindField(planter.Pos)
		if not field then continue end
		-- stylua: ignore end

		const nectar = if StateConfig.planters_method == "Nectar" then Planters.GetNectar(field) else nil
		const nectar_text = if nectar then Emojis.Nectars[nectar] or "" else ""

		const name = GetPlanterName(planter)
		const planter_text = Emojis.Planters[name] or ` {name}`

		const field_text = Emojis.Fields[field] or `{field} `
		table.insert(lines, `{field_text}{nectar_text}{planter_text} {GetPlanterTimer(planter)}`)
	end

	return if #lines > 0 then table.concat(lines, "\n") else nil
end

const function get_balloon_label(body: Instance, name: string): string?
	const bar = body:FindFirstChild(name, true)
	const label = if bar then bar:FindFirstChild("TextLabel") else nil
	return if label and label:IsA("TextLabel") then label.Text else nil
end

const function get_balloon_stats(): (number, number?)
	const spawn_x = Player.SpawnPos.Value.Position.X

	for _, instance in workspace.Balloons.HiveBalloons:GetChildren() do
		const root = instance:FindFirstChild("BalloonRoot")
		const body = instance:FindFirstChild("BalloonBody")

		if root and body and root:IsA("BasePart") and math.abs(root.Position.X - spawn_x) < 1 then
			const pollen_text = string.gsub(get_balloon_label(body, "Bar") or "", ",", "")
			const blessing_text = string.match(get_balloon_label(body, "BlessingBar") or "", "%d+")
			return tonumber(pollen_text) or 0, if blessing_text then tonumber(blessing_text) else nil
		end
	end

	return 0, nil
end

const function get_balloon(): string?
	const lines: { string } = {}
	const pollen, balloon_blessing = get_balloon_stats()

	if pollen > 0 then
		const suffix = if balloon_blessing then ` (x{balloon_blessing})` else ""
		table.insert(lines, `Balloon Pollen: {FormatNum(pollen)}{suffix}`)
	end

	const start, blessing = Remotes.GetBuffInfo("Balloon Blessing")
	if blessing then
		const time_left = if start then math.max(3600 - (workspace:GetServerTimeNow() - start), 0) else nil
		const suffix = if time_left then ` ({FormatTime(time_left)})` else ""
		table.insert(lines, `Balloon Blessing: x{blessing + 1}{suffix}`)
	end

	return if #lines > 0 then table.concat(lines, "\n") else nil
end

const function get_drives(): string?
	const misc = Remotes.Cache().MiscInfo
	const drives = if misc then misc.DBDrives else nil

	if not drives then
		return nil
	end

	const lines: { string } = {}
	for i, emoji in Emojis.Drives do
		table.insert(lines, `{emoji} x{math.min(drives.Counts[i] or 0, 500)}`)
	end

	return table.concat(lines, "\n")
end

const function is_fighting(name: string): boolean
	--todo after adding main tasks
	return false
end

const function get_snail(): string?
	if StateConfig.webhook_snail_fighting and not is_fighting("Stump Snail") then
		return nil
	end

	const hps = Remotes.Cache().MonsterHPs
	const hp = if hps then hps["Stump Snail"] else nil
	return if hp then FormatNum(hp) else nil
end

const function get_commando_level(): number
	local kills = Remotes.Cache().Totals.Kills["Commando Chick"] or 0
	if kills < 2 then
		return 3
	end

	local level = 3
	local needed = 1

	while kills >= needed do
		kills -= needed
		level += 1
		needed += 0.75
	end

	return math.min(level, 25)
end

const function get_commando(): string?
	if StateConfig.webhook_commando_fighting and not is_fighting("Commando Chick") then
		return nil
	end

	const hps = Remotes.Cache().MonsterHPs
	const hp = if hps then hps["Commando Chick"] else nil
	const health = if hp then `\nHealth: {FormatNum(hp)}` else ""
	return `Level: {get_commando_level()}{health}`
end

const function get_dapper_shop(): string?
	const lines: { string } = {}

	for i = 1, 6 do
		const offer = Remotes.CyclingShop[`Dapper Bundle {i}` :: Types.CyclingShopName]
		if not offer then
			continue
		end

		if i == 1 then
			table.insert(lines, `Resets <t:{math.floor(offer.NextUpdate)}:R>`)
		end

		const emoji = Emojis.Beequips[offer.DisplayName]
		const potential = math.round(offer.Packs[1].Quality * 50) / 10
		table.insert(lines, `{if emoji then `{emoji} ` else ""}{offer.DisplayName} - {potential} potential`)
	end

	return if #lines > 0 then table.concat(lines, "\n") else nil
end

const function split_text(text: string, limit: number): { string }
	const chunks: { string } = {}
	local current: string?

	for _, line in string.split(text, "\n") do
		if not current then
			current = line
		elseif #current + #line + 1 > limit then
			table.insert(chunks, current)
			current = line
		else
			current = `{current}\n{line}`
		end
	end

	if current then
		table.insert(chunks, current)
	end
	return chunks
end

return function(test: boolean?)
	if not State.Active or StateConfig.webhook_url == "" or not test and not Webhook.CanSend() then
		return
	end

	const elapsed = math.max(os.clock() - Session.Start, 1)
	const fields: { Types.WebhookField } = {}

	const function add_field(name: string, value: string?)
		if value then
			table.insert(fields, { name = name, value = value, inline = true })
		end
	end

	add_field("Honey Per Hour:", FormatNum(Session.Honey / elapsed * 3600))
	add_field("Session Honey:", FormatNum(Session.Honey))
	add_field("Uptime:", FormatTime(elapsed))

	add_field("Nectars:", if StateConfig.webhook_nectars then get_nectars() else nil)
	add_field("Planters:", if StateConfig.webhook_planters then get_planters() else nil)
	add_field("Balloon:", if StateConfig.webhook_balloon then get_balloon() else nil)
	add_field("Drives:", if StateConfig.webhook_drives then get_drives() else nil)
	add_field("Stump Snail:", if StateConfig.webhook_snail then get_snail() else nil)
	add_field("Commando Chick:", if StateConfig.webhook_commando then get_commando() else nil)
	add_field("Dapper Shop:", if StateConfig.webhook_dappershop then get_dapper_shop() else nil)

	if #fields == 5 or #fields == 8 then
		add_field(utf8.char(8203), utf8.char(8203))
	end

	const items = if StateConfig.webhook_items then GetItemsText() else nil
	const items_fit = items ~= nil and #items <= MAX_ITEMS_FIELD

	if items and items_fit then
		table.insert(fields, {
			name = "Items:",
			value = `\`\`\`{items}\`\`\``,
			inline = false,
		})
	end

	const title = if test then "Webhook Test" else "Honey Update"
	const embed = Webhook.CreateEmbed(`{title} - {identifyexecutor()}`)
	embed.fields = fields

	const core_stats = Player.CoreStats
	const meters = Player.PlayerGui.ScreenGui.MeterHUD

	const image = GetHoneyImage({
		honey = math.floor(core_stats.Honey.Value),
		pollen = math.floor(core_stats.Pollen.Value),
		backpack = math.floor(core_stats.Capacity.Value),
		honeypersec = meters.HoneyMeter.Bar.PerSecLabel.Text,
		pollenpersec = meters.PollenMeter.Bar.PerSecLabel.Text,
	})

	local sent = false
	if image then
		embed.image = { url = "attachment://image.png" }
		sent = Webhook.Post({ embed }, image)
		embed.image = nil
	end

	if not sent and not Webhook.Post({ embed }) then
		return
	end

	if items and not items_fit then
		for _, chunk in split_text(items, MAX_ITEMS_EMBED) do
			Webhook.SendEmbed("Items", `\`\`\`{chunk}\`\`\``)
		end
	end
end
