const Types = require("@s/types")
const Listeners = require("@s/core/listeners")
const StateConfig = require("@s/core/config").State
const Webhook = require("@s/integrations/webhook")

const Remotes = require("@s/remotes")
const Events = Remotes.Events
const BeequipTypes = Remotes.BeequipTypes
const StickerModule = Remotes.StickerModule

const SecureCall = Remotes.SecureCall
const Mask = require("@s/services").ReplicatedStorage.Stickers.StickerTypes

--the sticker type id is the lowest 13 bits of the first number in a sticker file
const STICKER_ID_RANGE = 2 ^ 13

const MERGE_DELAY = 1
const pending: { [string]: { string }? } = {}

type ItemPack = {
	Category: string?,
	C: string?,

	Amount: number?,
	File: unknown,
	--sent instead of File when multiple stickers are given at once
	LastGivenFile: unknown,
}

const function get_beequip(pack: ItemPack): string?
	const file = pack.File :: Types.BeequipFile?
	if not file then
		return nil
	end

	const potential = math.round(file.Q * 50) / 10
	return `{BeequipTypes[file.T].DisplayName} - {potential} potential`
end

const function get_sticker(pack: ItemPack): string?
	const file = (pack.File or pack.LastGivenFile) :: { number }?
	if not file then
		return nil
	end

	const sticker = SecureCall(StickerModule.GetByID, Mask, file[1] % STICKER_ID_RANGE) :: Types.Sticker?
	return if sticker then `+{pack.Amount or 1} {SecureCall(StickerModule.DisplayName, Mask, sticker.Name)}` else nil
end

const function queue(category: string, text: string)
	const list = pending[category]
	if list then
		table.insert(list, text)
		return
	end

	const new = { text }
	pending[category] = new

	task.delay(MERGE_DELAY, function()
		pending[category] = nil
		const title = `Collected {category}{if #new > 1 then "s" else ""}`
		Webhook.SendEmbed(title, `{table.concat(new, "\n")}\nTimestamp: <t:{os.time()}:R>`)
	end)
end

const function on_event(action: string, pack: ItemPack)
	if action ~= "Give" or not Webhook.CanSend() then
		return
	end

	const category = pack.Category or pack.C
	local text

	if category == "Beequip" and StateConfig.webhook_beequips then
		text = get_beequip(pack)
	elseif category == "Sticker" and StateConfig.webhook_stickers then
		text = get_sticker(pack)
	end

	if category and text then
		queue(category, text)
	end
end

return function()
	const enabled = StateConfig.webhook and (StateConfig.webhook_beequips or StateConfig.webhook_stickers)

	if not enabled then
		Listeners.Disconnect("item_packs")
	elseif not Listeners.Get("item_packs") then
		Listeners.Add("item_packs", Events.ServerItemPackEvent.OnClientEvent:Connect(on_event))
	end
end
