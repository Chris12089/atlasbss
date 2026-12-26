const Types = require("@s/types")
const State = require("@s/state")
const StateConfig = require("@s/core/config").State
const Player = require("@s/services").LocalPlayer

const StateHooks = require("@s/listeners/state")
const Hooks = StateHooks.List

const Marks = StateHooks.Items.Mark
const PreciseMarks = StateHooks.Items.PreciseMark

const PRECISE_MARK_TEXTURE = "http://www.roblox.com/asset/?id=8173559749"
const Events = require("@s/remotes").Events

const func = getconnections(Events.StationEvent.OnClientEvent)[1].Function
local original: (...unknown) -> ...unknown

const function on_event(t: unknown, name: string, ...: unknown): ...unknown
	if name == "Spawn" then
		if not StateConfig.hide_marks then
			original(t, name, ...)
		end

		const data = t :: Types.MarkSpawnData
		const model = data.Model
		const id = data.Id

		if data.Targets then
			local mine = false
			for _, target in data.Targets do
				if target == Player then
					mine = true
					break
				end
			end

			if not mine then
				return
			end
		end

		const base = model:WaitForChild("Base", 1)
		if not base or not base:IsA("Part") or not State.Active then
			return
		end

		Marks[id] = {
			Position = base.Position,
			Radius = data.Radius,
		}

		const sign = model:WaitForChild("Sign", 1)
		const decal = if sign then sign:WaitForChild("FrontDecal", 1) else nil

		if not decal or not decal:IsA("Decal") or not State.Active then
			return
		end

		if decal.Texture == PRECISE_MARK_TEXTURE then
			PreciseMarks[id] = true
		end
	else
		if name == "AnimDestroy" then
			const data = t :: Types.MarkCollectData
			const id = data.Id

			Marks[id] = nil
			PreciseMarks[id] = nil
		end

		if name == "AnimDestroy" or not StateConfig.hide_marks then
			return original(t, name, ...)
		end
	end
end

return function()
	if func then
		const hooked = isfunctionhooked(func)
		const enabled = StateConfig.marks
			or StateConfig.hide_marks
			or StateConfig.smiley_marks
			or StateConfig.scorching

		if not enabled then
			if hooked then
				restorefunction(func)
				Hooks[func] = nil
			end

			table.clear(Marks)
			table.clear(PreciseMarks)
		elseif not hooked then
			original = hookfunction(func, newcclosure(on_event))
			Hooks[func] = true
		end
	end
end
