const Types = require("@s/types")
const StateConfig = require("@s/core/config").State

const IsMobLoot = require("@s/features/mob_loot").IsLoot
const FindField = require("@s/movement/field").Find
const BearMorphIcons = require("@s/utils/constants/bear_morph")

const AbilityTokens = require("@s/utils/constants/priority/duped")
const PriorityTokens = require("@s/utils/constants/priority/tokens")

const StateHooks = require("@s/listeners/state")
const Hooks = StateHooks.List
const Items = StateHooks.Items

const Fields = Items.Field
const TokensIdMap = Items.TokensIdMap
const TaskPrioTokens = Items.TaskPrioTokens

const token_names: { [string]: string? } = {}
for _, list in { AbilityTokens, PriorityTokens.Ability, PriorityTokens.Loot, PriorityTokens.Treats } do
	for _, token in list do
		token_names[`rbxassetid://{token.Icon}`] = token.Name
		token_names[`http://www.roblox.com/asset/?id={token.Icon}`] = token.Name
	end
end

const icon_to_morph: { [string]: boolean? } = {}
for _, icon in BearMorphIcons do
	icon_to_morph[icon] = true
end

const item_icons: { [string]: boolean? } = {}
for _, decal in require("@s/services").ReplicatedStorage.EggTypes:GetChildren() do
	if decal:IsA("Decal") then
		item_icons[decal.Texture] = true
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

const HONEY = "rbxassetid://1472135114"
const TREAT = "rbxassetid://2028574353"
const TOKEN_LINK = "rbxassetid://1629547638"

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
			local bucket1: { [number]: any } = field_bucket.Token
			local bucket2: { [number]: any }?
			local value: any = pos

			if icon == HONEY or icon == TREAT then
				bucket1 = field_bucket.TreatToken
			elseif icon == TOKEN_LINK then
				bucket1 = field_bucket.TokenLink
			elseif rainbow then
				bucket1 = field_bucket.PriorityToken
				bucket2 = field_bucket.Sticker
			elseif icon_to_morph[icon] then
				bucket1 = field_bucket.PriorityToken
			else
				const buff_name = buff_tokens[icon]
				local token_name = token_names[icon]

				if token_name and (StateConfig.priority_tokens[token_name] or TaskPrioTokens[token_name]) then
					bucket1 = field_bucket.PriorityToken
				elseif buff_name then
					bucket1 = field_bucket.BuffToken
					value = { Pos = pos, Name = buff_name }
				end

				if item_icons[icon] then
					bucket2 = field_bucket.ItemToken
				end
			end

			if (bucket1 == field_bucket.Token or bucket1 == field_bucket.TreatToken) and IsMobLoot(pos) then
				bucket1 = field_bucket.PriorityToken
			end

			bucket1[id] = value
			if bucket2 then
				bucket2[id] = pos
			end

			TokensIdMap[id] = {
				Start = os.clock(),
				End = os.clock() + dur,
				Bucket1 = bucket1,
				Bucket2 = bucket2,
			}
		end

		if not StateConfig.hide_tokens or StateConfig.hide_honey_tokens and icon ~= HONEY then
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
return nil
