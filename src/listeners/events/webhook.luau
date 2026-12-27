const Types = require("@s/types")
const Config = require("@s/core/config")
const Listeners = require("@s/core/listeners")
const Webhook = require("@s/integrations/webhook")
const Remotes = require("@s/remotes")
const Planters = require("@s/features/planters")
const BalloonPollen = require("@s/features/balloon_pollen")
const Field = require("@s/movement/field")
const Services = require("@s/services")

const Events = Remotes.Events
const nectar_times: { [string]: number? } = {}
const planter_names: { [number | string]: string? } = {}
const balloons: { [Instance]: { Amount: number, At: number, Reported: number }? } = {}
local hive_balloon: { Amount: number, At: number }? = nil
local explicit_balloon: { Amount: number, At: number }? = nil
local inferred_balloon: { Amount: number, At: number }? = nil
type BalloonConnections = {
	Added: RBXScriptConnection?,
	Text: RBXScriptConnection?,
	Owner: RBXScriptConnection?,
	Label: TextLabel?,
}
const balloon_connections: { [Instance]: BalloonConnections? } = {}
local recent_field: { Amount: number, At: number, Reported: number }? = nil
local last_hive_check = 0

const function string_value(value: unknown): string?
	if type(value) == "string" and value ~= "" then
		return value
	end
	if type(value) == "table" then
		return string_value((value :: { [number]: any })[1])
	end
	return nil
end

const function number_value(value: unknown): number?
	return if type(value) == "number" and value == value and value > 0 and value < math.huge then value else nil
end

const function source(pack: { [string]: any }): string?
	return string_value(pack.VisibleSource or pack.V or pack.Source or pack.S or pack.Sources)
end

const function dapper(value: string?): boolean
	if not value then
		return false
	end
	const key = string.gsub(string.lower(value), "[^%w]", "")
	return key == "dappershop" or key == "dapperbearshop"
end

const function balloon(pack: { [string]: any }, origin: string?): boolean
	if origin and string.find(string.lower(origin), "balloon", 1, true) then
		return true
	end
	const tag = string_value(pack.Tag or pack.g)
	if tag and string.lower(tag) == "balloon" then
		return true
	end
	const tags = pack.Tags or pack.t
	if type(tags) == "table" then
		for _, value in tags do
			if type(value) == "string" and string.lower(value) == "balloon" then
				return true
			end
		end
	end
	return false
end

const function item_name(category: string, pack: { [string]: any }): string?
	const raw = pack.Type or pack.T
	local name = string_value(raw)
	if category == "Sticker" then
		local definition = nil
		local file = pack.File or pack.LastGivenFile
		if not file and type(pack.Files) == "table" then
			file = (pack.Files :: { [number]: any })[1]
		end
		if type(file) == "table" then
			const raw_type = file.TypeID
			if type(raw_type) == "number" or type(raw_type) == "string" then
				definition = Remotes.GetStickerTypeByID(raw_type)
			else
				const ok, sticker = pcall(Remotes.StickerFile.FromData, table.clone(file))
				if ok and sticker and type(sticker.TypeID) == "number" then
					definition = Remotes.GetStickerTypeByID(sticker.TypeID)
				end
			end
		end
		if not definition and (type(pack.TypeID) == "number" or type(pack.TypeID) == "string") then
			definition = Remotes.GetStickerTypeByID(pack.TypeID)
		end
		if not definition and name then
			definition = Remotes.StickerTypes[name :: Types.StickerName]
		end
		if definition then
			const cosmetic = definition.CosmeticType or "Sticker"
			const title = definition.Name or name
			if not title then
				return nil
			end
			return if cosmetic == "Sticker" then title .. " Sticker" else title
		end
	elseif category == "Beequip" then
		const file = pack.File
		if type(file) == "table" and type(file.T) == "string" then
			name = file.T
		end
		if name then
			const definition = Remotes.GetBeequipType(name)
			if definition and definition.DisplayName then
				return definition.DisplayName
			end
		end
	elseif category == "Eggs" and name then
		const definition = Remotes.GetEggType(name)
		if definition then
			return definition.Title or definition.DisplayName or name
		end
	end
	return name
end

const function record_balloon(amount: number, origin: string, infer: boolean?)
	if not Config.State.webhook then
		return
	end
	const now = os.clock()
	if infer then
		if explicit_balloon and BalloonPollen.Same(amount, explicit_balloon.Amount, now, explicit_balloon.At) then
			return
		end
		inferred_balloon = { Amount = amount, At = now }
	else
		explicit_balloon = { Amount = amount, At = now }
		if inferred_balloon and BalloonPollen.Same(amount, inferred_balloon.Amount, now, inferred_balloon.At) then
			return
		end
	end
	Webhook.Record("balloon", `+{amount} Pollen (from {origin})`)
	Webhook.Stat("Balloon Pollen", amount)
end

const function observe_balloon(instance: Instance, label: Instance)
	const current = BalloonPollen.Parse((label :: TextLabel).Text)
	if not current then
		return
	end
	const previous = balloons[instance]
	local reported = if previous then previous.Reported else 0
	if previous and current > previous.Amount then
		const amount = current - previous.Amount
		if Config.State.webhook then
			reported += amount
		end
		record_balloon(amount, "Field Balloon", true)
	end
	balloons[instance] = { Amount = current, At = os.clock(), Reported = reported }
end

const function field_label(instance: Instance): TextLabel?
	const body = instance:FindFirstChild("BalloonBody")
	const attach = if body then body:FindFirstChild("GuiAttach") else nil
	const gui = if attach then attach:FindFirstChild("Gui") else nil
	const bar = if gui then gui:FindFirstChild("Bar") else nil
	const label = if bar then bar:FindFirstChild("TextLabel") else nil
	return if label and label:IsA("TextLabel") then label else nil
end

const function field_balloon(instance: Instance)
	local connections: BalloonConnections? = balloon_connections[instance]
	if not connections then
		const created: BalloonConnections = { Added = nil, Text = nil, Owner = nil, Label = nil }
		balloon_connections[instance] = created
		created.Added = instance.DescendantAdded:Connect(function()
			field_balloon(instance)
		end)
		connections = created
	end
	if not connections then
		return
	end
	const owner = instance:FindFirstChild("PlayerName")
	if not owner or not owner:IsA("StringValue") then
		return
	end
	if not connections.Owner then
		connections.Owner = owner:GetPropertyChangedSignal("Value"):Connect(function()
			field_balloon(instance)
		end)
	end
	if owner.Value ~= Services.LocalPlayer.Name then
		return
	end
	const label = field_label(instance)
	if not label or connections.Label == label then
		return
	end
	if connections.Text then
		connections.Text:Disconnect()
	end
	connections.Label = label
	connections.Text = label:GetPropertyChangedSignal("Text"):Connect(function()
		observe_balloon(instance, label)
	end)
	observe_balloon(instance, label)
end

const function remove_field_balloon(instance: Instance)
	const connections = balloon_connections[instance]
	if connections then
		if connections.Added then
			connections.Added:Disconnect()
		end
		if connections.Text then
			connections.Text:Disconnect()
		end
		if connections.Owner then
			connections.Owner:Disconnect()
		end
		balloon_connections[instance] = nil
	end
	const previous = balloons[instance]
	if previous then
		if previous.Reported > 0 then
			recent_field = { Amount = previous.Amount, At = os.clock(), Reported = previous.Reported }
		end
		balloons[instance] = nil
	end
end

const function observe_hive()
	if type(Remotes.Cache) ~= "function" then
		return
	end
	const ok, cache = pcall(Remotes.Cache)
	if not ok or type(cache) ~= "table" then
		return
	end
	const data = cache.HiveBalloon
	if not data then
		hive_balloon = nil
		return
	end
	const pollen = BalloonPollen.Hive(data.Pollen, data.PollenReached)
	if not pollen then
		return
	end
	const previous = hive_balloon
	hive_balloon = { Amount = pollen, At = os.clock() }
	if previous and pollen > previous.Amount then
		const amount = pollen - previous.Amount
		if recent_field and BalloonPollen.Same(amount, recent_field.Reported, os.clock(), recent_field.At, 120) then
			return
		end
		if recent_field and BalloonPollen.Same(amount, recent_field.Amount, os.clock(), recent_field.At, 120) then
			const unseen = amount - recent_field.Reported
			if unseen > 0 then
				record_balloon(unseen, "Hive Balloon", true)
			end
			return
		end
		record_balloon(amount, "Hive Balloon", true)
	end
end

const function item(action: string, pack: { [string]: any }?)
	if not Config.State.webhook or action ~= "Give" or type(pack) ~= "table" then
		return
	end
	const category = string_value(pack.Category or pack.C)
	if not category then
		return
	end
	const origin = source(pack)
	if category == "Pollen" then
		if balloon(pack, origin) then
			const amount =
				number_value(pack.Amount or pack.A or pack.VisibleAmount or pack.v or pack.RawAmount or pack.R)
			if amount then
				record_balloon(amount, origin or "Balloon")
			end
		end
		return
	end
	if category == "Honey" then
		return
	end
	const name = item_name(category, pack)
	if not name then
		return
	end
	local amount = number_value(pack.Amount or pack.A) or 1
	if category == "Beequip" then
		amount = 1
	end
	const message = `+{amount} {name}{if origin then " (from " .. origin .. ")" else ""}`
	if dapper(origin) then
		Webhook.Record("dappershop", message)
	end
	if category == "Sticker" then
		Webhook.Record("stickers", message)
	elseif category == "Beequip" then
		Webhook.Record("beequips", message)
	elseif category == "Eggs" and (name:find("Drive", 1, true) ~= nil) then
		Webhook.Record("drives", message)
	else
		Webhook.Record("items", message)
	end
end

const function quest(action: string, names: { string }?)
	if not Config.State.webhook or action ~= "Complete" or type(names) ~= "table" then
		return
	end
	for _, name in names do
		if type(name) ~= "string" then
			continue
		end
		const data = Remotes.QuestData[name]
		local title = if data then data.DisplayName else nil
		if type(title) == "function" then
			const ok, value =
				pcall(Remotes.SecureCall, title, Services.ReplicatedStorage.Gui.QuestMenu, Remotes.Cache(), true)
			title = if ok then value else nil
		end
		Webhook.Record("quest", `Completed: {if type(title) == "string" then title else name}`)
	end
end

const function buff(action: string, name: string?, _start: number?, duration: number?)
	if not Config.State.webhook or (action ~= "Apply" and action ~= "Continue") or type(name) ~= "string" then
		return
	end
	if not name:match(" Nectar$") then
		return
	end
	const now = os.clock()
	const last = nectar_times[name]
	if last and now - last < 60 then
		return
	end
	nectar_times[name] = now
	const minutes = number_value(duration)
	Webhook.Record("nectars", `{name}{if minutes then " (" .. math.floor(minutes / 60) .. " min)" else ""}`)
end

const function planter(id: number | string?, tokens: { any }?)
	if not Config.State.webhook or id == nil then
		return
	end
	local name = planter_names[id]
	for _, data in Remotes.GetPlanters() do
		if data.ActorID == id then
			if data.IsMine == false then
				return
			end
			name = Planters.DisplayName(data.Type) or data.Type
			break
		end
	end
	if not name then
		return
	end
	planter_names[id] = nil
	Webhook.Record(
		"planters",
		`Harvested: {name}{if type(tokens) == "table" then " (" .. #tokens .. " tokens)" else ""}`
	)
	Webhook.Stat("Planters Harvested")
end

const function load(
	id: number | string?,
	owner: Player?,
	position: Vector3?,
	kind: string?,
	growth: number?,
	_degradation: number?,
	_glitter: boolean?,
	_puffshroom: boolean?,
	placed: boolean?
)
	if id == nil or owner ~= Services.LocalPlayer or not kind then
		if id ~= nil and owner ~= Services.LocalPlayer then
			planter_names[id] = nil
		end
		return
	end
	const name = Planters.DisplayName(kind) or kind
	planter_names[id] = name
	if not Config.State.webhook or placed == false or placed == nil and type(growth) == "number" and growth > 0.05 then
		return
	end
	const field = if position then Field.Find(position) else nil
	Webhook.Record("planters", `Planted: {name}{if field then " in " .. field else ""}`)
end

Listeners.Add("webhook_items", Events.ServerItemPackEvent.OnClientEvent:Connect(item))
Listeners.Add("webhook_quests", Events.ServerQuestEvent.OnClientEvent:Connect(quest))
Listeners.Add("webhook_nectars", Events.ServerBuffEvent.OnClientEvent:Connect(buff))
Listeners.Add("webhook_planter_finish", Events.PlanterModelCollectFinish.OnClientEvent:Connect(planter))
Listeners.Add("webhook_planter_load", Events.PlanterModelLoad.OnClientEvent:Connect(load))

const balloons_folder = if workspace then workspace:FindFirstChild("Balloons") else nil
const field_folder = if balloons_folder then balloons_folder:FindFirstChild("FieldBalloons") else nil
if field_folder then
	Listeners.Add("webhook_balloon_added", field_folder.ChildAdded:Connect(field_balloon))
	Listeners.Add("webhook_balloon_removed", field_folder.ChildRemoved:Connect(remove_field_balloon))
	for _, instance in field_folder:GetChildren() do
		field_balloon(instance)
	end
end
if Services.RunService then
	const heartbeat = Services.RunService.Heartbeat:Connect(function()
		const now = os.clock()
		if now - last_hive_check >= 1 then
			last_hive_check = now
			observe_hive()
		end
	end)
	Listeners.Add("webhook_hive_balloon", heartbeat)
end
last_hive_check = os.clock()
observe_hive()

return true
