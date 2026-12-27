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

const Events = require("@s/remotes").Events
const event = if Events and Events.CollectibleEvent then Events.CollectibleEvent.OnClientEvent else nil
local func: ((...any) -> ...any)?
local original: (...unknown) -> ...unknown = function() end
local installed = false

const ok, connections = pcall(function()
	return if type(getconnections) == "function" and event then getconnections(event) else nil
end)
if ok and type(connections) == "table" then
	for _, connection in connections do
		if type(connection) == "table" and type(connection.Function) == "function" then
			func = connection.Function
			break
		end
	end
end

const function on_event(name: string, t: unknown): ...unknown
	if name == "Spawn" then
		if type(t) ~= "table" then
			return original(name, t)
		end
		const data = t :: Types.TokenSpawnData
		const dur, pos, id, icon = data.Dur, data.Pos, data.ID, data.Icon
		const rainbow = data.Rainbow

		if
			type(id) ~= "number"
			or id ~= id
			or id == math.huge
			or typeof(pos) ~= "Vector3"
			or dur ~= nil and (type(dur) ~= "number" or dur <= 0 or dur ~= dur or dur == math.huge)
		then
			return original(name, data)
		end

		-- BSS omits Dur for permanent collectibles; keep a bounded fallback if no Destroy arrives.
		local remaining = if type(dur) == "number" then dur else 300
		if type(data.SpawnTime) == "number" and data.SpawnTime == data.SpawnTime and data.SpawnTime < math.huge then
			const server_now = workspace:GetServerTimeNow()
			remaining -= math.max(server_now - data.SpawnTime, 0)
		end
		if remaining <= 0 then
			Priority.Clear(TokensIdMap, id)
			return original(name, data)
		end
		Priority.Clear(TokensIdMap, id)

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
				const buff_name = Priority.Buff(icon)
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
				End = clock() + remaining,
				Honey = Priority.Honey(icon),
				Bucket1 = bucket1,
				Bucket2 = bucket2,
				Bucket3 = bucket3,
			}
		end

		if not StateConfig.hide_tokens or StateConfig.hide_honey_tokens and not Priority.Honey(icon) then
			return original(name, data)
		end
	elseif name == "Collect" or name == "Destroy" then
		local id: number?
		if type(t) == "number" then
			id = t
		elseif type(t) == "table" then
			id = (t :: Types.TokenCollectData).ID
		end
		Priority.Clear(TokensIdMap, id)
	end

	if name ~= "Spawn" then
		return original(name, t)
	end
end

if func and type(hookfunction) == "function" and type(newcclosure) == "function" then
	const hooked, previous = pcall(hookfunction, func, newcclosure(on_event))
	if hooked and type(previous) == "function" then
		original = previous
		Hooks[func] = true
		installed = true
	end
end
if not installed and event and type(event.Connect) == "function" then
	const connected, listener = pcall(event.Connect, event, function(name, data)
		on_event(name, data)
	end)
	if connected and listener then
		require("@s/core/listeners").Add("collectible_tokens", listener)
	end
end
return true
