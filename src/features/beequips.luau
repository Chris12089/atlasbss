const Types = require("@s/types")
const StateConfig = require("@s/core/config").Values
const Beequips = require("@s/utils/constants/beequips")

--the game sets this time when the player keeps an inbox item
const KEPT_TIME = 3900000000
const ID_COUNT = 4

const keys: { [string]: string? } = {}
for _, name in Beequips do
	keys[name] = "bqdel_" .. name:gsub(" ", "_"):lower()
end

--- Every beequip has its own IDs, nil if they are not complete
const function GetTag(ids: { number }?): string?
	if not ids then
		return nil
	end

	for i = 1, ID_COUNT do
		if type(ids[i]) ~= "number" then
			return nil
		end
	end
	return table.concat(ids, "_", 1, ID_COUNT)
end

--- Same rounding as the stars in the game's menu
const function GetStars(quality: number): number
	return math.floor(quality / 0.2 + 0.5)
end

--- Anything that is unknown or not complete is kept
const function should_delete(file: Types.BeequipFile): boolean
	const key = if file.T then keys[file.T] else nil
	const quality = file.Q

	if not key or StateConfig[key] ~= true or type(quality) ~= "number" then
		return false
	end

	const max_stars = StateConfig[key .. "_stars"]
	if type(max_stars) ~= "number" or GetStars(quality) > max_stars then
		return false
	end

	const waxed = file.W ~= nil and next(file.W) ~= nil or (file.UC or 0) > 0
	return not waxed or StateConfig.bqdel_keep_waxed == false
end

--- All beequips that can be deleted now. The case also has everything that is equipped, so it is never used
const function GetDeletable(data: Types.ClientStatCache): { [string]: Types.BeequipFile }
	const found: { [string]: Types.BeequipFile } = {}
	const beequips = data.Beequips

	if not beequips or not beequips.Case then
		return found
	end

	for _, list in { beequips.Storage or {}, beequips.Inbox or {} } do
		for _, file in list do
			const tag = GetTag(file.IDs)
			if tag and (file.IT or 0) < KEPT_TIME and should_delete(file) then
				found[tag] = file
			end
		end
	end

	for _, entry in beequips.Case do
		const tag = GetTag(entry.IDs)
		if tag then
			found[tag] = nil
		end
	end

	return found
end

return {
	GetStars = GetStars,
	GetDeletable = GetDeletable,
}
