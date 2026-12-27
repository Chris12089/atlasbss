const Types = require("@s/types")
const StateConfig = require("@s/core/config").State
const Priority = require("@s/features/token_priority")

const FindField = require("@s/movement/field").Find

const StateHooks = require("@s/listeners/state")
const Hooks = StateHooks.List
const Items = StateHooks.Items

const Fields = Items.Field
const TokensIdMap = Items.TokensIdMap

const clock = os.clock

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
			local bucket1: Types.TokenBucket
			local bucket2: Types.TokenBucket?
			local bucket3: Types.TokenBucket?
			const category = Priority.Category(icon, rainbow)
			const auto = rainbow or Priority.Selected(StateConfig, category)
			const loot = rainbow or Priority.Selected(StateConfig, category, true)

			if Priority.Honey(icon) then
				const target_bucket = field_bucket.TreatToken
				target_bucket[id] = pos
				bucket1 = target_bucket
			elseif category == "Token Link" then
				const target_bucket = field_bucket.TokenLink
				target_bucket[id] = pos
				bucket1 = target_bucket
			else
				const buff_name = buff_tokens[icon]
					or if category ~= "Other Tokens" and category ~= "Rainbow Tokens" then category else nil
				if buff_name then
					const target_bucket = field_bucket.BuffToken
					target_bucket[id] = { Pos = pos, Name = buff_name }
					bucket1 = target_bucket
				else
					const token_bucket = field_bucket.Token
					token_bucket[id] = pos
					bucket1 = token_bucket
				end
			end

			if auto then
				const target = field_bucket.PriorityToken
				target[id] = pos
				bucket2 = target
			end
			if loot then
				const target = field_bucket.PriorityTokenLoot
				target[id] = pos
				bucket3 = target
			end

			TokensIdMap[id] = {
				End = clock() + dur,
				Honey = Priority.Honey(icon),
				Bucket1 = bucket1,
				Bucket2 = bucket2,
				Bucket3 = bucket3,
			}
		end

		if not StateConfig.hide_tokens or StateConfig.hide_honey_tokens and not Priority.Honey(icon) then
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
			const bucket3 = token.Bucket3
			if bucket3 then
				bucket3[id] = nil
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
