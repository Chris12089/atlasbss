const Types = require("@s/types")
const Config = require("@s/core/config")
const Remotes = require("@s/remotes")

const function file(raw: { number } | Types.StickerFile): Types.StickerFile
	const existing = (raw :: any).GetTypeName
	return if type(existing) == "function"
		then raw :: Types.StickerFile
		else Remotes.StickerFile.FromData(raw :: { number })
end

const function definition(sticker: Types.StickerFile): Types.Sticker?
	const name = sticker:GetTypeName()
	return if name then Remotes.StickerTypes[name :: Types.StickerName] else nil
end

const function StackChoice(data: Types.ClientStatCache): (Types.StickerFile | "Tickets")?
	if not Remotes.StickerStack.IsOffCooldown(data) or Remotes.StickerStackMachine.IsAnimating() then
		return nil
	end
	const selected = Config.State.stacker_stickers
	if type(selected) == "table" then
		for _, sticker in Remotes.StickerStack.GetDonatableStickerFiles(data) do
			const name = sticker:GetTypeName()
			const def = if name then definition(sticker) else nil
			if
				name
				and selected[name]
				and def
				and def.CosmeticType == "Sticker"
				and def.StackBuffDesc
				and not sticker:IsPlaced()
			then
				return sticker
			end
		end
	end
	if Config.State.stacker_tickets and (data.Eggs.Ticket or 0) >= 25 then
		return "Tickets"
	end
	return nil
end

const function DiscardChoice(data: Types.ClientStatCache): Types.StickerFile?
	const selected = Config.State.discard_stickers
	if type(selected) ~= "table" then
		return nil
	end
	for _, raw in data.Stickers.Book do
		const sticker = file(raw)
		const name = sticker:GetTypeName()
		const def = if name then definition(sticker) else nil
		if name and selected[name] and def and def.CosmeticType == "Sticker" and not sticker:IsPlaced() then
			return sticker
		end
	end
	return nil
end

return {
	StackChoice = StackChoice,
	DiscardChoice = DiscardChoice,
}
