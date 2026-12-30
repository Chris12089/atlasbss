const Types = require("@s/types")
const Manager = require("@s/core/manager")
const State = require("@s/state")
const StateConfig = require("@s/core/config").State
const FindField = require("@s/movement/field").Find

const DupedTokensIcons = require("@s/utils/constants/priority/duped")
const BearMorphIcons = require("@s/utils/constants/bear_morph")

const StateHooks = require("@s/listeners/state")
const Hooks = StateHooks.List
const Items = StateHooks.Items

const Events = require("@s/remotes").Events
const func_create = getconnections(Events.DupedTokenCreate.OnClientEvent)[1].Function
const func_destroy = getconnections(Events.DupedTokenDestroy.OnClientEvent)[1].Function
const func_charge = getconnections(Events.DupedTokenCharge.OnClientEvent)[1].Function
const func_uncharge = getconnections(Events.DupedTokenUncharge.OnClientEvent)[1].Function

local orig_create: (...unknown) -> ...unknown
local orig_destroy: (...unknown) -> ...unknown
local orig_charge: (...unknown) -> ...unknown
local orig_uncharge: (...unknown) -> ...unknown

const DupedIdMap = Items.DupedIdMap
const DupedTokens = Items.DupedTokens
const DupedBear = Items.DupedBear
const DupedSmiley = Items.DupedSmiley

const bear_bucket = {
	Bucket = DupedBear,
	Task = "dupedbear",
}

const smiley_bucket = {
	Bucket = DupedSmiley,
	Task = "dupedsmiley",
}

const default_bucket = {
	Bucket = DupedTokens,
	Task = "dupedtokens",
}

const icon_to_bucket: { [string]: { read Bucket: Types.DupedBucket, read Task: string }? } = {
	["rbxassetid://5877939956"] = smiley_bucket,
}

for _, icon in BearMorphIcons do
	icon_to_bucket[icon] = bear_bucket
end

const icon_to_name: { [string]: string? } = {}
for _, token in DupedTokensIcons do
	icon_to_name[`rbxassetid://{token.Icon}`] = token.Name
	icon_to_name[`http://www.roblox.com/asset/?id={token.Icon}`] = token.Name
end

const function on_create(data: Types.DupedSpawnData, ...): ...unknown
	if StateConfig.duped_tokens or StateConfig.quest_duped_tokens or StateConfig.smiley then
		const route = icon_to_bucket[data.Icon] or default_bucket
		const bucket = route.Bucket

		const task_name = route.Task
		const id = data.ID

		const now = os.clock()
		const end_time = now + (data.EndTime - workspace.ServerTime.Value)

		const token: Types.DupedToken = {
			Position = data.Pos,
			Icon = data.Icon,
			Name = icon_to_name[data.Icon],
			Start = now,
			End = end_time,
			Bucket = bucket,
		}

		bucket[id] = token
		DupedIdMap[id] = token

		const farm = if route == smiley_bucket
			then StateConfig.smiley
			else StateConfig.duped_tokens or StateConfig.quest_duped_tokens

		if farm then
			Manager.EnabledTasks[task_name] = true
			const field = FindField(data.Pos)

			if route ~= default_bucket then
				task.delay(end_time - now - 4, function()
					if DupedIdMap[id] and field == State.FieldName then
						Manager.CancelTask2(task_name)
					end
				end)
			elseif field == State.FieldName then
				Manager.CancelTask2(task_name)
			end
		end
	end

	if not StateConfig.hide_duped_tokens then
		return orig_create(data, ...)
	end
end

const function on_destroy(id: number, collected: boolean?, ...): ...unknown
	const token = DupedIdMap[id]

	if token then
		DupedIdMap[id] = nil
		const bucket = token.Bucket
		bucket[id] = nil
	end

	return orig_destroy(id, collected, ...)
end

const function on_charge(id: number, ...): ...unknown
	const token = DupedIdMap[id]

	if token and not token.ChargeStart then
		token.ChargeStart = os.clock()
	end

	if not StateConfig.hide_duped_tokens then
		return orig_charge(id, ...)
	end
end

const function on_uncharge(id: number, ...): ...unknown
	const token = DupedIdMap[id]

	if token then
		token.ChargeStart = nil
	end

	if not StateConfig.hide_duped_tokens then
		return orig_uncharge(id, ...)
	end
end

return function()
	if func_create and func_destroy and func_charge and func_uncharge then
		const hooked = isfunctionhooked(func_create)

		const farm = StateConfig.duped_tokens or StateConfig.quest_duped_tokens

		if not farm then
			Manager.EnabledTasks.dupedbear = nil
			Manager.EnabledTasks.dupedtokens = nil
		end

		if not StateConfig.smiley then
			Manager.EnabledTasks.dupedsmiley = nil
		end

		if not farm and not StateConfig.smiley and not StateConfig.hide_duped_tokens then
			if hooked then
				for _, func in { func_create, func_destroy, func_charge, func_uncharge } do
					restorefunction(func)
					Hooks[func] = nil
				end
			end

			table.clear(DupedIdMap)
			table.clear(DupedTokens)
			table.clear(DupedBear)
			table.clear(DupedSmiley)
		elseif not hooked then
			orig_create = hookfunction(func_create, newcclosure(on_create))
			Hooks[func_create] = true

			orig_destroy = hookfunction(func_destroy, newcclosure(on_destroy))
			Hooks[func_destroy] = true

			orig_charge = hookfunction(func_charge, newcclosure(on_charge))
			Hooks[func_charge] = true

			orig_uncharge = hookfunction(func_uncharge, newcclosure(on_uncharge))
			Hooks[func_uncharge] = true
		end
	end
end
