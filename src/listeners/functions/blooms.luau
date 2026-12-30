const Types = require("@s/types")
const Manager = require("@s/core/manager")
const State = require("@s/state")
const StateConfig = require("@s/core/config").State
const FindField = require("@s/movement/field").Find

const StateHooks = require("@s/listeners/state")
const Hooks = StateHooks.List
const Blooms = StateHooks.Items.Bloom

const Events = require("@s/remotes").Events
const func_spawn = getconnections(Events.PoppablePlant_Spawn.OnClientEvent)[1].Function
const func_update = getconnections(Events.PoppablePlant_Update.OnClientEvent)[1].Function
const func_remove = getconnections(Events.PoppablePlant_Remove.OnClientEvent)[1].Function

local orig_spawn: (...unknown) -> ...unknown
local orig_update: (...unknown) -> ...unknown
local orig_remove: (...unknown) -> ...unknown

const function on_spawn(data: Types.BloomSpawnData, ...: unknown): ...unknown
	const farm = StateConfig.blooms or StateConfig.quest_near_blooms

	if farm or StateConfig.face_blooms then
		Blooms[data.ID] = {
			Position = data.Pos,
			Petals = data.Petals,
		}

		if farm then
			Manager.EnabledTasks.blooms = true
			if FindField(data.Pos) == State.FieldName then
				Manager.CancelTask2("blooms")
			end
		end
	end

	if not StateConfig.hide_blooms then
		return orig_spawn(data, ...)
	end
end

const function on_update(...: unknown): ...unknown
	if not StateConfig.hide_blooms then
		return orig_update(...)
	end
end

const function on_remove(id: number, ...: unknown): ...unknown
	Blooms[id] = nil
	return orig_remove(id, ...)
end

return function()
	if func_spawn and func_update and func_remove then
		const hooked = isfunctionhooked(func_spawn)

		if
			not StateConfig.blooms
			and not StateConfig.quest_near_blooms
			and not StateConfig.face_blooms
			and not StateConfig.hide_blooms
		then
			if hooked then
				for _, func in { func_spawn, func_update, func_remove } do
					restorefunction(func)
					Hooks[func] = nil
				end
			end

			table.clear(Blooms)
		elseif not hooked then
			orig_spawn = hookfunction(func_spawn, newcclosure(on_spawn))
			Hooks[func_spawn] = true

			orig_update = hookfunction(func_update, newcclosure(on_update))
			Hooks[func_update] = true

			orig_remove = hookfunction(func_remove, newcclosure(on_remove))
			Hooks[func_remove] = true
		end
	end
end
