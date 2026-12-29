const Types = require("@s/types")
const StateConfig = require("@s/core/config").State

const TokenList = require("@s/utils/constants/duped_tokens")
const PriorityItems = require("@s/utils/constants/priority_items")
const AlwaysTokens = require("@s/utils/constants/always_tokens")
const BearMorphIcons = require("@s/utils/constants/bear_morph")
const FindField = require("@s/movement/field").Find

const StateHooks = require("@s/listeners/state")
const Hooks = StateHooks.List
const Items = StateHooks.Items

const Fields = Items.Field
const TokensIdMap = Items.TokensIdMap

const clock = os.clock
const strmatch = string.match

const token_names: { [string]: string? } = {}
for _, list in { TokenList, PriorityItems } do
	for _, token in list do
		token_names[token.Icon] = token.Name
	end
end

const always_tokens: { [string]: boolean? } = {}
for _, list in { AlwaysTokens, BearMorphIcons } do
	for name, icon in list do
		token_names[strmatch(icon, "%d+") or ""] = name
		always_tokens[name] = true
	end
end

const icon_name_cache: {
	[string]: string | false,
} = {}

-- Tokens that give an inventory item, unlike the ones bees drop
const item_icons: { [string]: boolean? } = {}
for _, decal in require("@s/services").ReplicatedStorage.EggTypes:GetChildren() do
	if decal:IsA("Decal") then
		item_icons[strmatch(decal.Texture, "%d+") or ""] = true
	end
end

const buff_tokens: { read [string]: string? } = {
	["rbxassetid://1629649299"] = "Focus",
	["rbxassetid://1472256444"] = "Baby Love",
	["rbxassetid://4097473201"] = "Dark Heat",
	["http://www.roblox.com/asset/?id=253828517"] = "Melody",
	["http://www.roblox.com/asset/?id=4528208186"] = "Flame Fuel",
	["rbxassetid://8173559749"] = "Precision",
	["rbxassetid://1442859163"] = "Red Boost",
	["rbxassetid://1442863423"] = "Blue Boost",
}

const Events = require("@s/remotes").Events
const func = getconnections(Events.CollectibleEvent.OnClientEvent)[1].Function
local original: (...unknown) -> ...unknown

const function on_event(name: string, t: unknown): ...unknown
	if name == "Spawn" then
		const data = t :: Types.TokenSpawnData
		const dur, pos, id, icon = data.Dur, data.Pos, data.ID, data.Icon
		const rainbow = data.Rainbow

		if not dur or not pos or not id or not icon then
			return original(name, data)
		end

		const field = FindField(pos) or "None"
		const field_bucket = Fields[field]

		if field_bucket then
			local token_name = icon_name_cache[icon]
			if token_name == nil then
				token_name = token_names[strmatch(icon, "%d+") or ""] or false
				icon_name_cache[icon] = token_name
			end

			local bucket1: Types.TokenBucket
			local bucket2: Types.TokenBucket?

			if icon == "rbxassetid://1472135114" or icon == "rbxassetid://2028574353" then
				const target_bucket = field_bucket.TreatToken
				target_bucket[id] = pos
				bucket1 = target_bucket
			elseif icon == "rbxassetid://1629547638" then
				const target_bucket = field_bucket.TokenLink
				target_bucket[id] = pos
				bucket1 = target_bucket
			else
				const buff_name = buff_tokens[icon]
				if token_name and (always_tokens[token_name] or StateConfig.priority_tokens[token_name]) then
					const prio_bucket = field_bucket.PriorityToken
					prio_bucket[id] = pos
					bucket1 = prio_bucket
				elseif buff_name then
					const target_bucket = field_bucket.BuffToken
					target_bucket[id] = { Pos = pos, Name = buff_name }
					bucket1 = target_bucket
				else
					if rainbow then
						const prio_bucket = field_bucket.PriorityToken
						const loot_bucket = field_bucket.PriorityTokenLoot
						prio_bucket[id] = pos
						loot_bucket[id] = pos
						bucket1 = prio_bucket
						bucket2 = loot_bucket
					else
						const token_bucket = field_bucket.Token
						token_bucket[id] = pos
						bucket1 = token_bucket
					end
				end

				if not bucket2 and item_icons[strmatch(icon, "%d+") or ""] then
					const item_bucket = field_bucket.ItemToken
					item_bucket[id] = pos
					bucket2 = item_bucket
				end
			end

			TokensIdMap[id] = {
				End = clock() + dur,
				Bucket1 = bucket1,
				Bucket2 = bucket2,
			}
		end

		if not StateConfig.hide_tokens or StateConfig.hide_honey_tokens and icon ~= "rbxassetid://1472135114" then
			return original(name, data)
		end
	elseif name == "Collect" then
		const data = t :: Types.TokenCollectData
		const id = data.ID
		const token = TokensIdMap[id]

		if token then
			TokensIdMap[id] = nil
			token.Bucket1[id] = nil

			const bucket2 = token.Bucket2
			if bucket2 then
				bucket2[id] = nil
			end
		end
	end

	if name ~= "Spawn" then
		return original(name, t)
	end
end

if func then
	original = hookfunction(func, newcclosure(on_event))
	Hooks[func] = true
end
return true
